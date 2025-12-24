package com.nt.SupportDao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.TicketEntity.TicketEntity;
import com.nt.UserEntity.UserEntity;

@Repository
public class SupportDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	public void registerUser(UserEntity userEntity) {
		Object[] args = { userEntity.getName(), userEntity.getEmail(), userEntity.getPassword(), userEntity.getPhone(),
				userEntity.getAddress(), userEntity.getDob(), userEntity.getGender(), userEntity.getRole(),
				userEntity.getAdded_by(), userEntity.getAdded_on(), userEntity.getUpdated_by(),
				userEntity.getUpdated_on() };

		jdbcTemplate.update(
				"INSERT INTO register (name, email, password, phone, address, dob, gender, role, added_by, added_on, updated_by, updated_on) "
						+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
				args);
	}

	public UserEntity loginUser(String email, String password, String role) {
		try {
			Object[] args = { email, password, role };
			String sql = "SELECT * FROM register WHERE email = ? AND password = ? AND role = ?";
			UserEntity u = jdbcTemplate.queryForObject(sql, new UserEntityMapper(), args);
			return u;
		} catch (EmptyResultDataAccessException e) {
			return null; // No match found
		}
	}

	public TicketEntity getTicketByToken(int token) {
		String sql = "SELECT * FROM tickets WHERE token = ?";

		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(TicketEntity.class), token);
	}

	public Integer countOpenTickets(String email) {
		String sql = "SELECT COUNT(*) FROM tickets WHERE email = ? AND status = 'Open'";
		return jdbcTemplate.queryForObject(sql, Integer.class, email);

	}

	public int countClosedTickets(String email) {
		String sql = "SELECT COUNT(*) FROM tickets WHERE email = ? AND status = 'Closed'";
		return jdbcTemplate.queryForObject(sql, Integer.class, email);

	}

	public String getLastClosedTicketDate(String email) {
		String sql = "SELECT MAX(updated_on) FROM tickets WHERE email = ? AND status = 'Closed'";
		return jdbcTemplate.queryForObject(sql, String.class, email);

	}

	public List<TicketEntity> getRecentlyUpdatedTickets(String email) {
		// TODO Auto-generated method stub
		return null;
	}

}