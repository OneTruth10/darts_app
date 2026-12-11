// app/javascript/drawer.js
const bindDrawer = () => {
    const drawer = document.querySelector("[data-side-drawer]");
    const backdrop = document.querySelector("[data-drawer-backdrop]");
    const openBtn = document.querySelector("[data-drawer-open]");
    const closeBtn = document.querySelector("[data-drawer-close]");

    if (!drawer || !backdrop || !openBtn || drawer.dataset.bound === "true") return;
    drawer.dataset.bound = "true";

    const setOpen = (isOpen) => {
        drawer.classList.toggle("is-open", isOpen);
        drawer.setAttribute("aria-hidden", String(!isOpen));
        openBtn.setAttribute("aria-expanded", String(isOpen));
        backdrop.hidden = !isOpen;
        document.body.style.overflow = isOpen ? "hidden" : "";
    };

    openBtn.addEventListener("click", () => setOpen(true));
    closeBtn?.addEventListener("click", () => setOpen(false));
    backdrop.addEventListener("click", () => setOpen(false));

    document.addEventListener("keydown", (e) => {
        if (e.key === "Escape" && drawer.classList.contains("is-open")) {
            setOpen(false);
        }
    });

    document.addEventListener("turbo:before-cache", () => setOpen(false));
};

document.addEventListener("turbo:load", bindDrawer);