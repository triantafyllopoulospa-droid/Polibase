backend/server.js 
<!DOCTYPE html>
<html>
<head>
  <title>Polibase</title>
</head>
<body>

<h1>Polibase</h1>

<input id="title" placeholder="Task">
<button onclick="addTask()">Add</button>

<ul id="list"></ul>

<script>
const API = "http://localhost:5000";

async function load() {
  const res = await fetch(API + "/tasks");
  const data = await res.json();

  document.getElementById("list").innerHTML =
    data.map(t => `<li>${t.title}</li>`).join("");
}

async function addTask() {
  const title = document.getElementById("title").value;

  await fetch(API + "/tasks", {
    method: "POST",
    headers: {"Content-Type":"application/json"},
    body: JSON.stringify({ title })
  });

  load();
}

load();
</script>

</body>
</html> 
