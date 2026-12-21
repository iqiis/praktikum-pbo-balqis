<%@page import="classes.JDBC, java.sql.ResultSet, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Eksperimen Model</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .stats { display: flex; gap: 24px; margin-bottom: 16px; padding: 12px; background: #f5f5f5; border-radius: 6px; }
        .actions { margin-bottom: 16px; }
        table { border-collapse: collapse; width: 100%; max-width: 820px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background-color: #efefef; }
    </style>
</head>
<body>
    <h2>Daftar Eksperimen Model</h2>

    <%
        int totalEksperimen = 0;
        double rataRataAkurasi = 0.0;
        double akurasiTertinggi = 0.0;

        JDBC dbStats = new JDBC();
        if (dbStats.isConnected) {
            ResultSet rsStat = dbStats.getData(
                "SELECT COUNT(*) AS total_data, COALESCE(AVG(akurasi), 0) AS avg_akurasi, COALESCE(MAX(akurasi), 0) AS max_akurasi FROM eksperimen"
            );
            if (rsStat != null && rsStat.next()) {
                totalEksperimen = rsStat.getInt("total_data");
                rataRataAkurasi = rsStat.getDouble("avg_akurasi");
                akurasiTertinggi = rsStat.getDouble("max_akurasi");
            }
            if (rsStat != null) {
                rsStat.close();
            }
            dbStats.disconnect();
        }
    %>

    <div class="stats">
        <div><strong>Jumlah Total Eksperimen:</strong> <%= totalEksperimen %></div>
        <div><strong>Rata-rata Akurasi:</strong> <%= String.format(Locale.US, "%.2f", rataRataAkurasi) %>%</div>
        <div><strong>Akurasi Tertinggi:</strong> <%= String.format(Locale.US, "%.2f", akurasiTertinggi) %>%</div>
    </div>

    <div class="actions">
        <a href="tambaheksperimen.jsp">Tambah Eksperimen</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
        <%
            JDBC dbList = new JDBC();
            if (dbList.isConnected) {
                ResultSet rs = dbList.getData("SELECT id, nama_model, algoritma, akurasi FROM eksperimen ORDER BY id ASC");
                boolean adaData = false;
                while (rs != null && rs.next()) {
                    adaData = true;
                    int id = rs.getInt("id");
                    String namaModel = rs.getString("nama_model");
                    String algoritma = rs.getString("algoritma");
                    double akurasi = rs.getDouble("akurasi");
                    String status = (akurasi >= 80.0) ? "Baik" : "Perlu Ditingkatkan";
        %>
            <tr>
                <td><%= id %></td>
                <td><%= namaModel %></td>
                <td><%= algoritma %></td>
                <td><%= akurasi %></td>
                <td><%= status %></td>
                <td><a href="editeksperimen.jsp?id=<%= id %>">Update</a></td>
            </tr>
        <%
                }
                if (!adaData) {
        %>
            <tr>
                <td colspan="6">Belum ada data eksperimen.</td>
            </tr>
        <%
                }
                if (rs != null) {
                    rs.close();
                }
                dbList.disconnect();
            } else {
        %>
            <tr>
                <td colspan="6"><%= dbList.message %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</body>
</html>