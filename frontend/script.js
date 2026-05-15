document.addEventListener("DOMContentLoaded", () => {


    const user = JSON.parse(localStorage.getItem("user"));

    if (user) {
        document.querySelector("header p").textContent = "Welcome, " + user.name;  //welcome user msg
    }

    const url = `http://localhost:3000/tasks/user/${user.id}`;  //get tasks by login user id
    const urlcrud = `http://localhost:3000/tasks`;  // add, update and delete tasks

    // DOM elements
    const title = document.getElementById("title");
    const desc = document.getElementById("desc");
    const status = document.getElementById("status");
    const btn = document.querySelector(".btn-primary");
    const tbody = document.querySelector("tbody");
    const search = document.querySelector(".search-input");
    const filter = document.querySelector(".filter-select");
    const category = document.getElementById("category");
    const categoryFilter = document.getElementById("filter-category");



    let editId = null;
    let tasks = [];

    // all task
    getAllTasks();

    function getAllTasks() {
        fetch(url)
            .then(res => res.json())
            .then(data => {
                tasks = data;
                filterTasks();
            })
            .catch(err => console.error(err));
    }

    const render = (taskList) => {
        tbody.innerHTML = "";

        if (taskList.length === 0) {
            tbody.innerHTML = "<tr><td colspan='6' style='text-align:center'>No tasks found.</td></tr>";
            return;
        }

        taskList.forEach(t => {
            // format date
            let date = t.created_at ? new Date(t.created_at).toLocaleDateString() : "N/A";

            //set badge color
            let badge = t.status && t.status.toLowerCase() === "completed" ? "completed" : "pending";

            const row = `
                <tr>
                    <td>#${t.id}</td>
                    <td>${t.title}</td>
                    <td>${t.description || ""}</td>
                    <td><span class="badge ${badge}">${t.status}</span></td>
                    <td>${date}</td>
                    <td class="actions">
                        <button class="btn-icon edit" data-id="${t.id}">✏️</button>
                        <button class="btn-icon delete" data-id="${t.id}">🗑️</button>
                    </td>
                </tr>
            `;
            tbody.innerHTML += row;
        });
    }

    const filterTasks = () => {
        const text = search.value.toLowerCase();
        const stat = filter.value;
        const cat = categoryFilter.value;

        const filtered = tasks.filter(t => {
            const matchText = t.title.toLowerCase().includes(text);
            const matchStat = stat === "all" || t.status.toLowerCase() === stat;
            const matchCat = cat === "all" || t.category_name === cat;
            return matchText && matchStat && matchCat;
        });

        render(filtered);
    }

    // event listeners
    search.addEventListener("input", filterTasks);
    filter.addEventListener("change", filterTasks);
    categoryFilter.addEventListener("change", filterTasks);

    // Add / update task
    btn.addEventListener("click", () => {
        const tVal = title.value;
        const dVal = desc.value;
        const sVal = status.value;

        if (tVal === "") {
            alert("Title is required!");
            return;
        }

        const data = {
            title: tVal,
            description: dVal,
            status: sVal.charAt(0).toUpperCase() + sVal.slice(1),
            user_id: user.id,
            category_id: category.value
        };

        if (editId === null) {
            // create
            fetch(urlcrud, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(data)
            }).then(() => {
                clearData();
                getAllTasks();
            });
        } else {
            // update
            fetch(`${urlcrud}/${editId}`, {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(data)
            }).then(() => {
                clearData();
                getAllTasks();
            });
        }
    });

    // Handle edit & delete
    tbody.addEventListener("click", (e) => {
        const target = e.target;
        const editBtn = target.closest(".edit");
        const delBtn = target.closest(".delete");

        if (editBtn) {
            const id = editBtn.getAttribute("data-id");
            fetch(`${urlcrud}/${id}`)
                .then(res => res.json())
                .then(data => {
                    title.value = data.title;
                    desc.value = data.description || "";
                    status.value = data.status ? data.status.toLowerCase() : "pending";
                    category.value = data.category_id;

                    editId = id;
                    btn.textContent = "Update Task";
                    btn.style.backgroundColor = "#a65e36";
                });
        }

        if (delBtn) {
            const id = delBtn.getAttribute("data-id");
            if (confirm("Are you sure you want to delete?")) {
                fetch(`${urlcrud}/${id}`, { method: "DELETE" })
                    .then(() => getAllTasks());
            }
        }
    });

    function clearData() {
        title.value = "";
        desc.value = "";
        status.value = "pending";
        category.value = "1";
        editId = null;
        btn.textContent = "Add Task";
        btn.style.backgroundColor = "#a65e36";
    }
});

//logout
function logout() {
    localStorage.removeItem("user");
    window.location.href = "login.html";
}