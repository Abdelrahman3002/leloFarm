// Home screen logic
const playBunny = document.getElementById('play-bunny');

// Bunny navigates to Page 2 (Game Map)
if (playBunny) {
  playBunny.addEventListener('click', (e) => {
    e.preventDefault();
    navigateTo('map');
  });

  playBunny.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      playBunny.click();
    }
  });
}

// Initialize
function init() {
  loadState();
}

init();
