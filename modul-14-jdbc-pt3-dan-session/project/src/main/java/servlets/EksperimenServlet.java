package servlets;

import classes.JDBC;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EksperimenServlet")
public class EksperimenServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String idParam = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiParam = request.getParameter("akurasi");

        boolean isUpdate = "upd".equals(menu);
        String formPage = isUpdate
                ? "editeksperimen.jsp?id=" + (idParam != null ? idParam : "") + "&error=1"
                : "tambaheksperimen.jsp?error=1";

        if (namaModel == null || namaModel.trim().isEmpty()
                || algoritma == null || algoritma.trim().isEmpty()
                || akurasiParam == null || akurasiParam.trim().isEmpty()) {
            response.sendRedirect(formPage);
            return;
        }

        double akurasi;
        try {
            akurasi = Double.parseDouble(akurasiParam.trim().replace(",", "."));
        } catch (NumberFormatException e) {
            response.sendRedirect(formPage);
            return;
        }

        if (Double.isNaN(akurasi) || Double.isInfinite(akurasi) || akurasi < 0.0 || akurasi > 100.0) {
            response.sendRedirect(formPage);
            return;
        }

        JDBC db = new JDBC();
        if (db.isConnected) {
            Connection conn = db.getConnection();
            try {
                if (isUpdate) {
                    int id = Integer.parseInt(idParam.trim());
                    String sql = "UPDATE eksperimen SET nama_model = ?, algoritma = ?, akurasi = ? WHERE id = ?";
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setString(1, namaModel.trim());
                        ps.setString(2, algoritma.trim());
                        ps.setDouble(3, akurasi);
                        ps.setInt(4, id);
                        ps.executeUpdate();
                    }
                } else {
                    String sql = "INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES (?, ?, ?)";
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setString(1, namaModel.trim());
                        ps.setString(2, algoritma.trim());
                        ps.setDouble(3, akurasi);
                        ps.executeUpdate();
                    }
                }
            } catch (Exception e) {
                db.disconnect();
                response.sendRedirect(formPage);
                return;
            }
            db.disconnect();
        }

        response.sendRedirect("daftareksperimen.jsp");
    }
}