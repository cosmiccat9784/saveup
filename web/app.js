const STORAGE_KEY = "saveup_web_v1";

const projectListEl = document.getElementById("projectList");
const projectEmptyEl = document.getElementById("projectEmpty");
const detailEl = document.getElementById("detail");

const projectModal = document.getElementById("projectModal");
const projectForm = document.getElementById("projectForm");
const projectModalTitle = document.getElementById("projectModalTitle");
const projectNameInput = document.getElementById("projectNameInput");
const projectTargetInput = document.getElementById("projectTargetInput");

const moneyModal = document.getElementById("moneyModal");
const moneyForm = document.getElementById("moneyForm");
const moneyAmountInput = document.getElementById("moneyAmountInput");

const state = loadState();
let selectedProjectId = state.projects[0]?.id ?? null;
let editingProjectId = null;

document.getElementById("newProjectBtn").addEventListener("click", () => {
  editingProjectId = null;
  projectModalTitle.textContent = "New Project";
  projectNameInput.value = "";
  projectTargetInput.value = "";
  projectModal.showModal();
});

projectForm.addEventListener("submit", (event) => {
  event.preventDefault();
  const name = projectNameInput.value.trim();
  const target = Number(projectTargetInput.value);

  if (!name || !(target > 0)) return;

  if (editingProjectId) {
    const project = state.projects.find((p) => p.id === editingProjectId);
    if (!project) return;
    project.name = name;
    project.targetAmount = target;
  } else {
    const project = {
      id: crypto.randomUUID(),
      name,
      targetAmount: target,
      currentAmount: 0,
      createdAt: new Date().toISOString(),
    };
    state.projects.push(project);
    selectedProjectId = project.id;
  }

  saveState();
  render();
  projectModal.close();
});

moneyForm.addEventListener("submit", (event) => {
  event.preventDefault();
  const amount = Number(moneyAmountInput.value);
  if (!(amount > 0)) return;

  const project = getSelectedProject();
  if (!project) return;

  project.currentAmount += amount;
  state.contributions.push({
    id: crypto.randomUUID(),
    projectId: project.id,
    amount,
    date: new Date().toISOString(),
  });

  saveState();
  render();
  moneyModal.close();
  moneyAmountInput.value = "";
});

function loadState() {
  const raw = localStorage.getItem(STORAGE_KEY);
  if (!raw) return { projects: [], contributions: [] };

  try {
    const parsed = JSON.parse(raw);
    return {
      projects: Array.isArray(parsed.projects) ? parsed.projects : [],
      contributions: Array.isArray(parsed.contributions) ? parsed.contributions : [],
    };
  } catch {
    return { projects: [], contributions: [] };
  }
}

function saveState() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
}

function formatMoney(value) {
  return new Intl.NumberFormat(undefined, {
    style: "currency",
    currency: "USD",
    maximumFractionDigits: 2,
  }).format(value);
}

function getSelectedProject() {
  return state.projects.find((p) => p.id === selectedProjectId) ?? null;
}

function render() {
  renderProjectList();
  renderDetail();
}

function renderProjectList() {
  const sorted = [...state.projects].sort(
    (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
  );

  projectListEl.innerHTML = "";
  projectEmptyEl.style.display = sorted.length ? "none" : "block";

  sorted.forEach((project) => {
    const percent = project.targetAmount > 0
      ? Math.min((project.currentAmount / project.targetAmount) * 100, 100)
      : 0;

    const item = document.createElement("button");
    item.type = "button";
    item.className = `project-item ${project.id === selectedProjectId ? "active" : ""}`;
    item.innerHTML = `
      <div class="project-item-title">${escapeHtml(project.name)}</div>
      <div class="project-item-meta">${Math.round(percent)}% complete</div>
      <div class="mini-track"><div class="mini-bar" style="width:${percent}%;"></div></div>
    `;
    item.addEventListener("click", () => {
      selectedProjectId = project.id;
      render();
    });

    projectListEl.appendChild(item);
  });
}

function renderDetail() {
  const project = getSelectedProject();

  if (!project) {
    detailEl.innerHTML = `
      <div class="detail-card">
        <h2>Create a project</h2>
        <p class="muted">Tap “+ New” to create your first savings goal.</p>
      </div>
    `;
    return;
  }

  const percent = project.targetAmount > 0
    ? Math.min((project.currentAmount / project.targetAmount) * 100, 100)
    : 0;

  const history = state.contributions
    .filter((c) => c.projectId === project.id)
    .sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime())
    .slice(0, 20);

  detailEl.innerHTML = `
    <section class="detail-card">
      <div class="detail-header">
        <h2 class="detail-title">${escapeHtml(project.name)}</h2>
        <div class="actions">
          <button id="editProjectBtn" class="btn" type="button">Edit</button>
          <button id="deleteProjectBtn" class="btn btn-danger" type="button">Delete</button>
        </div>
      </div>

      <div class="ring-wrap" style="--progress:${percent};">
        <div class="ring-center">
          <div class="ring-total">${formatMoney(project.currentAmount)}</div>
          <div class="ring-sub">of ${formatMoney(project.targetAmount)}</div>
          <div class="ring-sub">${Math.round(percent)}% complete</div>
        </div>
      </div>

      <div class="actions">
        <button id="addMoneyBtn" class="btn btn-primary" type="button">Add Money</button>
      </div>

      <h3 class="section-title">Contribution History</h3>
      <ul class="history-list">
        ${
          history.length
            ? history
                .map(
                  (item) => `
                    <li class="history-item">
                      <span class="muted">${new Date(item.date).toLocaleString()}</span>
                      <strong>${formatMoney(item.amount)}</strong>
                    </li>
                  `
                )
                .join("")
            : `<li class="history-item"><span class="muted">No contributions yet</span><span></span></li>`
        }
      </ul>
    </section>
  `;

  document.getElementById("addMoneyBtn").addEventListener("click", () => {
    moneyAmountInput.value = "";
    moneyModal.showModal();
  });

  document.getElementById("editProjectBtn").addEventListener("click", () => {
    editingProjectId = project.id;
    projectModalTitle.textContent = "Edit Project";
    projectNameInput.value = project.name;
    projectTargetInput.value = String(project.targetAmount);
    projectModal.showModal();
  });

  document.getElementById("deleteProjectBtn").addEventListener("click", () => {
    const ok = confirm(`Delete "${project.name}" and all contributions?`);
    if (!ok) return;

    state.projects = state.projects.filter((p) => p.id !== project.id);
    state.contributions = state.contributions.filter((c) => c.projectId !== project.id);

    selectedProjectId = state.projects[0]?.id ?? null;
    saveState();
    render();
  });
}

function escapeHtml(value) {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#39;");
}

render();
