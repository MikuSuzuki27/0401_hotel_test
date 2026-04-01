// ============================================
// HOTEL 明神の森 - Main JavaScript
// ============================================

document.addEventListener("DOMContentLoaded", () => {
  // Scroll animations
  const fadeElements = document.querySelectorAll(
    ".concept__inner, .concept__gallery, " +
    ".facilities__header, .facilities__images, " +
    ".restaurant__info, .restaurant__images, .restaurant__bottom-images, " +
    ".reservation__info, .reservation__gallery, " +
    ".news__inner, .access__inner, .cta__content"
  );

  fadeElements.forEach((el) => el.classList.add("fade-in"));

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("visible");
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.15 }
  );

  fadeElements.forEach((el) => observer.observe(el));

  // Header scroll effect
  const header = document.querySelector(".header");
  let lastScroll = 0;

  window.addEventListener("scroll", () => {
    const currentScroll = window.scrollY;

    if (currentScroll > 100) {
      header.style.boxShadow = "0 2px 20px rgba(0,0,0,0.08)";
    } else {
      header.style.boxShadow = "none";
    }

    lastScroll = currentScroll;
  });

  // Smooth scroll for anchor links
  document.querySelectorAll('a[href^="#"]').forEach((anchor) => {
    anchor.addEventListener("click", (e) => {
      const targetId = anchor.getAttribute("href");
      if (targetId === "#") return;

      const target = document.querySelector(targetId);
      if (target) {
        e.preventDefault();
        const headerHeight = parseInt(
          getComputedStyle(document.documentElement).getPropertyValue("--header-height")
        );
        const top = target.offsetTop - headerHeight;
        window.scrollTo({ top, behavior: "smooth" });
      }
    });
  });

  // Mobile hamburger menu
  const hamburger = document.querySelector(".header__hamburger");
  const nav = document.querySelector(".header__nav");

  if (hamburger) {
    hamburger.addEventListener("click", () => {
      nav.style.display = nav.style.display === "flex" ? "none" : "flex";
      nav.style.position = "absolute";
      nav.style.top = "var(--header-height)";
      nav.style.left = "0";
      nav.style.width = "100%";
      nav.style.background = "var(--color-white)";
      nav.style.padding = "1rem 2rem 2rem";
      nav.style.borderBottom = "1px solid var(--color-border)";

      const list = nav.querySelector(".header__nav-list");
      if (list) {
        list.style.flexDirection = "column";
        list.style.gap = "1rem";
      }
    });
  }
});
