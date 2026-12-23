document.addEventListener('DOMContentLoaded', function () {
  var toggle = document.getElementById('navToggle');
  var links = document.getElementById('navLinks');

  if (toggle && links) {
    toggle.addEventListener('click', function () {
      var isOpen = links.classList.toggle('open');
      toggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });
    links.querySelectorAll('a').forEach(function (a) {
      a.addEventListener('click', function () {
        links.classList.remove('open');
        toggle.setAttribute('aria-expanded', 'false');
      });
    });
  }

  // Work page: category filter pills
  var pillRow = document.querySelector('[data-pills]');
  if (pillRow) {
    var pills = pillRow.querySelectorAll('.pill');
    var cards = document.querySelectorAll('[data-project]');
    pills.forEach(function (pill) {
      pill.addEventListener('click', function () {
        pills.forEach(function (p) { p.classList.remove('pill-active'); });
        pill.classList.add('pill-active');
        var cat = pill.getAttribute('data-category');
        cards.forEach(function (card) {
          var show = cat === 'All' || card.getAttribute('data-category') === cat;
          card.style.display = show ? '' : 'none';
        });
      });
    });
  }
});
