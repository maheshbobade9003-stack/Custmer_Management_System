package com.nt.TicketEntity;

public class TicketResponseDto {


	    private int token;
	    private String email;
	    private String subject;
	    private String description;
	    private String priority;
	    private String category;
	    private String contactMethod;
	    private String status;
	    private String addedBy;
	    private String addedOn;
	    private String updatedBy;
	    private String updatedOn;

	    // Constructors
	    public TicketResponseDto() {}

	    public TicketResponseDto(int token, String email, String subject, String description,
	                             String priority, String category, String contactMethod, String status,
	                             String addedBy, String addedOn, String updatedBy, String updatedOn) {
	        this.token = token;
	        this.email = email;
	        this.subject = subject;
	        this.description = description;
	        this.priority = priority;
	        this.category = category;
	        this.contactMethod = contactMethod;
	        this.status = status;
	        this.addedBy = addedBy;
	        this.addedOn = addedOn;
	        this.updatedBy = updatedBy;
	        this.updatedOn = updatedOn;
	    }

	    // Getters & Setters
	    public int getToken() { return token; }
	    public void setToken(int token) { this.token = token; }

	    public String getEmail() { return email; }
	    public void setEmail(String email) { this.email = email; }

	    public String getSubject() { return subject; }
	    public void setSubject(String subject) { this.subject = subject; }

	    public String getDescription() { return description; }
	    public void setDescription(String description) { this.description = description; }

	    public String getPriority() { return priority; }
	    public void setPriority(String priority) { this.priority = priority; }

	    public String getCategory() { return category; }
	    public void setCategory(String category) { this.category = category; }

	    public String getContactMethod() { return contactMethod; }
	    public void setContactMethod(String contactMethod) { this.contactMethod = contactMethod; }

	    public String getStatus() { return status; }
	    public void setStatus(String status) { this.status = status; }

	    public String getAddedBy() { return addedBy; }
	    public void setAddedBy(String addedBy) { this.addedBy = addedBy; }

	    public String getAddedOn() { return addedOn; }
	    public void setAddedOn(String addedOn) { this.addedOn = addedOn; }

	    public String getUpdatedBy() { return updatedBy; }
	    public void setUpdatedBy(String updatedBy) { this.updatedBy = updatedBy; }

	    public String getUpdatedOn() { return updatedOn; }
	    public void setUpdatedOn(String updatedOn) { this.updatedOn = updatedOn; }
	}


