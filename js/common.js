// Game state — persisted in localStorage (agents.md spec)
const GAME_STATE_KEY = 'animalFriendsRescue';

const defaultState = {
  currentScreen: 'HOME',
  selectedStage: 1,
  completedStages: [],
  stars: 0
};

let state = { ...defaultState };

// Load saved state
function loadState() {
  try {
    const raw = localStorage.getItem(GAME_STATE_KEY);
    if (raw) {
      state = { ...defaultState, ...JSON.parse(raw) };
    }
  } catch (e) {
    // ignore parse errors, use defaults
  }
}

// Save state
function saveState() {
  try {
    localStorage.setItem(GAME_STATE_KEY, JSON.stringify(state));
  } catch (e) {
    // ignore quota errors
  }
}

// Update star counter UI
function updateStarUI() {
  // Star counter can be added later per screen
}

// Navigate to a page
function navigateTo(page) {
  state.currentScreen = page.toUpperCase();
  saveState();
  window.location.href = page + '.html';
}
