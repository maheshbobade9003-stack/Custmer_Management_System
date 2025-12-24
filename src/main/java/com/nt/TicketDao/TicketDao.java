package com.nt.TicketDao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.TicketEntity.TicketEntity;

@Repository
public class TicketDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	public void saveTicket(TicketEntity ticketEntity) {

		String sql = "INSERT INTO tickets (email,subject, description, priority, category, contactMethod, status) VALUES (?,?, ?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, ticketEntity.getEmail(), ticketEntity.getSubject(), ticketEntity.getDescription(),
				ticketEntity.getPriority(), ticketEntity.getCategory(), ticketEntity.getContactMethod(),
				ticketEntity.getStatus());
	}

	public List<TicketEntity> getTicketsByEmail(String email) {
		String sql = "SELECT * FROM tickets WHERE email = ?";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(TicketEntity.class), new Object[] { email });
	}

	public void updateTicket(TicketEntity ticket) {
		String sql = "UPDATE tickets SET subject = ?, description = ?, priority = ?, category = ?, contactMethod = ?, status = ? WHERE token = ?";
		jdbcTemplate.update(sql, ticket.getSubject(), ticket.getDescription(), ticket.getPriority(),
				ticket.getCategory(), ticket.getContactMethod(), ticket.getStatus(), ticket.getToken());
	}

	public List<TicketEntity> getRecentlyUpdatedTickets(String email) {
		String sql = "SELECT * FROM tickets WHERE email = ? ORDER BY updated_on DESC";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(TicketEntity.class), email);
	}
//
//	public TicketEntity getTicketByToken(int token) {
//		String sql = "SELECT * FROM tickets WHERE token = ?";
//
//		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(TicketEntity.class), token);
//	}
//
//	public Object countOpenTickets(String email) {
//		String sql = "SELECT COUNT(*) FROM tickets WHERE email = ? AND status = 'Open'";
//		return jdbcTemplate.queryForObject(sql, Integer.class, email);
//
//	}
//
//	public Object countClosedTickets(String email) {
//		String sql = "SELECT COUNT(*) FROM tickets WHERE email = ? AND status = 'Closed'";
//		return jdbcTemplate.queryForObject(sql, Integer.class, email);
//
//	}
//
//	public Object getLastClosedTicketDate(String email) {
//		String sql = "SELECT MAX(updated_on) FROM tickets WHERE email = ? AND status = 'Closed'";
//		return jdbcTemplate.queryForObject(sql, String.class, email);
//
//	}

}
