<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Eksperimen</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .field { margin-bottom: 12px; }
        label { display: inline-block; width: 130px; }
        .error { color: #b00020; margin-bottom: 12px; }
    </style>
</head>
<body>
    <h2>Edit Eksperimen</h2>

    <%
        String idParam = request.getParameter("id");
        String namaModel = "";
        String algoritma = "";
        String akurasiStr = "";

        if (idParam != null && !idParam.trim().isEmpty()) {
            JDBC db = new JDBC();
            if (db.isConnected) {
                try {
                    int idVal = Integer.parseInt(idParam.trim());
                    ResultSet rs = db.getData("SELECT nama_model, algoritma, akurasi FROM eksperimen WHERE id = " + idVal);
                    if (rs != null && rs.next()) {
                        namaModel = rs.getString("nama_model");
                        algoritma = rs.getString("algoritma");
                        akurasiStr = String.valueOf(rs.getDouble("akurasi"));
                    }
                    if (rs != null) {
                        rs.close();
                    }
                } catch (NumberFormatException e) {
                    // biarkan kosong jika id tidak valid
                }
                db.disconnect();
            }
        }
    %>

    <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="error">Input tidak valid! Pastikan semua kolom terisi dan nilai akurasi berupa angka antara 0 sampai 100.</div>
    <% } %>

    <form method="post" action="EksperimenServlet?m=upd&id=<%= idParam %>">
        <div class="field">
            <label for="nama_model">Nama Model:</label>
            <input type="text" id="nama_model" name="nama_model" value="<%= namaModel %>" required />
        </div>
        <div class="field">
            <label for="algoritma">Algoritma:</label>
            <input type="text" id="algoritma" name="algoritma" value="<%= algoritma %>" required />
        </div>
        <div class="field">
            <label for="akurasi">Akurasi (%):</label>
            <input type="number" step="any" min="0" max="100" id="akurasi" name="akurasi" value="<%= akurasiStr %>" required />
        </div>
        <button type="submit">Simpan Perubahan</button>
        <a href="daftareksperimen.jsp">Batal</a>
    </form>
</body>
</html>