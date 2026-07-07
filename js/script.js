// Day 1: minimal mobile nav toggle so the button isn't dead.
// Day 5 polish: smooth scroll, any extra interactivity.

const navToggle = document.querySelector('.nav-toggle');
const navLinks = document.querySelector('.nav-links');

if (navToggle && navLinks) {
  navToggle.addEventListener('click', () => {
    const isOpen = navLinks.classList.toggle('open');
    navToggle.setAttribute('aria-expanded', isOpen);
  });
}

// Contact form: no backend, so build a mailto: link from the fields
// and hand off to the visitor's own email client.
const contactForm = document.getElementById('contact-form');

if (contactForm) {
  contactForm.addEventListener('submit', (e) => {
    e.preventDefault();

    const name = contactForm.name.value.trim();
    const email = contactForm.email.value.trim();
    const message = contactForm.message.value.trim();

    const subject = `Portfolio contact from ${name}`;
    const body = `${message}\n\nFrom: ${name} (${email})`;

    window.location.href =
      `mailto:liewthesavage@gmail.com?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;
  });
}
