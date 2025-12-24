package com.nt.UserEntity;

import java.time.LocalDate;

public class UserEntity {

	private int id;
	private String name;
	private String email;
	private String password;
	private String phone;
	private String address;
	private LocalDate dob;
	private String gender;
	private String role;
	private String added_by;
	private String added_on;
	private String updated_by;
	private String updated_on;

	// Getters and Setters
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

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public LocalDate getDob() {
		return dob;
	}

	public void setDob(LocalDate dob) {
		this.dob = dob;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getAdded_by() {
		return added_by;
	}

	public void setAdded_by(String added_by) {
		this.added_by = added_by;
	}

	public String getAdded_on() {
		return added_on;
	}

	public void setAdded_on(String added_on) {
		this.added_on = added_on;
	}

	public String getUpdated_by() {
		return updated_by;
	}

	public void setUpdated_by(String updated_by) {
		this.updated_by = updated_by;
	}

	public String getUpdated_on() {
		return updated_on;
	}

	public void setUpdated_on(String updated_on) {
		this.updated_on = updated_on;
	}


	public UserEntity(int id, String name, String email, String password, String phone, String address, LocalDate dob,
			String gender, String role, String added_by, String added_on, String updated_by, String updated_on) {
		
		this.id = id;
		this.name = name;
		this.email = email;
		this.password = password;
		this.phone = phone;
		this.address = address;
		this.dob = dob;
		this.gender = gender;
		this.role = role;
		this.added_by = added_by;
		this.added_on = added_on;
		this.updated_by = updated_by;
		this.updated_on = updated_on;
	}
	public UserEntity() {
		
	}
	public UserEntity(String email, String password, String role) {
		this.email = email;
		this.password = password;
		this.role = role;
	}

	@Override
	public String toString() {
		return "UserEntity [id=" + id + ", name=" + name + ", email=" + email + ", password=" + password + ", phone="
				+ phone + ", address=" + address + ", dob=" + dob + ", gender=" + gender + ", role=" + role
				+ ", added_by=" + added_by + ", added_on=" + added_on + ", updated_by=" + updated_by + ", updated_on="
				+ updated_on + "]";
	}
}