package com.nt.SupportDao;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.nt.UserEntity.UserEntity;

public class UserEntityMapper implements RowMapper<UserEntity> {

	@Override
	public UserEntity mapRow(ResultSet rs, int rowNum) throws SQLException {
		
		return new UserEntity(rs.getString("email"),rs.getString("password"),rs.getString("role"));
	}

}
