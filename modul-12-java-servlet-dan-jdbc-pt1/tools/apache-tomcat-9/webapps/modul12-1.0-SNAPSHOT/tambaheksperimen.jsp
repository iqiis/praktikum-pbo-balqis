<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tambah Eksperimen</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .field { margin-bottom: 12px; }
        label { display: inline-block; width: 130px; }
        .error { color: #b00020; margin-bottom: 12px; }
    </style>
</head>
<body>
    <h2>Tambah Eksperimen</h2>

    <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="error">Input tidak valid! Pastikan semua kolom terisi dan nilai akurasi berupa angka antara 0 sampai 100.</div>
    <% } %>

    <form method="post" action="EksperimenServlet">
        <div class="field">
            <label for="nama_model">Nama Model:</label>
            <input type="text" id="nama_model" name="nama_model" required />
        </div>
        <div class="field">
            <label for="algoritma">Algoritma:</label>
            <input type="text" id="algoritma" name="algoritma" required />
        </div>
        <div class="field">
            <label for="akurasi">Akurasi (%):</label>
            <input type="number" step="any" min="0" max="100" id="akurasi" name="akurasi" required />
        </div>
        <button type="submit">Simpan</button>
        <a href="daftareksperimen.jsp">Kembali</a>
    </form>
</body>
</html>