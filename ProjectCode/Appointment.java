package com.lab.model;

public class Appointment {

    private int appointmentId;
    private String ownerName;
    private String phoneNumber;
    private String petName;
    private String petType;
    private String appointmentDate;
    private String appointmentTime;
    private String description;
    private String status;

    public Appointment() {
    }

    public Appointment(
            int appointmentId,
            String ownerName,
            String phoneNumber,
            String petName,
            String petType,
            String appointmentDate,
            String appointmentTime,
            String description,
            String status) {

        this.appointmentId = appointmentId;
        this.ownerName = ownerName;
        this.phoneNumber = phoneNumber;
        this.petName = petName;
        this.petType = petType;
        this.appointmentDate = appointmentDate;
        this.appointmentTime = appointmentTime;
        this.description = description;
        this.status = status;
    }

    public int getAppointmentId() {
        return appointmentId;
    }

    public void setAppointmentId(int appointmentId) {
        this.appointmentId = appointmentId;
    }

    public String getOwnerName() {
        return ownerName;
    }

    public void setOwnerName(String ownerName) {
        this.ownerName = ownerName;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getPetName() {
        return petName;
    }

    public void setPetName(String petName) {
        this.petName = petName;
    }

    public String getPetType() {
        return petType;
    }

    public void setPetType(String petType) {
        this.petType = petType;
    }

    public String getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(String appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public String getAppointmentTime() {
        return appointmentTime;
    }

    public void setAppointmentTime(String appointmentTime) {
        this.appointmentTime = appointmentTime;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}