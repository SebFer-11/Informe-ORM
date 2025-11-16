<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="northwind.aspx.cs" Inherits="northwind_1.northwind" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>


    <style>
/* epic.css - estilo moderno y limpio */
:root{
  --bg-1: #0f1724;
  --bg-2: #0b1a2b;
  --accent-1: #7c5cff;
  --accent-2: #00d4ff;
  --glass: rgba(255,255,255,0.06);
  --card: rgba(255,255,255,0.03);
  --muted: rgba(255,255,255,0.7);
  --radius: 14px;
  --shadow: 0 8px 30px rgba(2,6,23,0.6);
  --glass-border: rgba(255,255,255,0.06);
  font-size: 16px;
}

/* Page */
html,body{
  height:100%;
  margin:0;
  font-family: "Inter", "Segoe UI", Roboto, Arial, sans-serif;
  background: linear-gradient(180deg, var(--bg-1) 0%, var(--bg-2) 100%);
  color: white;
  -webkit-font-smoothing:antialiased;
  -moz-osx-font-smoothing:grayscale;
}

/* layout container */
.container{
  max-width:1100px;
  margin:36px auto;
  padding:28px;
  background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
  border-radius: calc(var(--radius) + 6px);
  box-shadow: var(--shadow);
  border: 1px solid var(--glass-border);
}

/* Header */
.page-title{
  display:flex;
  align-items:center;
  gap:14px;
  margin:0 0 18px 0;
}
.page-title h1{
  font-size:28px;
  margin:0;
  letter-spacing: -0.4px;
}
.subtitle{
  color: var(--muted);
  font-size:14px;
}

/* action buttons */
.actions{
  display:flex;
  flex-wrap:wrap;
  gap:10px;
  margin:12px 0 18px 0;
}
.btn{
  appearance:none;
  border: none;
  padding:10px 14px;
  border-radius:10px;
  cursor:pointer;
  font-weight:600;
  background: linear-gradient(135deg, var(--accent-1), var(--accent-2));
  color: #021024;
  box-shadow: 0 6px 18px rgba(124,92,255,0.18), inset 0 -2px 6px rgba(255,255,255,0.06);
  transition: transform .12s ease, filter .12s ease;
  min-width:160px;
}
.btn:hover{ transform: translateY(-4px) scale(1.01); filter:brightness(1.02); }
.btn.secondary{
  background: transparent;
  color: var(--muted);
  border: 1px solid rgba(255,255,255,0.06);
  box-shadow: none;
}

/* small helper */
.sep { height:12px; }

/* grid / tables */
.grid{
  width:100%;
  border-collapse:collapse;
  margin-top:14px;
  background: var(--card);
  border-radius:10px;
  overflow:hidden;
  box-shadow: 0 10px 30px rgba(2,6,23,0.45);
}
.grid thead{
  background: linear-gradient(90deg, rgba(255,255,255,0.03), rgba(255,255,255,0.01));
  color: var(--muted);
  font-size:13px;
}
.grid th, .grid td{
  padding:12px 14px;
  border-bottom: 1px solid rgba(255,255,255,0.03);
  text-align:left;
}
.grid tr:hover td{
  background: linear-gradient(90deg, rgba(255,255,255,0.01), rgba(255,255,255,0.015));
  transform: translateZ(0);
}
.grid tbody tr:last-child td{ border-bottom: none; }

/* small card for the projection section */
.card{
  margin-top:18px;
  padding:14px;
  border-radius:12px;
  background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
  border: 1px solid rgba(255,255,255,0.02);
}

/* responsive */
@media (max-width:720px){
  .btn{ min-width:120px; padding:10px; font-size:14px; }
  .page-title h1{ font-size:20px; }
}

/* small focus ring for accessibility */
.btn:focus{
  outline: 3px solid rgba(0,212,255,0.18);
  outline-offset:3px;
  border-radius:10px;
}

        

    </style>
</head>
<body>
    <form id="form1" runat="server">
         <div class="container">
      <div class="page-title">
        <h1>Operaciones Unarias</h1>
        <div class="subtitle">Interfaz moderna — prueba los botones</div>
      </div>

      <div class="actions">
        <asp:Button Text="Consulta-1" CssClass="btn" runat="server" ID="btnConsulta1" OnClick="btnConsulta1_Click"/>
        <asp:Button Text="Consulta-2" CssClass="btn" runat="server" ID="btnConsulta2" OnClick="btnConsulta2_Click"/>
        <asp:Button Text="Consulta-3" CssClass="btn" runat="server" ID="btnConsulta3" OnClick="btnConsulta3_Click"/>
        <asp:Button Text="Consulta-4" CssClass="btn" runat="server" ID="btnConsulta4" OnClick="btnConsulta4_Click"/>
        <asp:Button Text="Consulta-5" CssClass="btn" runat="server" ID="btnConsulta5" OnClick="btnConsulta5_Click"/>
      </div>

      <asp:GridView runat="server" ID="gvConsulta" AutoGenerateColumns="true" CssClass="grid"></asp:GridView>

      <div class="card">
        <h2>Consultas de Proyección</h2>

        <div class="actions">
          <asp:Button Text="Consulta Proyección-1" CssClass="btn" runat="server" ID="btnConsultaP1" OnClick="btnConsultaP1_Click"/>
          <asp:Button Text="Consulta Proyección-2" CssClass="btn" runat="server" ID="btnConsultaP2" OnClick="btnConsultaP2_Click"/>
          <asp:Button Text="Consulta Proyección-3" CssClass="btn" runat="server" ID="btnConsultaP3" OnClick="btnConsultaP3_Click"/>
          <asp:Button Text="Consulta Proyección-4" CssClass="btn" runat="server" ID="btnConsultaP4" OnClick="btnConsultaP4_Click"/>
          <asp:Button Text="Consulta Proyección-5" CssClass="btn" runat="server" ID="btnConsultaP5" OnClick="btnConsultaP5_Click"/>
        </div>

        <asp:GridView runat="server" ID="gvConsulta2" AutoGenerateColumns="true" CssClass="grid"></asp:GridView>
      </div>
    </div>
    </form>
</body>
</html>
