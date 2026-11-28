package com.lab.dao;

import com.lab.model.Appointment;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    /* ================= DATABASE ================= */

    private String jdbcURL =
            "jdbc:mysql://localhost:3306/furpetcare";

    private String jdbcUsername =
            "root";

    private String jdbcPassword =
            "";

    /* ================= SQL ================= */

    private static final String INSERT_APPOINTMENT_SQL =
            "INSERT INTO veterinary_appointment "
            + "(owner_name, phone_number, pet_name, pet_type, "
            + "appointment_date, appointment_time, description, status) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_APPOINTMENTS =
            "SELECT * FROM veterinary_appointment "
            + "ORDER BY appointment_id DESC";

    private static final String SELECT_APPOINTMENT_BY_ID =
            "SELECT * FROM veterinary_appointment "
            + "WHERE appointment_id=?";

    private static final String UPDATE_APPOINTMENT_SQL =
            "UPDATE veterinary_appointment "
            + "SET owner_name=?, "
            + "phone_number=?, "
            + "pet_name=?, "
            + "pet_type=?, "
            + "appointment_date=?, "
            + "appointment_time=?, "
            + "description=?, "
            + "status=? "
            + "WHERE appointment_id=?";

    private static final String DELETE_APPOINTMENT_SQL =
            "DELETE FROM veterinary_appointment "
            + "WHERE appointment_id=?";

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

    /* ================= INSERT ================= */

    public boolean insertAppointment(
            Appointment appointment) {

        boolean rowInserted = false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                INSERT_APPOINTMENT_SQL
                        )

        ) {

            ps.setString(
                    1,
                    appointment.getOwnerName());

            ps.setString(
                    2,
                    appointment.getPhoneNumber());

            ps.setString(
                    3,
                    appointment.getPetName());

            ps.setString(
                    4,
                    appointment.getPetType());

            ps.setString(
                    5,
                    appointment.getAppointmentDate());

            ps.setString(
                    6,
                    appointment.getAppointmentTime());

            ps.setString(
                    7,
                    appointment.getDescription());

            ps.setString(
                    8,
                    appointment.getStatus());

            rowInserted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowInserted;
    }

    /* ================= SELECT ALL ================= */

    public List<Appointment> selectAllAppointments() {

        List<Appointment> appointments =
                new ArrayList<>();

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_ALL_APPOINTMENTS
                        );

                ResultSet rs =
                        ps.executeQuery()

        ) {

            while (rs.next()) {

                Appointment appointment =
                        new Appointment();

                appointment.setAppointmentId(
                        rs.getInt("appointment_id"));

                appointment.setOwnerName(
                        rs.getString("owner_name"));

                appointment.setPhoneNumber(
                        rs.getString("phone_number"));

                appointment.setPetName(
                        rs.getString("pet_name"));

                appointment.setPetType(
                        rs.getString("pet_type"));

                appointment.setAppointmentDate(
                        rs.getString("appointment_date"));

                appointment.setAppointmentTime(
                        rs.getString("appointment_time"));

                appointment.setDescription(
                        rs.getString("description"));

                appointment.setStatus(
                        rs.getString("status"));

                appointments.add(
                        appointment);
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return appointments;
    }

    /* ================= SELECT BY ID ================= */

    public Appointment selectAppointmentById(
            int appointmentId) {

        Appointment appointment =
                null;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_APPOINTMENT_BY_ID
                        )

        ) {

            ps.setInt(
                    1,
                    appointmentId);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                appointment =
                        new Appointment();

                appointment.setAppointmentId(
                        rs.getInt("appointment_id"));

                appointment.setOwnerName(
                        rs.getString("owner_name"));

                appointment.setPhoneNumber(
                        rs.getString("phone_number"));

                appointment.setPetName(
                        rs.getString("pet_name"));

                appointment.setPetType(
                        rs.getString("pet_type"));

                appointment.setAppointmentDate(
                        rs.getString("appointment_date"));

                appointment.setAppointmentTime(
                        rs.getString("appointment_time"));

                appointment.setDescription(
                        rs.getString("description"));

                appointment.setStatus(
                        rs.getString("status"));
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return appointment;
    }

    /* ================= UPDATE ================= */

    public boolean updateAppointment(
            Appointment appointment) {

        boolean rowUpdated =
                false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                UPDATE_APPOINTMENT_SQL
                        )

        ) {

            ps.setString(
                    1,
                    appointment.getOwnerName());

            ps.setString(
                    2,
                    appointment.getPhoneNumber());

            ps.setString(
                    3,
                    appointment.getPetName());

            ps.setString(
                    4,
                    appointment.getPetType());

            ps.setString(
                    5,
                    appointment.getAppointmentDate());

            ps.setString(
                    6,
                    appointment.getAppointmentTime());

            ps.setString(
                    7,
                    appointment.getDescription());

            ps.setString(
                    8,
                    appointment.getStatus());

            ps.setInt(
                    9,
                    appointment.getAppointmentId());

            rowUpdated =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowUpdated;
    }

    /* ================= DELETE ================= */

    public boolean deleteAppointment(
            int appointmentId) {

        boolean rowDeleted =
                false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                DELETE_APPOINTMENT_SQL
                        )

        ) {

            ps.setInt(
                    1,
                    appointmentId);

            rowDeleted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowDeleted;
    }
}