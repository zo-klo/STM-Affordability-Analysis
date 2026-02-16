// ===== USER SETTINGS (hardcoded for now) =====
const USER_WAIST = 28;      // your waist size
const TOLERANCE = 0.5;      // +/- allowed difference

// ===== FIND MEASUREMENTS =====
const listItems = document.querySelectorAll(".product-details-group li");

let itemWaist = null;

listItems.forEach(li => {
  const label = li.querySelector("strong")?.innerText
    .replace(":", "")
    .trim()
    .toLowerCase();

  if (label === "waist") {
    const match = li.innerText.match(/([\d.]+)\s*"/);
    if (match) {
      itemWaist = parseFloat(match[1]);
    }
  }
});

// ===== IF WE FOUND A WAIST, COMPARE IT =====
if (itemWaist !== null) {

  const difference = itemWaist - USER_WAIST;
  const isMatch = Math.abs(difference) <= TOLERANCE;

  // ===== CREATE SIMPLE RESULT BANNER =====
  const banner = document.createElement("div");

  banner.style.position = "fixed";
  banner.style.top = "10px";
  banner.style.right = "10px";
  banner.style.padding = "10px 15px";
  banner.style.zIndex = "9999";
  banner.style.fontWeight = "bold";
  banner.style.borderRadius = "6px";
  banner.style.color = "white";

  if (isMatch) {
    banner.textContent = `✔ FITS (Waist ${itemWaist}")`;
    banner.style.backgroundColor = "green";
  } else {
    banner.textContent = `✖ NO FIT (Waist ${itemWaist}")`;
    banner.style.backgroundColor = "red";
  }

  document.body.appendChild(banner);
}
