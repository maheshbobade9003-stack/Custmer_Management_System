package com.nt.TicketEntity;

public class TicketEntity {
    private int Token; 
    private String email;
    private String subject;
    private String description;
    private String priority;
    private String category;
    private String contactMethod;
    private String status;
    private String added_by;
    private String added_on;
    private String updated_by;
    private String updated_on;

 
  public TicketEntity() {}
  public TicketEntity(String email) {
	  this.email=email;
  }

    public TicketEntity(String email, String subject, String description, String priority, String category, String contactMethod,String status) {
        this.email=email;
    	this.subject = subject;
        this.description = description;
        this.priority = priority;
        this.category = category;
        this.contactMethod = contactMethod;
        this.status =status ;
    }

  
    public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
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

	public int getToken() {
        return Token;
    }

    public void setToken(int Token) {
        this.Token = Token;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getContactMethod() {
        return contactMethod;
    }

    public void setContactMethod(String contactMethod) {
        this.contactMethod = contactMethod;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

	@Override
	public String toString() {
		return "TicketEntity [Token=" + Token + ", email=" + email + ", subject=" + subject + ", description="
				+ description + ", priority=" + priority + ", category=" + category + ", contactMethod=" + contactMethod
				+ ", status=" + status + ", added_by=" + added_by + ", added_on=" + added_on + ", updated_by="
				+ updated_by + ", updated_on=" + updated_on + "]";
	}

	/**
	 * @param id
	 * @param subject
	 * @param description
	 * @param priority
	 * @param category
	 * @param contactMethod
	 * @param status
	 * @param added_by
	 * @param added_on
	 * @param updated_by
	 * @param updated_on
	 */
	public TicketEntity(int Token, String subject, String description, String priority, String category,
			String contactMethod, String status, String added_by, String added_on, String updated_by,
			String updated_on) {
		super();
		this.Token = Token;
		this.subject = subject;
		this.description = description;
		this.priority = priority;
		this.category = category;
		this.contactMethod = contactMethod;
		this.status = status;
		this.added_by = added_by;
		this.added_on = added_on;
		this.updated_by = updated_by;
		this.updated_on = updated_on;
	}
	
}