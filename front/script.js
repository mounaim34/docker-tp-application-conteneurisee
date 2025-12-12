fetch("/api/items")
  .then(r => r.json())
  .then(data => {
    const ul = document.getElementById("list");
<<<<<<< HEAD
    data.forEach(i => {
      const li = document.createElement("li");
      li.textContent = i.name;
      ul.appendChild(li);
    });
  });
=======
    ul.innerHTML = "";
    data.forEach(i => {
      const li = document.createElement("li");
      li.textContent = `${i.id} - ${i.name}`;
      ul.appendChild(li);
    });
  })
  .catch(err => console.error(err));
>>>>>>> 600d60b (TP Docker : API FastAPI + PostgreSQL + Front Nginx)
