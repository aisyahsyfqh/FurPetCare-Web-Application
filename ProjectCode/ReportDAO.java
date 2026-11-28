package com.lab.dao;

import com.lab.model.Report;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

    /* ================= DATABASE ================= */

    private String jdbcURL =
            "jdbc:mysql://localhost:3306/furpetcare";

    private String jdbcUsername =
            "root";

    private String jdbcPassword =
            "";

    /* ================= SQL ================= */

    private static final String INSERT_REPORT_SQL =
            "INSERT INTO lost_found_report "
            + "(full_name, email, status, area, description, pet_image) "
            + "VALUES (?, ?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_REPORTS =
            "SELECT * FROM lost_found_report "
            + "ORDER BY report_id DESC";

    private static final String SELECT_REPORT_BY_ID =
            "SELECT * FROM lost_found_report "
            + "WHERE report_id = ?";

    private static final String UPDATE_REPORT_SQL =
            "UPDATE lost_found_report "
            + "SET full_name=?, "
            + "email=?, "
            + "status=?, "
            + "area=?, "
            + "description=?, "
            + "pet_image=? "
            + "WHERE report_id=?";

    private static final String DELETE_REPORT_SQL =
            "DELETE FROM lost_found_report "
            + "WHERE report_id=?";

    /* ================= CONNECTION ================= */

    protected Connection getConnection() {

        Connection connection = null;

        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );

            connection =
                    DriverManager.getConnection(
                            jdbcURL,
                            jdbcUsername,
                            jdbcPassword
                    );

        } catch (Exception e) {

            e.printStackTrace();

        }

        return connection;
    }

    /* ================= INSERT REPORT ================= */

    public boolean insertReport(Report report) {

        boolean rowInserted = false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                INSERT_REPORT_SQL
                        )

        ) {

            ps.setString(
                    1,
                    report.getFullName()
            );

            ps.setString(
                    2,
                    report.getEmail()
            );

            ps.setString(
                    3,
                    report.getStatus()
            );

            ps.setString(
                    4,
                    report.getArea()
            );

            ps.setString(
                    5,
                    report.getDescription()
            );

            ps.setString(
                    6,
                    report.getPetImage()
            );

            rowInserted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowInserted;
    }

    /* ================= SELECT ALL REPORT ================= */

    public List<Report> selectAllReports() {

        List<Report> reports =
                new ArrayList<>();

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_ALL_REPORTS
                        );

                ResultSet rs =
                        ps.executeQuery()

        ) {

            while (rs.next()) {

                Report report =
                        new Report();

                report.setReportId(
                        rs.getInt("report_id")
                );

                report.setFullName(
                        rs.getString("full_name")
                );

                report.setEmail(
                        rs.getString("email")
                );

                report.setStatus(
                        rs.getString("status")
                );

                report.setArea(
                        rs.getString("area")
                );

                report.setDescription(
                        rs.getString("description")
                );

                report.setPetImage(
                        rs.getString("pet_image")
                );

                reports.add(report);
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return reports;
    }

    /* ================= SELECT REPORT BY ID ================= */

    public Report selectReportById(int reportId) {

        Report report = null;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_REPORT_BY_ID
                        )

        ) {

            ps.setInt(1, reportId);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                report = new Report();

                report.setReportId(
                        rs.getInt("report_id")
                );

                report.setFullName(
                        rs.getString("full_name")
                );

                report.setEmail(
                        rs.getString("email")
                );

                report.setStatus(
                        rs.getString("status")
                );

                report.setArea(
                        rs.getString("area")
                );

                report.setDescription(
                        rs.getString("description")
                );

                report.setPetImage(
                        rs.getString("pet_image")
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return report;
    }

    /* ================= UPDATE REPORT ================= */

    public boolean updateReport(Report report) {

        boolean rowUpdated = false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                UPDATE_REPORT_SQL
                        )

        ) {

            ps.setString(
                    1,
                    report.getFullName()
            );

            ps.setString(
                    2,
                    report.getEmail()
            );

            ps.setString(
                    3,
                    report.getStatus()
            );

            ps.setString(
                    4,
                    report.getArea()
            );

            ps.setString(
                    5,
                    report.getDescription()
            );

            ps.setString(
                    6,
                    report.getPetImage()
            );

            ps.setInt(
                    7,
                    report.getReportId()
            );

            rowUpdated =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowUpdated;
    }

    /* ================= DELETE REPORT ================= */

    public boolean deleteReport(int reportId) {

        boolean rowDeleted = false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                DELETE_REPORT_SQL
                        )

        ) {

            ps.setInt(1, reportId);

            rowDeleted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowDeleted;
    }
}