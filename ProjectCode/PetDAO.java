package com.lab.dao;

import com.lab.model.Pet;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

public class PetDAO {

    /* ==================================================
    DATABASE
    ================================================== */

    private String jdbcURL =
            "jdbc:mysql://localhost:3306/furpetcare";

    private String jdbcUsername =
            "root";

    private String jdbcPassword =
            "";

    /* ==================================================
    SQL
    ================================================== */

    private static final String INSERT_PET_SQL =
            "INSERT INTO pet "
            + "(pet_id, pet_name, breed, age, gender, description, image) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_PETS =
            "SELECT * FROM pet "
            + "ORDER BY pet_id DESC";

    private static final String SELECT_PET_BY_ID =
            "SELECT * FROM pet "
            + "WHERE pet_id=?";

    private static final String UPDATE_PET_SQL =
            "UPDATE pet "
            + "SET pet_name=?, "
            + "breed=?, "
            + "age=?, "
            + "gender=?, "
            + "description=?, "
            + "image=? "
            + "WHERE pet_id=?";

    private static final String DELETE_PET_SQL =
            "DELETE FROM pet "
            + "WHERE pet_id=?";

    /* ==================================================
    CONNECTION
    ================================================== */

    protected Connection getConnection() {

        Connection connection =
                null;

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

    /* ==================================================
    INSERT PET
    ================================================== */

    public boolean insertPet(
            Pet pet) {

        boolean rowInserted =
                false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                INSERT_PET_SQL
                        )

        ) {

            ps.setString(
                    1,
                    pet.getPetId()
            );

            ps.setString(
                    2,
                    pet.getPetName()
            );

            ps.setString(
                    3,
                    pet.getBreed()
            );

            ps.setString(
                    4,
                    pet.getAge()
            );

            ps.setString(
                    5,
                    pet.getGender()
            );

            ps.setString(
                    6,
                    pet.getDescription()
            );

            ps.setString(
                    7,
                    pet.getImage()
            );

            rowInserted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowInserted;

    }

    /* ==================================================
    SELECT ALL PETS
    ================================================== */

    public List<Pet> selectAllPets() {

        List<Pet> pets =
                new ArrayList<>();

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_ALL_PETS
                        );

                ResultSet rs =
                        ps.executeQuery()

        ) {

            while (rs.next()) {

                Pet pet =
                        new Pet();

                pet.setPetId(
                        rs.getString("pet_id")
                );

                pet.setPetName(
                        rs.getString("pet_name")
                );

                pet.setBreed(
                        rs.getString("breed")
                );

                pet.setAge(
                        rs.getString("age")
                );

                pet.setGender(
                        rs.getString("gender")
                );

                pet.setDescription(
                        rs.getString("description")
                );

                pet.setImage(
                        rs.getString("image")
                );

                pets.add(
                        pet
                );

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return pets;

    }

    /* ==================================================
    SELECT PET BY ID
    ================================================== */

    public Pet selectPetById(
            String petId) {

        Pet pet =
                null;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                SELECT_PET_BY_ID
                        )

        ) {

            ps.setString(
                    1,
                    petId
            );

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                pet =
                        new Pet();

                pet.setPetId(
                        rs.getString("pet_id")
                );

                pet.setPetName(
                        rs.getString("pet_name")
                );

                pet.setBreed(
                        rs.getString("breed")
                );

                pet.setAge(
                        rs.getString("age")
                );

                pet.setGender(
                        rs.getString("gender")
                );

                pet.setDescription(
                        rs.getString("description")
                );

                pet.setImage(
                        rs.getString("image")
                );

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return pet;

    }

    /* ==================================================
    UPDATE PET
    ================================================== */

    public boolean updatePet(
            Pet pet) {

        boolean rowUpdated =
                false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                UPDATE_PET_SQL
                        )

        ) {

            ps.setString(
                    1,
                    pet.getPetName()
            );

            ps.setString(
                    2,
                    pet.getBreed()
            );

            ps.setString(
                    3,
                    pet.getAge()
            );

            ps.setString(
                    4,
                    pet.getGender()
            );

            ps.setString(
                    5,
                    pet.getDescription()
            );

            ps.setString(
                    6,
                    pet.getImage()
            );

            ps.setString(
                    7,
                    pet.getPetId()
            );

            rowUpdated =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowUpdated;

    }

    /* ==================================================
    DELETE PET
    ================================================== */

    public boolean deletePet(
            String petId) {

        boolean rowDeleted =
                false;

        try (

                Connection connection =
                        getConnection();

                PreparedStatement ps =
                        connection.prepareStatement(
                                DELETE_PET_SQL
                        )

        ) {

            ps.setString(
                    1,
                    petId
            );

            rowDeleted =
                    ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowDeleted;

    }

}