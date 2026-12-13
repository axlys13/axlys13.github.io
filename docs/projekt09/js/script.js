
const searchInput = document.getElementById("search");
const suggestions = document.getElementById("suggestions");

let timeout = null;

searchInput.addEventListener("input", function() {

    const value = searchInput.value.trim();

    clearTimeout(timeout);

    if (value.length < 1) {
        suggestions.innerHTML = "";
        return;
    }

    timeout = setTimeout(function() {

        fetch("search.php?search=" + encodeURIComponent(value))
            .then(response => {
                if (!response.ok) {
                    throw new Error("Błąd serwera");
                }

                return response.json();
            })
            .then(data => {

                suggestions.innerHTML = "";

                data.forEach(name => {

                    const option = document.createElement("div");

                    option.textContent = name;

                    option.addEventListener("click", function() {
                        searchInput.value = name;
                        suggestions.innerHTML = "";
                    });

                    suggestions.appendChild(option);

                });

            })
            .catch(error => {
                console.error("Błąd wyszukiwania:", error);
            });

    }, 300);

});

document.addEventListener("click", function(event) {

    if (!event.target.closest(".search-container")) {
        suggestions.innerHTML = "";
    }

});