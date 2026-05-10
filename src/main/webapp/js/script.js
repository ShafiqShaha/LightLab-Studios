// Toggle navbar for mobile view
const navbarNav = document.querySelector(".navbar-nav");

// Menu toggle button
const menuToggle = document.querySelector("#menu-toggle");

// Show / hide navbar
menuToggle.onclick = (e) => {
    e.preventDefault();
    navbarNav.classList.toggle("active");
};

// Close navbar when clicking outside
document.addEventListener("click", function (e) {
    if (
        !menuToggle.contains(e.target) &&
        !navbarNav.contains(e.target)
    ) {
        navbarNav.classList.remove("active");
    }
});