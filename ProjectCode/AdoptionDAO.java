package com.lab.dao;

import com.lab.model.Adoption;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AdoptionDAO {

    /* ================= DATABASE ================= */
    private String jdbcURL
            = "jdbc:mysql://localhost:3306/furpetcare";

    private String jdbcUsername = "root";

    private String jdbcPassword = "";

    /* ================= SQL ================= */
    private static final String INSERT_ADOPTION_SQL
            = "INSERT INTO adoption "
            + "(name, pet_id, email, contact_number, adoption_date, status) "
            + "VALUES (?, ?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_ADOPTIONS
            = "SELECT a.*, p.pet_name, p.image "
            + "FROM adoption a "
            + "LEFT JOIN pet p ON a.pet_id = p.pet_id "
            + "ORDER BY a.adoption_id DESC";

    private static final String SELECT_ADOPTION_BY_ID
            = "SELECT a.*, p.pet_name, p.image "
            + "FROM adoption a "
            + "LEFT JOIN pet p ON a.pet_id = p.pet_id "
            + "WHERE a.adoption_id=?";

    private static final String UPDATE_ADOPTION_SQL
            = "UPDATE adoption "
            + "SET name=?, "
            + "pet_id=?, "
            + "email=?, "
            + "contact_number=?, "
            + "adoption_date=?, "
            + "status=? "
            + "WHERE adoption_id=?";

    private static final String DELETE_ADOPTION_SQL
            = "DELETE FROM adoption WHERE adoption_id=?";

    /* ================= CONNECTION ================= */
    protected Connection getConnection() {
        Connection connection = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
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
    public boolean insertAdoption(Adoption adoption) {

        boolean rowInserted = false;

        try (
                Connection connection = getConnection(); PreparedStatement ps = connection.prepareStatement(INSERT_ADOPTION_SQL)) {

            ps.setString(1, adoption.getName());
            ps.setString(2, adoption.getPetId());
            ps.setString(3, adoption.getEmail());
            ps.setString(4, adoption.getContactNumber());
            ps.setString(5, adoption.getAdoptionDate());
            ps.setString(6, adoption.getStatus());

            rowInserted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowInserted;
    }

    /* ================= SELECT ALL ================= */
    public List<Adoption> selectAllAdoptions() {

        List<Adoption> adoptions = new ArrayList<>();

        try (
                Connection connection = getConnection(); PreparedStatement ps = connection.prepareStatement(SELECT_ALL_ADOPTIONS); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Adoption adoption = new Adoption();

                adoption.setAdoptionId(rs.getInt("adoption_id"));
                adoption.setName(rs.getString("name"));
                adoption.setPetId(rs.getString("pet_id"));
                adoption.setEmail(rs.getString("email"));
                adoption.setContactNumber(rs.getString("contact_number"));
                adoption.setAdoptionDate(rs.getString("adoption_date"));
                adoption.setStatus(rs.getString("status"));
                adoption.setPetName(rs.getString("pet_name"));
                adoption.setPetImage(rs.getString("image"));

                adoptions.add(adoption);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return adoptions;
    }

    /* ================= SELECT BY ID ================= */
    public Adoption selectAdoptionById(int adoptionId) {

        Adoption adoption = null;

        try (
                Connection connection = getConnection(); PreparedStatement ps = connection.prepareStatement(SELECT_ADOPTION_BY_ID)) {

            ps.setInt(1, adoptionId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                adoption = new Adoption();

                adoption.setAdoptionId(rs.getInt("adoption_id"));
                adoption.setName(rs.getString("name"));
                adoption.setPetId(rs.getString("pet_id"));
                adoption.setEmail(rs.getString("email"));
                adoption.setContactNumber(rs.getString("contact_number"));
                adoption.setAdoptionDate(rs.getString("adoption_date"));
                adoption.setStatus(rs.getString("status"));
                adoption.setPetName(rs.getString("pet_name"));
                adoption.setPetImage(rs.getString("image"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return adoption;
    }

    /* ================= UPDATE ================= */
    public boolean updateAdoption(Adoption adoption) {

        boolean rowUpdated = false;

        try (
                Connection connection = getConnection(); PreparedStatement ps
                = connection.prepareStatement(UPDATE_ADOPTION_SQL)) {

            ps.setString(1, adoption.getName());

            ps.setString(2, adoption.getPetId());

            ps.setString(3, adoption.getEmail());

            ps.setString(4, adoption.getContactNumber());

            ps.setString(5, adoption.getAdoptionDate());

            ps.setString(6, adoption.getStatus());

            ps.setInt(7, adoption.getAdoptionId());

            rowUpdated = ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowUpdated;
    }

    /* ================= DELETE ================= */
    public boolean deleteAdoption(int adoptionId) {

        boolean rowDeleted = false;

        try (
                Connection connection = getConnection(); PreparedStatement ps = connection.prepareStatement(DELETE_ADOPTION_SQL)) {

            ps.setInt(1, adoptionId);

            rowDeleted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowDeleted;
    }
}
