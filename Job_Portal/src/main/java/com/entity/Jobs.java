package com.entity;

import java.sql.Timestamp;

public class Jobs {

    private int id;
    private String title;
    private String description;
    private String category;
    private String status;
    private String location;
    private Timestamp pDate;
    private int employerId;
    private String company;
    private String salary;
    private String experience;

    public Jobs() {
        super();
    }

    public Jobs(String title, String description, String category, String status, String location, Timestamp pDate) {
        super();
        this.title = title;
        this.description = description;
        this.category = category;
        this.status = status;
        this.location = location;
        this.pDate = pDate;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Timestamp getPDate() {
        return pDate;
    }

    public void setPDate(Timestamp pDate) {
        this.pDate = pDate;

    }

        public int getEmployerId() { return employerId; }       // ✅ getter
        public void setEmployerId(int employerId) {            // ✅ setter
            this.employerId = employerId;
    }

        public String getCompany() {   // <-- needed for line 55
            return company;
        }
        public void setCompany(String company) {
            this.company = company;
        }
        public String getSalary() {   // <-- needed for line 57
            return salary;
        }
        public void setSalary(String salary) {
            this.salary = salary;
        }

        public String getExperience() {
            return experience;
        }

        public void setExperience(String experience) {
            this.experience = experience;
        }
}