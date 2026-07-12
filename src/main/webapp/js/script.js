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

// Scroll Spy for index page sections
document.addEventListener("DOMContentLoaded", function() {
    const sections = [
        document.getElementById("home"),
        document.getElementById("about"),
        document.getElementById("packages")
    ].filter(Boolean);

    const navLinks = document.querySelectorAll(".navbar-nav a");

    function checkScroll() {
        let currentSectionId = "";
        const scrollPosition = window.scrollY || document.documentElement.scrollTop;

        sections.forEach(section => {
            const sectionTop = section.offsetTop - 220; // offset buffer for headers
            const sectionHeight = section.offsetHeight;
            if (scrollPosition >= sectionTop && scrollPosition < sectionTop + sectionHeight) {
                currentSectionId = section.getAttribute("id");
            }
        });

        // Force highlight the last section if scrolled to the absolute bottom of the page
        if ((window.innerHeight + window.scrollY) >= document.documentElement.scrollHeight - 50) {
            currentSectionId = sections[sections.length - 1].getAttribute("id");
        }

        navLinks.forEach(link => {
            const href = link.getAttribute("href");
            if (href === "#" + currentSectionId) {
                link.classList.add("active");
            } else if (href.startsWith("#")) {
                link.classList.remove("active");
            }
        });
    }

    window.addEventListener("scroll", checkScroll);
    checkScroll(); // run once on page load

    // Smooth click highlight transition
    navLinks.forEach(link => {
        const href = link.getAttribute("href");
        if (href.startsWith("#")) {
            link.addEventListener("click", () => {
                navLinks.forEach(l => l.classList.remove("active"));
                link.classList.add("active");
            });
        }
    });
});