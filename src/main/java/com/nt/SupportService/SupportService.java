package com.nt.SupportService;

import java.util.Arrays;
import java.util.List;
import java.util.function.Supplier;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.json.MappingJackson2HttpMessageConverter;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.nt.SupportDao.SupportDao;
import com.nt.TicketEntity.TicketEntity;
import com.nt.UserEntity.UserEntity;

@Service
public class SupportService {

	@Autowired(required = true)
	private SupportDao supportDao;

	public void registerUser(UserEntity userEntity) {
		Supplier<String> passwordSupplier = () -> {
			String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
			StringBuilder sb = new StringBuilder();
			int length = 8;
			for (int i = 0; i < length; i++) {
				int index = (int) (Math.random() * chars.length());
				sb.append(chars.charAt(index));
			}
			return sb.toString();
		};
		userEntity.setPassword(passwordSupplier.get());
		System.out.println("Registered user: " + userEntity);
		//supportDao.registerUser(userEntity);
		
		//RestTemplet code
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:9090/users/registers";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		headers.setContentType(MediaType.APPLICATION_JSON);
		
		HttpEntity<UserEntity> httpEntity = new HttpEntity<UserEntity>(userEntity, headers);
		template.getMessageConverters().add(new MappingJackson2HttpMessageConverter());
	
		ResponseEntity<String> responseEntity = template.exchange(url, HttpMethod.POST, httpEntity, String.class);
		
		if (responseEntity != null) {
			
			//return responseEntity.getBody();
			System.out.println(responseEntity.getBody());  
	}
	}

	public UserEntity loginUser(String email, String password, String role) {
		return supportDao.loginUser(email, password, role);
	}

	public TicketEntity getTicketByToken(int token) {
		return supportDao.getTicketByToken(token);
	}

	public Integer countOpenTickets(String email) {
		return supportDao.countOpenTickets(email);
	}

	public int countClosedTickets(String email) {
		return supportDao.countClosedTickets(email);
	}

	public String getLastClosedTicketDate(String email) {
		return supportDao.getLastClosedTicketDate(email);
	}

	public List<TicketEntity> getRecentlyUpdatedTickets(String email) {
		return supportDao.getRecentlyUpdatedTickets(email);
	}

	public UserEntity updateUser(UserEntity userEntity) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:9090/users/update";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		headers.setContentType(MediaType.APPLICATION_JSON);
		
		HttpEntity<UserEntity> httpEntity = new HttpEntity<UserEntity>(userEntity, headers);
		template.getMessageConverters().add(new MappingJackson2HttpMessageConverter());
	
		ResponseEntity<String> responseEntity = template.exchange(url, HttpMethod.POST, httpEntity, String.class);
		
		if (responseEntity != null) {
			
			//return responseEntity.getBody();
			System.out.println(responseEntity.getBody());  
		}
		return userEntity;
	}
}