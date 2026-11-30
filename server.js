
const express = require("express");
const { Pool } = require("pg");
const crypto = require("crypto");

const app = express();
app.use(express.json());

const db = new Pool({
    connectionString: process.env.DATABASE_URL,
    ssl: { rejectUnauthorized: false }
});

const hashKey = key =>
    crypto.createHash("sha256").update(key).digest("hex");

async function setup() {
    await db.query(`
        CREATE TABLE IF NOT EXISTS nova_keys (
            key_hash TEXT PRIMARY KEY,
            activated_at TIMESTAMPTZ,
            expires_at TIMESTAMPTZ
        )
    `);
}

app.get("/", (req, res) => {
    res.send("Nova License Server is running");
});

app.get("/health", (req, res) => {
    res.json({ status: "ok" });
});

// Создание 50 ключей — только один раз
app.post("/admin/generate-keys", async (req, res) => {
    if (req.headers.authorization !==
        `Bearer ${process.env.ADMIN_TOKEN}`) {
        return res.status(401).json({ error: "Unauthorized" });
    }

    try {
        const count = await db.query(
            "SELECT COUNT(*) FROM nova_keys"
        );

        if (Number(count.rows[0].count) > 0) {
            return res.status(409).json({
                error: "Keys already generated"
            });
        }

        const keys = [];

        for (let i = 0; i < 50; i++) {
            const key = "NOVA-" +
                crypto.randomBytes(8).toString("hex").toUpperCase();

            await db.query(
                "INSERT INTO nova_keys (key_hash) VALUES ($1)",
                [hashKey(key)]
            );

            keys.push(key);
        }

        res.json({ keys });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Server error" });
    }
});

// Проверка ключа
app.post("/api/activate", async (req, res) => {
    const key = req.body?.key;

    if (typeof key !== "string" || key.length > 100) {
        return res.status(400).json({
            valid: false,
            message: "Invalid key"
        });
    }

    try {
        const result = await db.query(`
            UPDATE nova_keys
            SET
                activated_at = COALESCE(activated_at, NOW()),
                expires_at = COALESCE(
                    expires_at,
                    NOW() + INTERVAL '10 days'
                )
            WHERE key_hash = $1
              AND (expires_at IS NULL OR expires_at > NOW())
            RETURNING expires_at
        `, [hashKey(key)]);

        if (result.rowCount === 0) {
            return res.status(403).json({
                valid: false,
                message: "Invalid or expired key"
            });
        }

        res.json({
            valid: true,
            expiresAt: result.rows[0].expires_at
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Server error" });
    }
});

setup()
    .then(() => {
        app.listen(process.env.PORT || 3000, () => {
            console.log("Nova server started");
        });
    })
    .catch(console.error);
