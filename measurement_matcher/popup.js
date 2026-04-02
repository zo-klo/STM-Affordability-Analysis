const waistInput = document.getElementById("waist");
const bustInput = document.getElementById("bust");
const toleranceInput = document.getElementById("tolerance");
const saveButton = document.getElementById("save");

// Load saved values when popup opens
chrome.storage.sync.get(["waist", "bust", "tolerance"], (data) => {
  if (data.waist) waistInput.value = data.waist;
  if (data.bust) bustInput.value = data.bust;
  if (data.tolerance) toleranceInput.value = data.tolerance;
});

// Save values
saveButton.addEventListener("click", () => {
  const waist = parseFloat(waistInput.value);
  const bust = parseFloat(bustInput.value);
  const tolerance = parseFloat(toleranceInput.value);

  chrome.storage.sync.set({ waist, bust, tolerance }, () => {
    window.close();
  });
});