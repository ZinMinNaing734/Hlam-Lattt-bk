<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession Session = request.getSession(false);
    if (Session == null || Session.getAttribute("admin_id") == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
    String username = (String) Session.getAttribute("admin_name");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Foundation Admin Dashboard</title>
  <style>
    /* ===========================
       Variables & base styles
       =========================== */
    :root{
      --bg: #f6f8fb;
      --card: #ffffff;
      --muted: #6b7280;
      --accent: #0ea5a4; /* teal-ish */
      --danger: #ef4444;
      --warning: #f59e0b;
      --success: #10b981;
      --glass: rgba(255,255,255,0.7);
      --radius: 12px;
      --shadow: 0 6px 18px rgba(15,23,42,0.08);
      --max-width: 1200px;
      --transition: 200ms cubic-bezier(.2,.9,.2,1);
      font-family: Inter, ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
    }

    *{box-sizing: border-box}
    html,body{height:100%}
    body{
      margin:0;
      background: linear-gradient(180deg,#f3f6fb 0%,var(--bg) 100%);
      color:#0f172a;
      -webkit-font-smoothing:antialiased;
      -moz-osx-font-smoothing:grayscale;
      padding:24px;
      display:flex;
      justify-content:center;
      align-items:flex-start;
      gap:16px;
      font-size:14px;
    }

    /* Container */
    .wrap{
      width:100%;
      max-width:var(--max-width);
      display:grid;
      grid-template-columns:260px 1fr;
      gap:20px;
      align-items:start;
    }

    /* ===========================
       Sidebar
       =========================== */
    .sidebar{
      background:var(--card);
      border-radius:var(--radius);
      box-shadow:var(--shadow);
      padding:18px;
      height:calc(100vh - 48px);
      position:sticky;
      top:24px;
      overflow:auto;
    }
    .brand{
      display:flex;
      gap:10px;
      align-items:center;
      margin-bottom:14px;
    }
    .logo{
      width:44px;height:44px;border-radius:10px;
      background:linear-gradient(135deg,var(--accent),#60a5fa);
      display:flex;align-items:center;justify-content:center;
      color:#fff;font-weight:700;
      box-shadow:0 6px 14px rgba(14,165,164,0.18);
    }
    .brand h1{font-size:15px;margin:0}
    nav ul{list-style:none;padding:0;margin:12px 0}
    nav li{margin:8px 0}
    .nav-link{
      display:flex;align-items:center;gap:12px;padding:10px;border-radius:10px;color:var(--muted);
      text-decoration:none;transition:var(--transition);
    }
    .nav-link:hover{background:#f3f6fb;color:#0f172a}
    .nav-link.active{background:linear-gradient(90deg,rgba(14,165,164,0.08),rgba(96,165,250,0.04)); color:var(--accent); font-weight:600}

    /* collapse btn for mobile */
    .collapse-btn{
      display:none;
      background:transparent;border:1px solid #e6eef8;padding:8px;border-radius:8px;margin-top:8px;
      width:100%;
      color:var(--muted);
    }

    /* ===========================
       Main content
       =========================== */
    .main{
      min-height:calc(100vh - 48px);
    }
    .topbar{
      display:flex;align-items:center;justify-content:space-between;gap:16px;margin-bottom:18px;
    }
    .search{
      flex:1;display:flex;gap:12px;align-items:center;background:var(--card);padding:10px;border-radius:12px;box-shadow:var(--shadow);
    }
    .search input{border:0;outline:0;font-size:14px;width:100%}
    .actions{display:flex;gap:12px;align-items:center}

    .kpis{
      display:grid;
      grid-template-columns:repeat(4,1fr);
      gap:14px;
      margin-bottom:18px;
    }
    .card{
      background:var(--card);
      padding:14px;border-radius:12px;box-shadow:var(--shadow);
    }
    .kpi-title{font-size:12px;color:var(--muted);margin-bottom:8px}
    .kpi-value{font-size:20px;font-weight:700}

    /* two-column below */
    .grid{
      display:grid;
      grid-template-columns: 1fr 420px;
      gap:16px;
      align-items:start;
    }

    /* Requests list */
    .requests{
      display:flex;flex-direction:column;gap:12px;
    }
    .request-item{
      display:flex;justify-content:space-between;align-items:center;gap:12px;padding:12px;border-radius:10px;background:linear-gradient(180deg,rgba(255,255,255,0.9),var(--card));
      border:1px solid #eef3fb;
    }
    .request-meta{display:flex;flex-direction:column;gap:6px}
    .req-title{font-weight:600}
    .req-sub{font-size:12px;color:var(--muted)}
    .req-actions{display:flex;gap:8px;align-items:center}

    .btn{
      display:inline-flex;align-items:center;gap:8px;padding:8px 12px;border-radius:9px;border:0;cursor:pointer;font-weight:600;
      transition:var(--transition);
    }
    .btn-outline{background:transparent;border:1px solid #e6eef8;color:var(--muted)}
    .btn-approve{background:var(--success);color:white}
    .btn-reject{background:transparent;border:1px solid #fbe7e7;color:var(--danger)}
    .btn-view{background:transparent;border:1px solid #e6eef8;color:var(--muted)}

    /* Campaigns panel */
    .campaigns{display:flex;flex-direction:column;gap:12px}
    .campaign{
      padding:12px;border-radius:10px;background:var(--card);box-shadow:var(--shadow);
    }
    .campaign .progress{height:10px;background:#f3f6fb;border-radius:999px;overflow:hidden;margin-top:8px}
    .progress > i{display:block;height:100%;background:linear-gradient(90deg,var(--accent),#60a5fa);width:40%;transition:width 600ms ease}

    /* activity feed */
    .activity{margin-top:14px;padding:12px;border-radius:10px;background:var(--card);box-shadow:var(--shadow)}
    .activity-item{display:flex;gap:10px;padding:8px 0;border-bottom:1px dashed #f1f5f9}
    .activity-item:last-child{border-bottom:0}
    .muted{color:var(--muted);font-size:13px}

    /* modal */
    .modal-backdrop{position:fixed;inset:0;background:rgba(2,6,23,0.45);display:none;align-items:center;justify-content:center;padding:20px;z-index:60}
    .modal{background:var(--card);border-radius:12px;max-width:880px;width:100%;box-shadow:0 20px 60px rgba(2,6,23,0.45);padding:18px;transform:translateY(12px);transition:var(--transition)}
    .modal-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:12px}
    .modal-body{display:grid;grid-template-columns:1fr 320px;gap:12px}
    .badge{padding:6px 8px;border-radius:999px;font-weight:700;font-size:12px}

    /* responsiveness */
    @media (max-width:1000px){
      .wrap{grid-template-columns: 1fr; padding:12px}
      .sidebar{position:relative;height:auto;display:none} /* hidden by default on small */
      .collapse-btn{display:block}
      .grid{grid-template-columns:1fr}
      .kpis{grid-template-columns:repeat(2,1fr)}
      .modal-body{grid-template-columns:1fr}
    }
    @media (max-width:600px){
      .kpis{grid-template-columns:repeat(1,1fr)}
      .search{display:none}
    }

    /* small utilities */
    .tiny{font-size:12px;color:var(--muted)}
    .flex{display:flex;align-items:center;gap:8px}
    .text-right{text-align:right}
    .pill{padding:6px 10px;border-radius:999px;font-weight:700;font-size:12px}
    .urgent{background:linear-gradient(90deg,#fee2e2,#fff);color:var(--danger);border:1px solid #fdecea}
    .high{background:linear-gradient(90deg,#fff7ed,#fff);color:var(--warning);border:1px solid #fff3e0}
    .normal{background:linear-gradient(90deg,#ecfeff,#fff);color:var(--accent);border:1px solid #e0f2f1}
  </style>
</head>
<body>
  <div class="wrap">
    <!-- SIDEBAR -->
    <aside class="sidebar" id="sidebar">
      <div class="brand">
        <div class="logo">FD</div>
        <div>
          <h1>Foundation Admin</h1>
          <div class="tiny">Control Panel</div>
        </div>
      </div>

      <button class="collapse-btn" id="openSidebar">Show Menu</button>

      <nav>
        <ul>
          <li><a class="nav-link active" href="#"><span>🏠</span> Dashboard</a></li>
          <li><a class="nav-link" href="requestview.jsp"><span>📨</span> Manage Requests <span class="tiny" style="margin-left:auto">34</span></a></li>
          <li><a class="nav-link" href="#"><span>💸</span> Manage Donations</a></li>
          <li><a class="nav-link" href="#"><span>👥</span> Users</a></li>
          <li><a class="nav-link" href="#"><span>📊</span> Reports</a></li>
          <li><a class="nav-link" href="#"><span>⚙️</span> Settings</a></li>
        </ul>
      </nav>

      <hr style="border:none;border-top:1px solid #f1f5f9;margin:14px 0">
      <div class="tiny">Logged in as</div>
      <div style="display:flex;gap:10px;margin-top:8px;align-items:center">
        <div style="width:44px;height:44px;border-radius:10px;background:#eef2ff;display:flex;align-items:center;justify-content:center">A</div>
        <div>
          <div style="font-weight:700">Admin Name</div>
          <div class="muted">admin@foundation.org</div>
        </div>
      </div>
    </aside>

    <!-- MAIN -->
    <main class="main">
      <!-- topbar -->
      <div class="topbar">
        <div style="display:flex;align-items:center;gap:12px;width:100%">
          <button class="btn btn-outline" id="toggleSidebar">☰</button>

          <div class="search" role="search" aria-label="Search requests or campaigns">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" aria-hidden><path d="M21 21l-4.35-4.35" stroke="#9CA3AF" stroke-linecap="round" stroke-linejoin="round"/></svg>
            <input placeholder="Search by name, category, id..." />
          </div>
        </div>

        <div class="actions">
          <button class="btn btn-outline">🔔 <span class="tiny">3</span></button>
          <div style="display:flex;gap:8px;align-items:center">
            <div style="text-align:right">
              <div style="font-weight:700">Admin</div>
              <div class="muted tiny">Administrator</div>
            </div>
            <div style="width:44px;height:44px;border-radius:10px;background:#e6f7f6;display:flex;align-items:center;justify-content:center">A</div>
          </div>
        </div>
      </div>

      <!-- KPIs -->
      <div class="kpis">
        <div class="card">
          <div class="kpi-title">Pending Requests</div>
          <div class="kpi-value">34</div>
          <div class="tiny muted">3 new today</div>
        </div>
        <div class="card">
          <div class="kpi-title">Active Campaigns</div>
          <div class="kpi-value">12</div>
          <div class="tiny muted">4 ending soon</div>
        </div>
        <div class="card">
          <div class="kpi-title">Total Donors</div>
          <div class="kpi-value">1,842</div>
          <div class="tiny muted">+24 last week</div>
        </div>
        <div class="card">
          <div class="kpi-title">Funds Raised</div>
          <div class="kpi-value">$48,600</div>
          <div class="tiny muted">This month</div>
        </div>
      </div>

      <!-- two-column: requests + campaigns -->
      <section class="grid">
        <div>
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px">
            <h3 style="margin:0">Pending Help Requests</h3>
            <div class="tiny muted">Filter:
              <select style="border:0;background:transparent">
                <option>All</option>
                <option>Flood</option>
                <option>Education</option>
                <option>Health</option>
                <option>Animal</option>
              </select>
            </div>
          </div>

          <div class="requests" id="requestsList">
            <!-- sample request -->
            <div class="request-item" data-id="r1">
              <div style="display:flex;gap:12px;align-items:center">
                <div style="width:56px;height:56px;border-radius:8px;background:#fff7ed;display:flex;align-items:center;justify-content:center">📷</div>
                <div class="request-meta">
                  <div class="req-title">Flood damage — Hlaing township</div>
                  <div class="req-sub">Category: Flood • Requested: $1200 • Deadline: Aug 20, 2025</div>
                </div>
              </div>
              <div class="req-actions">
                <div class="pill urgent">Critical</div>
                <button class="btn btn-view" onclick="openRequest('r1')">View</button>
                <button class="btn btn-approve" onclick="approveRequest('r1')">Approve</button>
                <button class="btn btn-reject" onclick="rejectRequest('r1')">Reject</button>
              </div>
            </div>

            <div class="request-item" data-id="r2">
              <div style="display:flex;gap:12px;align-items:center">
                <div style="width:56px;height:56px;border-radius:8px;background:#ecfeff;display:flex;align-items:center;justify-content:center">🎓</div>
                <div class="request-meta">
                  <div class="req-title">School fees support — Maung Maung</div>
                  <div class="req-sub">Category: Education • Requested: $300 • Deadline: Sep 5, 2025</div>
                </div>
              </div>
              <div class="req-actions">
                <div class="pill normal">Normal</div>
                <button class="btn btn-view" onclick="openRequest('r2')">View</button>
                <button class="btn btn-approve" onclick="approveRequest('r2')">Approve</button>
                <button class="btn btn-reject" onclick="rejectRequest('r2')">Reject</button>
              </div>
            </div>

            <!-- more items... -->
          </div>

          <!-- activity feed -->
          <div class="activity" style="margin-top:12px">
            <div style="display:flex;justify-content:space-between;align-items:center">
              <div style="font-weight:700">Recent Activity</div>
              <div class="tiny muted">Live</div>
            </div>
            <div style="margin-top:10px">
              <div class="activity-item">
                <div style="width:40px;height:40px;background:#fff7ed;border-radius:8px;display:flex;align-items:center;justify-content:center">💸</div>
                <div>
                  <div style="font-weight:700">$120 donated to Flood campaign</div>
                  <div class="muted">by donor: user123 • 2 hours ago</div>
                </div>
              </div>

              <div class="activity-item">
                <div style="width:40px;height:40px;background:#ecfeff;border-radius:8px;display:flex;align-items:center;justify-content:center">📝</div>
                <div>
                  <div style="font-weight:700">New request submitted: Pet rescue</div>
                  <div class="muted">by: petlover • 1 day ago</div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- right column: campaigns -->
        <aside>
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px">
            <h3 style="margin:0">Active Campaigns</h3>
            <button class="btn btn-outline">+ New</button>
          </div>

          <div class="campaigns">
            <div class="campaign">
              <div style="display:flex;justify-content:space-between;align-items:center">
                <div>
                  <div style="font-weight:700">Flood Relief — Hlaing</div>
                  <div class="tiny muted">Goal: $5,000 • Raised: $3,400</div>
                </div>
                <div class="text-right">
                  <div style="font-weight:700">68%</div>
                  <div class="tiny muted">Due: Aug 20, 2025</div>
                </div>
              </div>
              <div class="progress"><i style="width:68%"></i></div>
              <div style="display:flex;gap:8px;margin-top:10px">
                <button class="btn btn-outline">Edit</button>
                <button class="btn btn-outline">Share</button>
                <button class="btn btn-reject">Close</button>
              </div>
            </div>

            <div class="campaign">
              <div style="display:flex;justify-content:space-between;align-items:center">
                <div>
                  <div style="font-weight:700">School Fees — Maung Maung</div>
                  <div class="tiny muted">Goal: $800 • Raised: $300</div>
                  </div>
                <div class="text-right">
                  <div style="font-weight:700">38%</div>
                  <div class="tiny muted">Due: Sep 5, 2025</div>
                </div>
              </div>
              <div class="progress"><i style="width:38%"></i></div>
              <div style="display:flex;gap:8px;margin-top:10px">
                <button class="btn btn-outline">Edit</button>
                <button class="btn btn-outline">Share</button>
                <button class="btn btn-reject">Close</button>
              </div>
            </div>
          </div>
        </aside>
      </section>
    </main>
  </div>

  <!-- Modal for Request Details -->
  <div class="modal-backdrop" id="modal">
    <div class="modal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
      <div class="modal-header">
        <div>
          <div id="modalTitle" style="font-weight:800">Request details</div>
          <div class="muted tiny" id="modalSub">Request ID: — • Submitted: —</div>
        </div>
        <div style="display:flex;gap:8px;align-items:center">
          <button class="btn btn-outline" onclick="closeModal()">Close</button>
        </div>
      </div>

      <div class="modal-body">
        <div>
          <div id="modalContent">
            <!-- dynamic content -->
            <p class="tiny muted">Select a request to see details. You will see photos, description, contact and supporting docs here.</p>
          </div>
          <div style="margin-top:12px;display:flex;gap:8px">
            <button class="btn btn-approve" id="modalApprove">Approve</button>
            <button class="btn btn-reject" id="modalReject">Reject</button>
            <button class="btn btn-outline" onclick="closeModal()">Close</button>
          </div>
        </div>

        <aside style="background:#fbfdff;padding:12px;border-radius:10px">
          <div style="font-weight:700;margin-bottom:8px">Verification</div>
          <div class="tiny muted">Checklist</div>
          <ul style="margin-top:8px">
            <li><input type="checkbox" id="v1"> Identity verified</li>
            <li><input type="checkbox" id="v2"> Supporting doc attached</li>
            <li><input type="checkbox" id="v3"> Local volunteers confirmed</li>
          </ul>

          <div style="margin-top:12px">
            <div class="tiny muted">Admin note</div>
            <textarea id="adminNote" rows="4" style="width:100%;margin-top:6px;border-radius:8px;padding:8px;border:1px solid #eef3fb"></textarea>
          </div>
        </aside>
      </div>
    </div>
  </div>

  <script>
    /* Basic JS for interactivity. For production, replace with framework & API calls */
    const modal = document.getElementById('modal');
    const requests = {
      r1: {
        id: 'r1',
        title: 'Flood damage — Hlaing township',
        submitted: '2025-08-05',
        desc: Severe flooding destroyed roof and basic furniture. Family of 5 needs temporary shelter and repairs. Attached photos show waterline and damaged roof. Requested amount: $1200.,
        contact: 'hmaung@example.com',
        amount: 1200,
        category: 'Flood'
      },
      r2: {
        id: 'r2',
        title: 'School fees support — Maung Maung',
        submitted: '2025-07-25',
        desc: Student in grade 9 needs $300 to cover tuition and books for the semester. Family income disrupted.,
        contact: 'maung@example.com',
        amount: 300,
        category: 'Education'
      }
    };

    function openRequest(id){
      const data = requests[id];
      if(!data) return;
      document.getElementById('modalTitle').textContent = data.title;
      document.getElementById('modalSub').textContent = Request ID: ${data.id} • Submitted: ${data.submitted};
      document.getElementById('modalContent').innerHTML = `
        <div style="margin-bottom:8px"><strong>Category:</strong> ${data.category}</div>
        <div style="margin-bottom:8px"><strong>Requested amount:</strong> $${data.amount}</div>
        <div style="margin-bottom:8px"><strong>Contact:</strong> ${data.contact}</div>
        <div style="margin-top:8px"><strong>Description</strong><p class="tiny muted" style="white-space:pre-wrap">${data.desc}</p></div>
        <div style="margin-top:8px"><strong>Attachments</strong><div class="tiny muted">— photo1.jpg, doc1.pdf</div></div>
      `;
      modal.style.display = 'flex';
      // wire approve/reject in modal
      document.getElementById('modalApprove').onclick = () => { approveRequest(id); closeModal(); };
      document.getElementById('modalReject').onclick = () => { rejectRequest(id); closeModal(); };
    }

    function closeModal(){ modal.style.display = 'none'; }

    function approveRequest(id){
      // In real app: call API to approve, then update UI
      alert('Request ' + id + ' approved — it will be published to donation section.');
      // quick UI feedback: remove from pending list
      const el = document.querySelector(`[data-id="${id}"]`);
      if(el) el.remove();
    }
    function rejectRequest(id){
      const reason = prompt('Reject reason (optional):');
      alert('Request ' + id + ' rejected. Note: ' + (reason || 'no reason provided'));
      const el = document.querySelector(`[data-id="${id}"]`);
      if(el) el.remove();
    }

    // sidebar toggle for mobile
    document.getElementById('toggleSidebar').addEventListener('click', () => {
      const s = document.getElementById('sidebar');
      if(window.getComputedStyle(s).display === 'none') s.style.display = 'block';
      else s.style.display = 'none';
    });
    // open sidebar button visible inside sidebar
    document.getElementById('openSidebar').addEventListener('click', () => {
      document.getElementById('sidebar').style.display = 'none';
    });

    // close modal if clicking backdrop
    document.getElementById('modal').addEventListener('click', (e) => {
      if(e.target === modal) closeModal();
    });
  </script>
</body>
</html>