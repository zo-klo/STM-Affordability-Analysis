console.log("Fit extension running");
chrome.storage.sync.get(["waist", "bust", "tolerance"], (settings) => {

  const USER_WAIST = parseFloat(settings.waist);
  const USER_BUST = parseFloat(settings.bust);
  const TOLERANCE = parseFloat(settings.tolerance);

if (
  isNaN(USER_WAIST) ||
  isNaN(USER_BUST) ||
  isNaN(TOLERANCE)
) return;

  // ALL YOUR LOGIC MUST BE HERE
  const listItems = document.querySelectorAll(".product-details-group li");

  let itemWaist = null;
  let itemBust = null;

  listItems.forEach(li => {
    const label = li.querySelector("strong")?.innerText
      .replace(":", "")
      .trim()
      .toLowerCase();

    const match = li.innerText.match(/([\d.]+)\s*"/);
    if (!match) return;

    const value = parseFloat(match[1]);

    if (label === "waist") itemWaist = value;
    if (label === "bust") itemBust = value;
  });

  if (itemWaist === null && itemBust === null) return;

  const waistMatch =
    itemWaist !== null &&
    Math.abs(itemWaist - USER_WAIST) <= TOLERANCE;

  const bustMatch =
    itemBust !== null &&
    Math.abs(itemBust - USER_BUST) <= TOLERANCE;

  const overallMatch = waistMatch && bustMatch;

  // banner creation here...

});