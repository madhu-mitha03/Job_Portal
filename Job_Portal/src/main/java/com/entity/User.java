package com.entity;

import java.sql.Timestamp;

public class User {

	private int id;
	private String name;
	private String email;
	private String password;
	private String qualification;
	private String role;
	private String resumePath;
	private String profilePicture;


	// Extra fields for JobSeeker
//    private String location;
    private String skills;
    private String status;
//    private Date joined;
    private Timestamp joined;
    private Timestamp createdAt;

 // Extra fields for Employer
    private String industry;
    private int jobsPosted;

	public User(String name, String email, String password, String qualification, String role,String profilePicture) {
		super();
		this.name = name;
		this.email = email;
		this.password = password;
		this.qualification = qualification;
		this.role = role;
		this.resumePath = resumePath;
		this.profilePicture = profilePicture;
	}
	public User() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getQualification() {
		return qualification;
	}
	public void setQualification(String qualification) {
		this.qualification = qualification;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}

	public String getResumePath() {
	    return resumePath;
	}

	public void setResumePath(String resumePath) {
	    this.resumePath = resumePath;
	}

	public String getProfilePicture() {
        return profilePicture;
    }
    public void setProfilePicture(String profilePicture) {
        this.profilePicture = profilePicture;
    }

//    public String getLocation() { return location; }
//    public void setLocation(String location) { this.location = location; }

    public String getSkills() { return skills; }
    public void setSkills(String skills) { this.skills = skills; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getIndustry() { return industry; }
    public void setIndustry(String industry) { this.industry = industry; }

    public int getJobsPosted() { return jobsPosted; }
    public void setJobsPosted(int jobsPosted) { this.jobsPosted = jobsPosted; }

    public Timestamp getJoined() {
    return joined;
}

    public void setJoined(Timestamp joined) {
    this.joined = joined;
}

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }




}
