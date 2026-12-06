// Keep the contents navigation in sync with the section at the top of the page.
const navigation = document.querySelector("nav");
const links = [...navigation.querySelectorAll('a[href^="#"]')];
const sections = links.map(link => document.querySelector(link.hash));
const header = document.querySelector(".site-header");
let scheduled = false;

function markCurrentSection() {
  const readingLine = header.getBoundingClientRect().bottom + 40;
  let current = sections[0];
  for (const section of sections) {
    if (section.getBoundingClientRect().top <= readingLine) current = section;
  }
  if (window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2) {
    // On a tall screen several anchors can share the last scroll position.
    const target = sections.find(section => "#" + section.id === location.hash);
    current = target && target.getBoundingClientRect().top >= readingLine - 40
      ? target : sections[sections.length - 1];
  }
  for (const link of links) {
    if (link.hash === "#" + current.id) link.setAttribute("aria-current", "location");
    else link.removeAttribute("aria-current");
  }
  scheduled = false;
}

function scheduleUpdate() {
  if (scheduled) return;
  scheduled = true;
  requestAnimationFrame(markCurrentSection);
}

window.addEventListener("scroll", scheduleUpdate, { passive: true });
window.addEventListener("resize", scheduleUpdate);
window.addEventListener("hashchange", scheduleUpdate);
window.addEventListener("pageshow", scheduleUpdate);
markCurrentSection();
