package com.nt.UserEntity;

import java.time.LocalDate;

import com.fasterxml.jackson.annotation.JsonFormat;

public class UserRequestDto {

	

	    private String name;
	    private String email;
	    private String password;
	    private String phone;
	    private String address;
	    @JsonFormat(pattern = "yyyy-MM-dd")
	    private LocalDate dob;
	    private String gender;
	    private String role;

	    // Constructors
	    public UserRequestDto() {}

	    public UserRequestDto(String name, String email, String password, String phone,
	                          String address, LocalDate dob, String gender, String role) {
	        this.name = name;
	        this.email = email;
	        this.password = password;
	        this.phone = phone;
	        this.address = address;
	        this.dob = dob;
	        this.gender = gender;
	        this.role = role;
	    }

	    // Getters & Setters
	    public String getName() { return name; }
	    public void setName(String name) { this.name = name; }

	    public String getEmail() { return email; }
	    public void setEmail(String email) { this.email = email; }

	    public String getPassword() { return password; }
	    public void setPassword(String password) { this.password = password; }

	    public String getPhone() { return phone; }
	    public void setPhone(String phone) { this.phone = phone; }

	    public String getAddress() { return address; }
	    public void setAddress(String address) { this.address = address; }

	    public LocalDate getDob() { return dob; }
	    public void setDob(LocalDate dob) { this.dob = dob; }

	    public String getGender() { return gender; }
	    public void setGender(String gender) { this.gender = gender; }

	    public String getRole() { return role; }
	    public void setRole(String role) { this.role = role; }
	}