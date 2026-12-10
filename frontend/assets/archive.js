const archiveId = decodeURIComponent(location.pathname.split("/").filter(Boolean).pop() || "");
const api = async (path, options={}) => { const r=await fetch(path,options); if(!r.ok) throw new Error(`${r.status} ${r.statusText}`); return r.status===204?null:r.json(); };
const title = document.querySelector("#archive-title");
const objects = document.querySelector("#objects");
async function load() {
  try {
    const archive = await api(`/api/archives/${encodeURIComponent(archiveId)}`);
    title.textContent = archive.name;
    document.querySelector("#archive-meta").textContent = `${archive.object_count ?? 0} related objects · ${archive.status || "ready"}`;
    const rows = await api(`/api/archives/${encodeURIComponent(archiveId)}/objects`);
    objects.innerHTML = rows.length ? rows.map(o=>`<div class="object-row"><div><strong>${esc(o.type)}</strong><div class="card-meta">${esc(o.filename || o.id)}</div></div><span class="tag">${esc(o.status)}</span></div>`).join("") : "No objects yet.";
  } catch(e) { title.textContent="Archive unavailable"; objects.textContent=e.message; }
}
function esc(v){return String(v??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));}
document.querySelector("#reload").addEventListener("click",load);
document.querySelector("#file-input").addEventListener("change",async e=>{
  const form=new FormData(); for(const f of e.target.files) form.append("files",f);
  try { await api(`/api/archives/${encodeURIComponent(archiveId)}/upload`,{method:"POST",body:form}); document.querySelector("#activity").textContent="Upload accepted."; await load(); }
  catch(err){alert(`Upload failed: ${err.message}`);}
});
document.querySelector("#process").addEventListener("click",async()=>{
  try { const job=await api(`/api/archives/${encodeURIComponent(archiveId)}/process`,{method:"POST"}); document.querySelector("#activity").textContent=`Processing job queued: ${job.id}`; }
  catch(e){alert(`Could not start processing: ${e.message}`);}
});
load();
