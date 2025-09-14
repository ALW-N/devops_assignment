const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");

const app = express();
app.use(bodyParser.json());
app.use(cors()); // ✅ allow React to connect

// Demo credentials
const DEMO_EMAIL = "hire-me@anshumat.org";
const DEMO_PASSWORD = "HireMe@2025!";

app.post("/login", (req, res) => {
  const { email, password } = req.body;

  if (email === DEMO_EMAIL && password === DEMO_PASSWORD) {
    return res.status(200).json({ message: "Login Successful ✅" });
  }

  return res.status(401).json({ message: "Invalid credentials ❌" });
});

app.get("/", (req, res) => {
  res.send("Backend API is running 🚀");
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
