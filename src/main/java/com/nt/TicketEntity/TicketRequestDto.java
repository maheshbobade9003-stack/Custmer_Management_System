package com.nt.TicketEntity;

public class TicketRequestDto {

	private String email;
	private String subject;
	private String description;
	private String priority;
	private String category;
	private String contactMethod;
	private String status;

	// Constructors
	public TicketRequestDto() {}

	public TicketRequestDto(String email, String subject, String description,
	                            String priority, String category, String contactMethod, String status) {
	        this.email = email;
	        this.subject = subject;
	        this.description = description;
	        this.priority = priority;
	        this.category = category;
	        this.contactMethod = contactMethod;
	        this.status = status;
	    }

	
}
