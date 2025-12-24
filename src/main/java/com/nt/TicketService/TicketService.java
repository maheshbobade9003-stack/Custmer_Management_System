package com.nt.TicketService;

import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.json.MappingJackson2HttpMessageConverter;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.nt.TicketDao.TicketDao;
import com.nt.TicketEntity.TicketEntity;

@Service
public class TicketService {
	@Autowired
	private TicketDao ticketDao;

	public void saveTicket(TicketEntity ticketEntity) {
		// ticketDao.saveTicket(ticketEntity);
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:9090/tickets/raiseTicketForms";
		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		headers.setContentType(MediaType.APPLICATION_JSON);
		HttpEntity<TicketEntity> httpEntity = new HttpEntity<TicketEntity>(ticketEntity, headers);
		template.getMessageConverters().add(new MappingJackson2HttpMessageConverter());
		ResponseEntity<String> responseEntity = template.exchange(url, HttpMethod.POST, httpEntity, String.class);

		if (responseEntity != null) {

			// return responseEntity.getBody();
			System.out.println(responseEntity.getBody());
		}
	}

	public List<TicketEntity> getTicketsByEmail(String email) {
		return ticketDao.getTicketsByEmail(email);
	}

	public void updateTicket(TicketEntity updateTicket) {
		// ticketDao.updateTicket(updateTicket);
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:9090/tickets/updateTicketForm";

		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		headers.setContentType(MediaType.APPLICATION_JSON);

		HttpEntity<TicketEntity> httpEntity = new HttpEntity<>(updateTicket, headers);
		template.getMessageConverters().add(new MappingJackson2HttpMessageConverter());

		TicketEntity responseBody = template.postForObject(url, httpEntity, TicketEntity.class);

		if (responseBody != null) {
			System.out.println(responseBody);
		}
	}

	public void deleteTicket(TicketEntity ticket) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:9090/tickets/deleteTicketForm";

		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);

		HttpEntity<TicketEntity> entity = new HttpEntity<>(ticket, headers);
		template.postForObject(url, entity, Void.class);
	}

}

//	public TicketEntity getTicketByToken(int token) {
//		return ticketDao.getTicketByToken(token);
//	}
//
//	public Object countOpenTickets(String email) {
//		return ticketDao.countOpenTickets(email);
//	}
//
//	public Object countClosedTickets(String email) {
//		return ticketDao.countClosedTickets(email);
//	}
//
//	public Object getLastClosedTicketDate(String email) {
//		return ticketDao.getLastClosedTicketDate(email);
//	}
