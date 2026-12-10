const api = async (path, options={}) => {
  const response = await fetch(path, options);
  if (!response.ok) throw new Error(`${response.status} ${response.statusText}`);
  return response.status === 204 ? null : response.json();
};
const grid = document.querySelector("#archive-grid");
const state = document.querySelector("#api-state");
let archives = [];
async function loadArchives() {
  try {
    archives = await api("/api/archives");
    state.textContent = "API connected";
    render();
  } catch (error) {
    state.textContent = "API unavailable";
    grid.innerHTML = `<div class="empty">The backend API is not responding yet.<br><small>${error.message}</small></div>`;
  }
}
function render() {
  const q = document.querySelector("#search").value.toLowerCase();
  const filtered = archives.filter(a => (a.name || "").toLowerCase().includes(q));
  grid.innerHTML = filtered.length ? filtered.map(a => `<a class="archive-card" href="/archive/${encodeURIComponent(a.id)}"><h3>${escapeHtml(a.name)}</h3><div class="card-meta">${a.object_count ?? 0} objects · ${escapeHtml(a.status || "ready")}</div></a>`).join("") : `<div class="empty">No archives found.</div>`;
}
function escapeHtml(value) { return String(value ?? "").replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c])); }
document.querySelector("#refresh").addEventListener("click", loadArchives);
document.querySelector("#search").addEventListener("input", render);
const dialog = document.querySelector("#create-dialog");
document.querySelector("#new-archive").addEventListener("click", () => dialog.showModal());
document.querySelector("#create-form").addEventListener("submit", async e => {
  if (e.submitter?.id !== "create-submit") return;
  e.preventDefault();
  try {
    const name = document.querySelector("#archive-name").value.trim();
    const created = await api("/api/archives", {method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({name})});
    dialog.close(); location.href = `/archive/${encodeURIComponent(created.id)}`;
  } catch (error) { alert(`Could not create archive: ${error.message}`); }
});
loadArchives();
