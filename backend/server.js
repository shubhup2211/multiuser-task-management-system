// Create backend server
const express = require("express");
// Allow frontend to communicate with backend
const cors = require("cors");
const taskRoutes = require("./routes");
const db = require("./db");

//app control whole server
const app = express();
const PORT = 3000;

//allow frontend to access API
app.use(cors());
//allow express to read json data 
app.use(express.json());

app.use("/tasks", taskRoutes);

//test server working by creating GET API /
app.get("/",(req, res)=>{
    res.send("Taskflow server is running");
});


//Register API
app.post("/register", (req, res) => {
  const { name, email, password } = req.body;

  const sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

  db.query(sql, [name, email, password], (err, result) => {
    if (err) {
      return res.status(500).send("Error registering user");
    }
    res.send("User registered successfully");
  });
});

//Login API
app.post("/login", (req, res) => {
  const { email, password } = req.body;

  const sql = "SELECT * FROM users WHERE email = ? AND password = ?";

  db.query(sql, [email, password], (err, result) => {
    if (err) {
      return res.status(500).send("Error logging in");
    }

    if (result.length > 0) {
      res.send({ message: "Login successful", user: result[0] });
    } else {
      res.send({ message: "Invalid credentials" });
    }
  });
});

//starts server once after testing
app.listen(PORT, ()=> {
    console.log("Server started on port " + PORT);
})