<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Barang</title>
</head>
<body>
    <h2>Daftar Barang</h2>
    <a href="tambahbarang.jsp">Tambah Barang</a><br /><br />
    <table border="1" cellpadding="6" cellspacing="0">
        <tr>
            <th>ID</th>
            <th>Nama Barang</th>
            <th>Aksi</th>
        </tr>
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                ResultSet rs = db.getData("select * from barang");
                while (rs != null && rs.next()) {
                    int id = rs.getInt("id_barang");
                    out.print("<tr>");
                    out.print("<td>" + id + "</td>");
                    out.print("<td>" + rs.getString("nama") + "</td>");
                    out.print("<td>");
                    out.print("<a href='editbarang.jsp?id=" + id + "'>Update</a> | ");
                    out.print("<a href='BarangServlet?m=del&id=" + id + "' onclick="return confirm('Hapus barang ini?');">Delete</a>");
                    out.print("</td>");
                    out.print("</tr>");
                }
                if (rs != null) {
                    rs.close();
                }
                db.disconnect();
            } else {
                out.print("<tr><td colspan='3'>" + db.message + "</td></tr>");
            }
        %>
    </table>
</body>
</html>