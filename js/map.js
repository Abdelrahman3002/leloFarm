// Map screen logic
const backToHome = document.getElementById('back-to-home');
const stageCards = document.querySelectorAll('.stage-card-holder');

// Back button returns to Home
if (backToHome) {
  backToHome.addEventListener('click', (e) => {
    e.preventDefault();
    navigateTo('index');
  });

  backToHome.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      backToHome.click();
    }
  });
}

// Stage card click → select that stage and navigate to GAMEPLAY
function handleStageClick(stageNum) {
  state.selectedStage = stageNum;
  state.currentScreen = 'GAMEPLAY';
  saveState();
  console.log(`Stage ${stageNum} selected`);
  navigateTo('gameplay');
}

stageCards.forEach((card, index) => {
  const stageNum = index + 1;
  card.addEventListener('click', (e) => {
    e.preventDefault();
    handleStageClick(stageNum);
  });
  card.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      card.click();
    }
  });
});

// Initialize
function init() {
  loadState();
}

init();
