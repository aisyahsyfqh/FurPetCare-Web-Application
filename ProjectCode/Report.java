/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lab.model;

import java.util.Date;

public class Report {

    private int reportId;
    private String fullName;
    private String email;
    private String status;
    private String area;
    private String description;
    private String petImagePath;
    private Date createdAt;

    public Report() {
    }

    public Report(int reportId, String fullName, String email, String status,
                  String area, String description, String petImagePath,
                  Date createdAt) {
        this.reportId = reportId;
        this.fullName = fullName;
        this.email = email;
        this.status = status;
        this.area = area;
        this.description = description;
        this.petImagePath = petImagePath;
        this.createdAt = createdAt;
    }

    public int getReportId() {
        return reportId;
    }

    public void setReportId(int reportId) {
        this.reportId = reportId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getArea() {
        return area;
    }

    public void setArea(String area) {
        this.area = area;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPetImagePath() {
        return petImagePath;
    }

    public void setPetImagePath(String petImagePath) {
        this.petImagePath = petImagePath;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public String getPetImage() {
        return petImagePath;
    }

    public void setPetImage(String petImage) {
        this.petImagePath = petImage;
    }
}