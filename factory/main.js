// in main.js

// 1) placeholder until we load real data
window.cfg = null;

// 2) listen for the init message
window.addEventListener("message", (event) => {
  const d = event.data;
  if (d.action === "initFactory") {
    // stash your config
    window.cfg = {
      factory: d.factoryCfg,
      vehicles: d.vehicleCfg,
      upgrades: d.upgradeCfg,
      machines: d.machineCfg
    };

    // now you can render the skills page, machine page, etc.
    renderSkills();
    renderMachines();
    updateHome();
  }

  // you can also listen for updates:
  if (d.action === "factory:update") {
    // update your state + UI
  }
});


// ───────────────
// 2) App state (would come from server)
let playerSkills = { body:0, engine:0, transmission:0 };
let balance = 10000, taxes = 230;

// ───────────────
// 3) Render Home stats
function updateUI() {
  document.getElementById("revenue").innerText = `$${balance}`;
  document.getElementById("taxes").innerText   = `$${taxes}`;
}
function deposit() {
  let amt=+document.getElementById("money-amount").value;
  if(amt>0){ balance+=amt; updateUI(); }
}
function withdraw(){
  let amt=+document.getElementById("money-amount").value;
  if(amt>0 && balance>=amt){ balance-=amt; updateUI(); }
}

// ───────────────
// 4) Dynamic Skill Trees
function renderSkills() {
  const container = document.getElementById("skills-container");
  container.innerHTML = "";
  for(const [skillName, levels] of Object.entries(window.cfg.upgrades)) {
    const tree = document.createElement("div");
    tree.className = "skill-tree";
    const title = document.createElement("h3");
    title.innerText = skillName.charAt(0).toUpperCase() + skillName.slice(1);
    tree.appendChild(title);

    levels.forEach(({up_lvl, type, price})=>{
      const lvlDiv = document.createElement("div");
      lvlDiv.className = "skill-level";
      const owned = playerSkills[skillName] >= up_lvl;
      const next   = playerSkills[skillName] === up_lvl-1;
      if(!owned && !next) lvlDiv.classList.add("locked");

      lvlDiv.innerHTML = `
        <span>Level ${up_lvl}: ${type}</span>
        <span>$${price}</span>
      `;
      if(next) {
        const btn = document.createElement("button");
        btn.innerText = "Buy";
        btn.onclick = ()=>buySkill(skillName, up_lvl, price);
        lvlDiv.appendChild(btn);
      } else if(owned) {
        const done = document.createElement("span");
        done.innerText = "✓";
        lvlDiv.appendChild(done);
      }
      tree.appendChild(lvlDiv);
    });

    container.appendChild(tree);
  }
}

// ───────────────
// 5) Purchase logic
function buySkill(skillName, level, price) {
  if(balance < price) return alert("Not enough money");
  balance -= price;
  playerSkills[skillName] = level;
  updateUI(); renderSkills();
  // TODO: send NUI message back to server to persist:
  // fetch(`https://${GetParentResourceName()}/skill:buy`, {...})
}

// ───────────────
// 6) page nav & init
document.querySelectorAll(".sidebar button").forEach(btn=>{
  btn.addEventListener("click", ()=>{
    document.querySelectorAll(".page").forEach(p=>p.classList.remove("active"));
    document.getElementById(btn.dataset.page).classList.add("active");
    if(btn.dataset.page==="skills") renderSkills();
  });
});
updateUI();
