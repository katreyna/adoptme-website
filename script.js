const choices = ["dog", "cat", "ferret", "bunny"];

window.addEventListener("DOMContentLoaded", () => {
    const modal = document.getElementById("popupWindow");
    const closeButton = document.getElementById("closeButton");
    const submitButton = document.getElementById("submit");
    const success = document.getElementById("success");
    const nameSpan = document.getElementById("name");
    const ageSpan = document.getElementById("age");
    const locationSpan = document.getElementById("location");
    const modalImg = document.getElementById("imgs");
    const userMessage = document.getElementById("userMessage");
    const browseButton = document.getElementById("browsePets");
    const nav = document.getElementById("sideNav");
    const loadPics = document.querySelectorAll(".image-box img");
    const tooltip = document.querySelector('.tooltip');

    if (browseButton) {
        browseButton.addEventListener("click", () => {
            console.log("Browse button clicked!");
            nav.style.opacity = 1;
            loadPics.forEach(img => img.style.opacity = 1); // Update all image opacity
            const secondHalf = document.getElementById("second_half");
            if (secondHalf) {
                secondHalf.style.display = "block";
                secondHalf.scrollIntoView({ behavior: "smooth" });
            }
            loadRandPets();
        });
    } else {
        loadNav();
    }

    if (closeButton) {
        closeButton.addEventListener("click", () => {
            if (modal) modal.classList.add("hidden");
        });
    }

    if (submitButton) {
        submitButton.addEventListener("click", () => {
            if (userMessage && userMessage.value.trim() !== "") {
                if (success) success.classList.remove("hidden");
            } else {
                alert(" You can't submit an empty message! Please write a message before submitting.");
            }
        });
    }

    function loadRandPets() {
        const allPets = [];

        Promise.all(
            choices.map(pet => {
                const path = `/pets/${pet}`;
                return fetch(path)
                    .then(response => response.json())
                    .then(data => data.map(obj => ({ ...obj, type: pet })))
                    .catch(error => {
                        console.error(`Failed to load ${pet} data:`, error);
                        return [];
                    });
            })
        ).then(results => {
            results.forEach(petArray => allPets.push(...petArray));

            const shuffle = [...allPets].sort(() => Math.random() - 0.5);

            shuffle.slice(0, loadPics.length).forEach((imgObj, index) => {
                const img = loadPics[index];
                img.src = imgObj.image;
                img.dataset.name = imgObj.name;
                img.dataset.age = imgObj.age;
                img.dataset.location = imgObj.location;

            const tooltip = img.closest('.card').querySelector('.tooltip');
            if (tooltip) {
                tooltip.querySelector('.pet-name').textContent = imgObj.name;
                tooltip.querySelector('.pet-age').textContent = `${imgObj.age} years old`;
                tooltip.querySelector('.pet-location').textContent = imgObj.location;
            }
            });
        });
    }

    // handle clicks on imgs for pop-up

    document.querySelectorAll(".image-box img").forEach(img => {
        img.addEventListener("click", () => {
            nameSpan.textContent = img.dataset.name;
            ageSpan.textContent = img.dataset.age;
            locationSpan.textContent = img.dataset.location;
            modalImg.src = img.src;

            userMessage.value = "";
            success.classList.add("hidden");
            modal.classList.remove("hidden");
            const popupHeight = modal.offsetHeight;
            const viewportHeight = window.innerHeight;

        const topPosition = window.scrollY + (viewportHeight / 2) - (popupHeight / 2);
        modal.style.top = `${topPosition}px`;

        });
    });

    //load stuff in without clicking button

    function loadNav() {
        nav.style.opacity = 1;
        loadPics.forEach(img => img.style.opacity = 1); // Ensure all images are updated
        const secondHalf = document.getElementById("second_half");
        if (secondHalf) {
            secondHalf.style.display = "block";
            secondHalf.scrollIntoView({ behavior: "smooth" });
        }
    }

    // load specific pet images (dogs.html, cats, etc.)
    function loadImg(pet) {
        const path = `/pets/${pet}`;
        fetch(path)
            .then(response => response.json())
            .then(data => {
                data.forEach((imgObj, index) => {
                    const img = loadPics[index];
                    if (img) {
                        img.src = imgObj.image;
                        img.dataset.name = imgObj.name;
                        img.dataset.age = imgObj.age;
                        img.dataset.location = imgObj.location;
    
                        const tooltip = img.closest('.card').querySelector('.tooltip');
                        if (tooltip) {
                            tooltip.querySelector('.pet-name').textContent = imgObj.name;
                            tooltip.querySelector('.pet-age').textContent = `${imgObj.age} years old`;
                            tooltip.querySelector('.pet-location').textContent = imgObj.location;
                        }
                    }
                });
            });
    }

    const path = window.location.pathname;
    let pet = null;
    if (path.includes("dog")) {
        pet = "dog";
    } else if (path.includes("cat")) {
        pet = "cat"; 
    } else if (path.includes("ferret")) {
        pet = "ferret";
    } else if (path.includes("bunny")) {
        pet = "bunny";
    }

    if (pet) {
        loadImg(pet);
    }
});
