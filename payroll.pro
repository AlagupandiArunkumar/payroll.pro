<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>PayRoll Pro — Payslip Generator</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&family=Nunito+Sans:wght@400;600;700&display=swap');

  :root {
    --bg: #f0f2f5;
    --surface: #ffffff;
    --surface2: #f5f6f8;
    --border: #dde1e7;
    --accent: #3b82f6;
    --accent2: #06b6d4;
    --gold: #f59e0b;
    --danger: #ef4444;
    --text: #1e293b;
    --muted: #64748b;
    --header-bg: #ffffff;
    --holiday: #8b5cf6;
    --leave: #f59e0b;
  }

  * { margin:0; padding:0; box-sizing:border-box; }

  body {
    font-family: 'Nunito', sans-serif;
    background: var(--bg);
    color: var(--text);
    min-height: 100vh;
  }

  header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 18px 40px;
    border-bottom: 1px solid var(--border);
    background: var(--header-bg);
    box-shadow: 0 1px 4px rgba(0,0,0,0.06);
    position: sticky; top: 0; z-index: 100;
  }
  .logo { font-family: 'Nunito', sans-serif; font-weight: 900; font-size: 1.5rem; letter-spacing: -0.5px; color: var(--text); }
  .logo span { color: var(--accent); }
  .header-sub { font-family: 'Nunito Sans', sans-serif; font-size: 0.75rem; color: var(--muted); font-weight: 600; letter-spacing: 1px; text-transform: uppercase; }

  .layout {
    display: grid;
    grid-template-columns: 340px 1fr;
    gap: 28px;
    padding: 32px 40px;
    max-width: 1280px;
    margin: 0 auto;
  }

  .panel {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 26px;
    height: fit-content;
    position: sticky;
    top: 80px;
    max-height: calc(100vh - 100px);
    overflow-y: auto;
    box-shadow: 0 2px 12px rgba(0,0,0,0.05);
  }
  .panel-title {
    font-weight: 800;
    font-size: 1rem;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--text);
  }
  .panel-title::before {
    content: '';
    display: inline-block;
    width: 4px; height: 18px;
    background: var(--accent);
    border-radius: 2px;
  }

  .section-label {
    font-size: 0.65rem;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: var(--accent2);
    margin: 20px 0 12px;
    padding-bottom: 6px;
    border-bottom: 1px solid var(--border);
  }
  .section-label:first-of-type { margin-top: 0; }

  .form-group { display: flex; flex-direction: column; gap: 5px; margin-bottom: 12px; }
  label { font-size: 0.7rem; font-weight: 700; letter-spacing: 0.8px; text-transform: uppercase; color: var(--muted); }

  input, select {
    background: var(--surface2);
    border: 1.5px solid var(--border);
    border-radius: 10px;
    padding: 9px 12px;
    color: var(--text);
    font-family: 'Nunito', sans-serif;
    font-size: 0.875rem;
    font-weight: 600;
    outline: none;
    transition: border-color 0.2s, box-shadow 0.2s;
    width: 100%;
  }
  input:focus, select:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
  }
  input[readonly] { opacity: 0.55; cursor: not-allowed; }
  select option { background: #fff; }

  .form-row   { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
  .form-row-3 { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 8px; }

  .input-absent   { border-color: rgba(239,68,68,0.45) !important; color: var(--danger) !important; }
  .input-leave    { border-color: rgba(245,158,11,0.5) !important; color: #b45309 !important; }
  .input-holiday  { border-color: rgba(139,92,246,0.5) !important; color: #7c3aed !important; }

  .attend-hint {
    font-size: 0.68rem;
    font-weight: 600;
    color: var(--muted);
    background: #eff6ff;
    border: 1px solid #bfdbfe;
    border-radius: 8px;
    padding: 8px 12px;
    margin-bottom: 14px;
    line-height: 1.7;
  }
  .attend-hint strong { color: var(--accent); font-weight: 800; }

  .btn {
    width: 100%;
    padding: 11px;
    border-radius: 10px;
    border: none;
    cursor: pointer;
    font-family: 'Nunito', sans-serif;
    font-weight: 800;
    font-size: 0.875rem;
    transition: all 0.2s;
    margin-top: 8px;
  }
  .btn-primary  { background: var(--accent); color: #fff; }
  .btn-primary:hover  { background: #2563eb; transform: translateY(-1px); box-shadow: 0 4px 16px rgba(59,130,246,0.3); }
  .btn-secondary { background: var(--surface2); color: var(--text); border: 1.5px solid var(--border); margin-top: 6px; }
  .btn-secondary:hover { border-color: var(--accent); color: var(--accent); }

  .preview-area { position: relative; }
  .preview-label {
    font-size: 0.7rem;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: var(--muted);
    margin-bottom: 16px;
    display: flex;
    align-items: center;
    gap: 10px;
  }
  .preview-label::after { content:''; flex:1; height:1px; background:var(--border); }

  .payslip {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 40px;
    animation: fadeIn 0.3s ease;
    box-shadow: 0 4px 24px rgba(0,0,0,0.07);
  }
  @keyframes fadeIn { from{opacity:0;transform:translateY(6px)} to{opacity:1;transform:translateY(0)} }

  .payslip-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 26px;
    padding-bottom: 22px;
    border-bottom: 1.5px solid var(--border);
  }
  .payslip-company { font-family: 'Nunito', sans-serif; font-weight: 900; font-size: 1.6rem; color: var(--text); }
  .payslip-company span { color: var(--accent); }
  .payslip-company-sub { font-size: 0.78rem; color: var(--muted); margin-top: 4px; font-weight: 600; }
  .payslip-meta { text-align: right; font-family: 'Nunito Sans', sans-serif; font-size: 0.75rem; color: var(--muted); }
  .ps-title { font-size: 1rem; font-weight: 800; color: var(--text); letter-spacing: 2px; text-transform: uppercase; display: block; margin-bottom: 4px; }
  .ps-period { font-size: 0.8rem; color: var(--accent2); font-weight: 700; display: block; margin-bottom: 4px; }

  .emp-grid {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 0;
    margin-bottom: 18px;
    background: var(--bg);
    border-radius: 12px;
    overflow: hidden;
    border: 1.5px solid var(--border);
  }
  .emp-field {
    padding: 13px 16px;
    border-right: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
    background: var(--surface2);
  }
  .emp-field:nth-child(3n)  { border-right: none; }
  .emp-field.last-row       { border-bottom: none; }
  .emp-field-label { font-size: 0.62rem; font-weight: 700; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 4px; }
  .emp-field-val   { font-size: 0.875rem; font-weight: 700; color: var(--text); }
  .val-cyan        { color: var(--accent2); }

  /* 5-cell attendance strip */
  .attend-strip {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 8px;
    margin-bottom: 16px;
  }
  .attend-item {
    background: var(--surface2);
    border: 1.5px solid var(--border);
    padding: 14px 8px;
    text-align: center;
    border-radius: 12px;
    position: relative;
  }
  .attend-item.is-auto {
    background: #fff7ed;
    border-color: rgba(239,68,68,0.3);
  }
  .attend-label {
    font-size: 0.57rem;
    font-weight: 700;
    letter-spacing: 0.6px;
    text-transform: uppercase;
    color: var(--muted);
    margin-bottom: 8px;
    line-height: 1.4;
  }
  .attend-val   { font-family: 'Nunito', sans-serif; font-size: 1.5rem; font-weight: 800; }
  .attend-val.w { color: var(--accent2); }
  .attend-val.p { color: #22c55e; }
  .attend-val.a { color: var(--danger); }
  .attend-val.l { color: #d97706; }
  .attend-val.h { color: var(--holiday); }

  .auto-badge {
    position: absolute;
    top: 5px; right: 6px;
    font-size: 0.48rem;
    font-weight: 900;
    letter-spacing: 0.5px;
    text-transform: uppercase;
    background: #fee2e2;
    color: #dc2626;
    border-radius: 4px;
    padding: 2px 4px;
  }

  .summary-strip {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 10px;
    margin-bottom: 22px;
  }
  .sum-item  {
    background: var(--surface2);
    border: 1.5px solid var(--border);
    padding: 16px;
    text-align: center;
    border-radius: 12px;
  }
  .sum-label { font-size: 0.65rem; font-weight: 700; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 6px; }
  .sum-val   { font-family: 'Nunito', sans-serif; font-size: 1.05rem; font-weight: 800; }
  .sum-val.g { color: var(--gold); }
  .sum-val.d { color: var(--danger); }
  .sum-val.n { color: #22c55e; }

  .ps-table { width: 100%; border-collapse: collapse; margin-bottom: 22px; }
  .ps-table th {
    text-align: left; font-size: 0.68rem; font-weight: 800; letter-spacing: 1.5px;
    text-transform: uppercase; color: var(--accent); padding: 12px 16px;
    background: #eff6ff; border-bottom: 1.5px solid var(--border);
  }
  .ps-table th:nth-child(2), .ps-table th:nth-child(4) { text-align: right; }
  .ps-table td {
    padding: 11px 16px; font-size: 0.875rem; font-weight: 600;
    border-bottom: 1px solid var(--border); vertical-align: top; color: var(--text);
  }
  .ps-table tr:last-child td { border-bottom: none; }
  .ps-table tr.total-row td {
    background: #f8fafc; font-weight: 800;
    border-top: 1.5px solid var(--border); border-bottom: none;
  }
  .ps-table td.amount     { text-align: right; font-family: 'Nunito', sans-serif; }
  .ps-table td.earn       { color: #16a34a; }
  .ps-table td.ded        { color: var(--danger); }
  .ps-table td.earn-total { color: var(--gold); }

  .net-pay-box {
    background: linear-gradient(135deg, #eff6ff, #ecfdf5);
    border: 1.5px solid #bfdbfe;
    border-radius: 14px;
    padding: 22px 26px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 24px;
  }
  .net-pay-label  { font-size: 0.75rem; font-weight: 800; letter-spacing: 1.5px; text-transform: uppercase; color: var(--muted); margin-bottom: 4px; }
  .net-pay-words  { font-size: 0.78rem; color: var(--muted); margin-top: 4px; font-style: italic; font-weight: 600; }
  .net-pay-amount { font-family: 'Nunito', sans-serif; font-size: 2rem; font-weight: 900; color: #16a34a; letter-spacing: -1px; }

  .payslip-footer {
    text-align: center; font-size: 0.72rem; color: var(--muted);
    padding-top: 20px; border-top: 1px solid var(--border); line-height: 1.8; font-weight: 600;
  }
  .payslip-footer .star { color: var(--accent); }

  @media print {
    body { background: #fff !important; }
    header, .panel, .preview-label { display: none !important; }
    .layout { display: block; padding: 0; }
    .payslip { box-shadow: none !important; border-radius: 0; padding: 30px; }
    .btn { display: none !important; }
    @page { margin: 15mm; }
  }

  ::-webkit-scrollbar { width: 5px; }
  ::-webkit-scrollbar-track { background: var(--bg); }
  ::-webkit-scrollbar-thumb { background: var(--border); border-radius: 3px; }

  @media (max-width: 960px) {
    .layout { grid-template-columns: 1fr; padding: 20px; }
    .panel  { position: static; max-height: none; }
    header  { padding: 14px 20px; }
  }
  @media (max-width: 640px) {
    .payslip { padding: 22px; }
    .emp-grid { grid-template-columns: 1fr 1fr; }
    .attend-strip { grid-template-columns: 1fr 1fr; }
    .summary-strip { grid-template-columns: 1fr; }
    .net-pay-box { flex-direction: column; gap: 8px; text-align: center; }
    .form-row, .form-row-3 { grid-template-columns: 1fr; }
  }
</style>
</head>
<body>

<header>
  <div class="logo">Pay<span>Roll</span> Pro</div>
  <div class="header-sub">Payslip Generator</div>
</header>

<div class="layout">

  <!-- CONTROL PANEL -->
  <div class="panel">
    <div class="panel-title">Generate Payslip</div>

    <div class="section-label">Company</div>
    <div class="form-group">
      <label>Company Name</label>
      <input type="text" id="cfg-company" value="Acme Technologies Pvt. Ltd." oninput="generate()">
    </div>
    <div class="form-group">
      <label>Company Address</label>
      <input type="text" id="cfg-addr" value="123 Anna Salai, Chennai, TN 600002" oninput="generate()">
    </div>

    <div class="section-label">Pay Period</div>
    <div class="form-row">
      <div class="form-group">
        <label>Month</label>
        <select id="slip-month" onchange="generate()">
          <option>January</option><option>February</option>
          <option selected>March</option><option>April</option>
          <option>May</option><option>June</option><option>July</option>
          <option>August</option><option>September</option>
          <option>October</option><option>November</option><option>December</option>
        </select>
      </div>
      <div class="form-group">
        <label>Year</label>
        <input type="number" id="slip-year" value="2026" min="2000" max="2100" oninput="generate()">
      </div>
    </div>

    <div class="section-label">Employee</div>
    <div class="form-group">
      <label>Select Employee</label>
      <select id="slip-emp" onchange="onEmpChange()"></select>
    </div>
    <div class="form-row">
      <div class="form-group">
        <label>Employee ID</label>
        <input type="text" id="cfg-empid" readonly>
      </div>
      <div class="form-group">
        <label>UAN No.</label>
        <input type="text" id="cfg-uan" placeholder="e.g. 100XXXXXXXXX" oninput="generate()">
      </div>
    </div>
    <div class="form-row">
      <div class="form-group">
        <label>Designation</label>
        <input type="text" id="cfg-desig" readonly>
      </div>
      <div class="form-group">
        <label>Department</label>
        <input type="text" id="cfg-dept" readonly>
      </div>
    </div>

    <!-- ── ATTENDANCE (5 fields) ── -->
    <div class="section-label">Attendance</div>

    <div class="attend-hint">
      <strong>Auto formula:</strong><br>
      Absent = Working Days − Present Days − Casual Leave − Govt. Holidays
    </div>

    <div class="form-row">
      <div class="form-group">
        <label>Working Days</label>
        <input type="number" id="cfg-working" value="26" min="1" max="31"
               oninput="syncAttendance(); generate()">
      </div>
      <div class="form-group">
        <label>Present Days</label>
        <input type="number" id="cfg-present" value="26" min="0" max="31"
               oninput="syncAttendance(); generate()">
      </div>
    </div>

    <div class="form-row">
      <div class="form-group">
        <label>Casual Leave</label>
        <input type="number" id="cfg-leave" value="0" min="0" max="31"
               class="input-leave" oninput="syncAttendance(); generate()">
      </div>
      <div class="form-group">
        <label>Govt. Holidays</label>
        <input type="number" id="cfg-holidays" value="0" min="0" max="15"
               class="input-holiday" oninput="syncAttendance(); generate()">
      </div>
    </div>

    <div class="form-group">
      <label>
        Absent Days
        <span style="font-size:0.58rem; background:#fee2e2; color:#dc2626; border-radius:4px; padding:1px 5px; font-weight:800; margin-left:4px; letter-spacing:0.5px;">AUTO</span>
      </label>
      <input type="number" id="cfg-absent" value="0" readonly class="input-absent">
    </div>

    <!-- Earnings -->
    <div class="section-label">Earnings (₹)</div>
    <div class="form-row">
      <div class="form-group"><label>Basic</label><input type="number" id="e-basic" oninput="generate()"></div>
      <div class="form-group"><label>HRA</label><input type="number" id="e-hra" oninput="generate()"></div>
    </div>
    <div class="form-row">
      <div class="form-group"><label>Dearness Allow.</label><input type="number" id="e-da" oninput="generate()"></div>
      <div class="form-group"><label>LTA</label><input type="number" id="e-lta" oninput="generate()"></div>
    </div>
    <div class="form-row">
      <div class="form-group"><label>Conveyance</label><input type="number" id="e-convey" oninput="generate()"></div>
      <div class="form-group"><label>Special Allow.</label><input type="number" id="e-special" oninput="generate()"></div>
    </div>
    <div class="form-row">
      <div class="form-group"><label>Medical Allow.</label><input type="number" id="e-medical" oninput="generate()"></div>
      <div class="form-group"><label>Overtime</label><input type="number" id="e-overtime" oninput="generate()"></div>
    </div>

    <!-- Deductions -->
    <div class="section-label">Deductions (₹)</div>
    <div class="form-row">
      <div class="form-group"><label>PF %</label><input type="number" id="d-pf" oninput="generate()"></div>
      <div class="form-group"><label>TDS / Tax</label><input type="number" id="d-tax" oninput="generate()"></div>
    </div>
    <div class="form-group">
      <label>Other Deductions</label>
      <input type="number" id="d-other" oninput="generate()">
    </div>

    <button class="btn btn-primary" onclick="generate()">⟳ Refresh Payslip</button>
    <button class="btn btn-secondary" onclick="window.print()">🖨 Print / Save as PDF</button>
  </div>

  <!-- PAYSLIP PREVIEW -->
  <div class="preview-area">
    <div class="preview-label">Live Preview</div>
    <div id="payslip-preview"></div>
  </div>

</div>

<script>
const employees = [
  { id:'EMP-001', name:'Priya Sharma',  dept:'Engineering', desig:'Senior Developer',  uan:'100567891234', basic:80000, hra:32000, da:8000,  lta:4000, convey:2400, special:8000, medical:1250, overtime:0,    pf:12, tax:5000, other:500  },
  { id:'EMP-002', name:'Arjun Mehta',   dept:'Engineering', desig:'Junior Developer',  uan:'100234567891', basic:45000, hra:18000, da:4500,  lta:2000, convey:1600, special:4500, medical:1250, overtime:1000, pf:12, tax:2000, other:300  },
  { id:'EMP-003', name:'Kavitha Nair',  dept:'HR',          desig:'HR Manager',        uan:'100345678912', basic:60000, hra:24000, da:6000,  lta:3000, convey:1600, special:6000, medical:1250, overtime:0,    pf:12, tax:3500, other:400  },
  { id:'EMP-004', name:'Rohit Gupta',   dept:'Sales',       desig:'Sales Executive',   uan:'100456789123', basic:35000, hra:14000, da:3500,  lta:1500, convey:1600, special:3500, medical:1250, overtime:2000, pf:12, tax:1000, other:200  },
  { id:'EMP-005', name:'Divya Pillai',  dept:'Finance',     desig:'Finance Analyst',   uan:'100678912345', basic:70000, hra:28000, da:7000,  lta:3500, convey:2400, special:7000, medical:1250, overtime:0,    pf:12, tax:4500, other:600  },
  { id:'EMP-006', name:'Suresh Iyer',   dept:'Marketing',   desig:'Marketing Manager', uan:'100789123456', basic:65000, hra:26000, da:6500,  lta:3000, convey:2400, special:6500, medical:1250, overtime:500,  pf:12, tax:4000, other:500  },
];

const fmt = n => '₹' + Number(Math.round(n)).toLocaleString('en-IN');

function toWords(n) {
  const a = ['','One','Two','Three','Four','Five','Six','Seven','Eight','Nine',
    'Ten','Eleven','Twelve','Thirteen','Fourteen','Fifteen','Sixteen','Seventeen','Eighteen','Nineteen'];
  const b = ['','','Twenty','Thirty','Forty','Fifty','Sixty','Seventy','Eighty','Ninety'];
  if (n === 0) return 'Zero';
  function parse(num) {
    if (num < 20) return a[num];
    if (num < 100) return b[Math.floor(num/10)] + (num%10 ? ' '+a[num%10] : '');
    if (num < 1000) return a[Math.floor(num/100)] + ' Hundred' + (num%100 ? ' '+parse(num%100) : '');
    if (num < 100000) return parse(Math.floor(num/1000)) + ' Thousand' + (num%1000 ? ' '+parse(num%1000) : '');
    if (num < 10000000) return parse(Math.floor(num/100000)) + ' Lakh' + (num%100000 ? ' '+parse(num%100000) : '');
    return parse(Math.floor(num/10000000)) + ' Crore' + (num%10000000 ? ' '+parse(num%10000000) : '');
  }
  return parse(n) + ' Only';
}

function daysInMonth(month, year) {
  const m = ['January','February','March','April','May','June','July','August','September','October','November','December'];
  return new Date(year, m.indexOf(month)+1, 0).getDate();
}

// ── AUTO-CALC: Absent = Working − Present − Casual Leave − Govt. Holidays ──────
function syncAttendance() {
  const working  = parseInt(document.getElementById('cfg-working').value)  || 0;
  const present  = parseInt(document.getElementById('cfg-present').value)  || 0;
  const leave    = parseInt(document.getElementById('cfg-leave').value)    || 0;
  const holidays = parseInt(document.getElementById('cfg-holidays').value) || 0;
  document.getElementById('cfg-absent').value = Math.max(0, working - present - leave - holidays);
}

function initDropdown() {
  document.getElementById('slip-emp').innerHTML =
    employees.map(e => `<option value="${e.id}">${e.name} (${e.id})</option>`).join('');
}

function loadEmployee() {
  const e = employees.find(x => x.id === document.getElementById('slip-emp').value);
  if (!e) return;
  document.getElementById('cfg-empid').value   = e.id;
  document.getElementById('cfg-uan').value     = e.uan     || '';
  document.getElementById('cfg-desig').value   = e.desig;
  document.getElementById('cfg-dept').value    = e.dept;
  document.getElementById('e-basic').value     = e.basic;
  document.getElementById('e-hra').value       = e.hra;
  document.getElementById('e-da').value        = e.da      || 0;
  document.getElementById('e-lta').value       = e.lta     || 0;
  document.getElementById('e-convey').value    = e.convey  || 0;
  document.getElementById('e-special').value   = e.special || 0;
  document.getElementById('e-medical').value   = e.medical || 0;
  document.getElementById('e-overtime').value  = e.overtime|| 0;
  document.getElementById('d-pf').value        = e.pf      || 12;
  document.getElementById('d-tax').value       = e.tax     || 0;
  document.getElementById('d-other').value     = e.other   || 0;
  syncAttendance();
}

function onEmpChange() { loadEmployee(); generate(); }

function generate() {
  const empSel  = document.getElementById('slip-emp');
  const e       = employees.find(x => x.id === empSel.value);
  if (e) {
    document.getElementById('cfg-empid').value = e.id;
    document.getElementById('cfg-desig').value = e.desig;
    document.getElementById('cfg-dept').value  = e.dept;
  }

  const month   = document.getElementById('slip-month').value;
  const year    = parseInt(document.getElementById('slip-year').value) || 2026;
  const company = document.getElementById('cfg-company').value || 'Acme Technologies Pvt. Ltd.';
  const address = document.getElementById('cfg-addr').value;
  const empId   = document.getElementById('cfg-empid').value;
  const uan     = document.getElementById('cfg-uan').value   || '—';
  const desig   = document.getElementById('cfg-desig').value;
  const dept    = document.getElementById('cfg-dept').value;
  const empName = e ? e.name : (empSel.options[empSel.selectedIndex]?.text || '—');

  const working  = parseInt(document.getElementById('cfg-working').value)  || 0;
  const present  = parseInt(document.getElementById('cfg-present').value)  || 0;
  const leave    = parseInt(document.getElementById('cfg-leave').value)    || 0;
  const holidays = parseInt(document.getElementById('cfg-holidays').value) || 0;
  const absent   = Math.max(0, working - present - leave - holidays);
  document.getElementById('cfg-absent').value = absent;

  const basic    = parseFloat(document.getElementById('e-basic').value)    || 0;
  const hra      = parseFloat(document.getElementById('e-hra').value)      || 0;
  const da       = parseFloat(document.getElementById('e-da').value)       || 0;
  const lta      = parseFloat(document.getElementById('e-lta').value)      || 0;
  const convey   = parseFloat(document.getElementById('e-convey').value)   || 0;
  const special  = parseFloat(document.getElementById('e-special').value)  || 0;
  const medical  = parseFloat(document.getElementById('e-medical').value)  || 0;
  const overtime = parseFloat(document.getElementById('e-overtime').value) || 0;
  const pfPct    = parseFloat(document.getElementById('d-pf').value)       || 12;
  const tax      = parseFloat(document.getElementById('d-tax').value)      || 0;
  const other    = parseFloat(document.getElementById('d-other').value)    || 0;

  const gross    = basic + hra + da + lta + convey + special + medical + overtime;
  const pfAmt    = Math.round(basic * pfPct / 100);
  const esiAmt   = Math.round(basic * 0.0075);
  const totalDed = pfAmt + esiAmt + tax + other;
  const netPay   = gross - totalDed;

  const lastDay  = daysInMonth(month, year);
  const today    = new Date().toLocaleDateString('en-IN', {day:'2-digit', month:'long', year:'numeric'});

  const earnings = [
    { label:'Basic Salary',           val:basic    },
    { label:'House Rent Allowance',   val:hra      },
    { label:'Dearness Allowance',     val:da       },
    { label:'Leave Travel Allowance', val:lta      },
    { label:'Conveyance Allowance',   val:convey   },
    { label:'Special Allowance',      val:special  },
    { label:'Medical Allowance',      val:medical  },
    { label:'Overtime Allowance',     val:overtime },
  ].filter(x => x.val > 0);

  const deductions = [
    { label:`Provident Fund (${pfPct}%)`, val:pfAmt  },
    { label:'ESI (0.75%)',               val:esiAmt },
    { label:'Income Tax (TDS)',          val:tax    },
    { label:'Other Deductions',         val:other  },
  ].filter(x => x.val > 0);

  const maxRows = Math.max(earnings.length, deductions.length);
  const rows = Array.from({length:maxRows}, (_,i) => ({
    eLabel: earnings[i]?.label   || '',  eVal: earnings[i]?.val,
    dLabel: deductions[i]?.label || '',  dVal: deductions[i]?.val,
  }));

  const empFields = [
    { label:'Employee ID',   val: empId || '—',   cls:'' },
    { label:'Employee Name', val: empName,          cls:'' },
    { label:'Designation',   val: desig  || '—',  cls:'' },
    { label:'Department',    val: dept   || '—',  cls:'' },
    { label:'UAN No.',       val: uan,              cls:'val-cyan' },
    { label:'Bank Account',  val: 'XXXX XXXX XXXX',cls:'' },
    { label:'Pay Period',    val: `01 ${month} – ${lastDay} ${month} ${year}`, cls:'' },
    { label:'Pay Date',      val: today,            cls:'' },
    { label:'PF Reg. No.',   val: empId ? `PF/TN/${empId.replace('EMP-','')}` : '—', cls:'' },
  ];

  const empGridHTML = empFields.map((f, i) =>
    `<div class="emp-field${i >= 6 ? ' last-row' : ''}">
      <div class="emp-field-label">${f.label}</div>
      <div class="emp-field-val ${f.cls}">${f.val}</div>
    </div>`
  ).join('');

  document.getElementById('payslip-preview').innerHTML = `
  <div class="payslip">

    <div class="payslip-header">
      <div>
        <div class="payslip-company">Pay<span>Roll</span> Pro</div>
        <div class="payslip-company-sub">${company}</div>
        ${address ? `<div class="payslip-company-sub" style="margin-top:2px;">${address}</div>` : ''}
      </div>
      <div class="payslip-meta">
        <span class="ps-title">Payslip</span>
        <span class="ps-period">${month} ${year}</span>
        <span>Pay Period: 01 ${month} – ${lastDay} ${month} ${year}</span>
      </div>
    </div>

    <div class="emp-grid">${empGridHTML}</div>

    <!-- 5-cell attendance -->
    <div class="attend-strip">
      <div class="attend-item">
        <div class="attend-label">Working Days</div>
        <div class="attend-val w">${working}</div>
      </div>
      <div class="attend-item">
        <div class="attend-label">Present Days</div>
        <div class="attend-val p">${present}</div>
      </div>
      <div class="attend-item">
        <div class="attend-label">Casual Leave</div>
        <div class="attend-val l">${leave}</div>
      </div>
      <div class="attend-item">
        <div class="attend-label">Govt. Holidays</div>
        <div class="attend-val h">${holidays}</div>
      </div>
      <div class="attend-item is-auto">
        <span class="auto-badge">AUTO</span>
        <div class="attend-label">Absent Days</div>
        <div class="attend-val a">${absent}</div>
      </div>
    </div>

    <div class="summary-strip">
      <div class="sum-item"><div class="sum-label">Gross Earnings</div><div class="sum-val g">${fmt(gross)}</div></div>
      <div class="sum-item"><div class="sum-label">Total Deductions</div><div class="sum-val d">${fmt(totalDed)}</div></div>
      <div class="sum-item"><div class="sum-label">Net Pay</div><div class="sum-val n">${fmt(netPay)}</div></div>
    </div>

    <table class="ps-table">
      <thead>
        <tr>
          <th style="width:35%">Earnings</th>
          <th style="width:15%;text-align:right">Amount</th>
          <th style="width:35%">Deductions</th>
          <th style="width:15%;text-align:right">Amount</th>
        </tr>
      </thead>
      <tbody>
        ${rows.map(r => `
        <tr>
          <td>${r.eLabel}</td>
          <td class="amount earn">${r.eVal != null ? fmt(r.eVal) : ''}</td>
          <td>${r.dLabel}</td>
          <td class="amount ded">${r.dVal != null ? fmt(r.dVal) : ''}</td>
        </tr>`).join('')}
        <tr class="total-row">
          <td><strong>Gross Earnings</strong></td>
          <td class="amount earn-total"><strong>${fmt(gross)}</strong></td>
          <td><strong>Total Deductions</strong></td>
          <td class="amount ded"><strong>${fmt(totalDed)}</strong></td>
        </tr>
      </tbody>
    </table>

    <div class="net-pay-box">
      <div>
        <div class="net-pay-label">Net Pay (Take Home)</div>
        <div class="net-pay-words">Rupees ${toWords(Math.round(netPay))}</div>
      </div>
      <div class="net-pay-amount">${fmt(netPay)}</div>
    </div>

    <div class="payslip-footer">
      <span class="star">★</span> This is a computer-generated payslip and does not require a signature.<br>
      Generated by PayRoll Pro &nbsp;·&nbsp; ${today}
    </div>

  </div>`;
}

initDropdown();
loadEmployee();
generate();
</script>
</body>
</html>
