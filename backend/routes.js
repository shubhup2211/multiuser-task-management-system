const express = require("express");
const db = require("./db");

const router = express.Router();


//GET all tasks

router.get("/user/:userId", (req, res) => {
    const userId = req.params.userId;
    const query = `SELECT tasks.*,categories.name AS category_name FROM tasks LEFT JOIN task_category ON tasks.id = task_category.task_id 
    LEFT JOIN categories ON task_category.category_id = categories.id WHERE tasks.user_id = ? ORDER BY tasks.created_at DESC`;

    db.query(query, [userId], (err, results) => {
        if (err) {
            console.log("Error fetching tasks ", err);
            res.status(500).json({ message: "Failed to fetch tasks" });
        } else {
            res.json(results);
        }
    });
});

// Get a single task by ID - needed for edit task
router.get("/:id", (req, res) => {
    const taskId = req.params.id;
   const query = `SELECT tasks.id,tasks.title,tasks.description,tasks.status,tasks.created_at,tasks.user_id,
task_category.category_id FROM tasks LEFT JOIN task_category ON tasks.id = task_category.task_id WHERE tasks.id = ? LIMIT 1`;

    db.query(query, [taskId], (err, results) => {
        if (err) {
            console.log("Error fetching task ", err);
            res.status(500).json({ message: "Failed to fetch task" });
        } else {
            if (results.length === 0) {
                res.status(404).json({ message: "Task not found" });
            } else {
                res.json(results[0]);
            }
        }
    });
});

// Add new Task

router.post("/", (req, res) => {

    //read data sends from frontend
    const { title, description, status, user_id, category_id } = req.body;

    // basic field validation
    if (!title || !status || !user_id || !category_id) {
        return res.status(400).json({ message: "Title, Status and User required!" });
    }

    const query = "INSERT INTO tasks (title, description, status, user_id) VALUES (?, ?, ?, ?)";

    db.query(query, [title, description, status, user_id], (err, results) => {
        if (err) {
            console.log("Task not added check fields again: ", err);
            res.status(500).json({ message: "Failed to add task" });
        } else {

            const taskId = results.insertId;

            const categoryQuery =
                "INSERT INTO task_category (task_id, category_id) VALUES (?, ?)";

            db.query(categoryQuery, [taskId, category_id], (catErr) => {

                if (catErr) {
                    console.log("Category mapping failed", catErr);

                    return res.status(500).json({
                        message: "Category mapping failed"
                    });
                }

                res.json({ message: "Task added successfully" });
            });
        }
    });
});


// Update a task
router.put("/:id", (req, res) => {
    const taskId = req.params.id;
    const { title, description, status, category_id } = req.body;

    if (!title || !status) {
        return res.status(400).json({ message: "Title and Status are required!" });
    }

    const query = "UPDATE tasks SET title = ?, description = ?, status = ? WHERE id = ?";

    db.query(query, [title, description, status, taskId], (err, results) => {
        if (err) {
            console.log("Error updating task: ", err);
            res.status(500).json({ message: "Failed to update task" });
        } else {

            const categoryQuery =
                "UPDATE task_category SET category_id = ? WHERE task_id = ?";

            db.query(categoryQuery, [category_id, taskId], (catErr) => {

                if (catErr) {
                    console.log("Category update failed", catErr);

                    return res.status(500).json({
                        message: "Category update failed"
                    });
                }

                res.json({
                    message: "Task updated successfully"
                });
            });
        }
    });
});


//Delete a task
router.delete("/:id", (req, res) => {
    const taskId = req.params.id;

    const query = "DELETE FROM tasks WHERE id = ?";

    db.query(query, [taskId], (err, results) => {
        if (err) {
            console.log("Error deleting task: ", err);
            res.status(500).json({ message: "Failed to deleting task" });
        } else {
            res.json({ message: "Task delete successfully" });
        }
    });
});

module.exports = router;