package com.nt.TicketController;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nt.SupportService.SupportService;
import com.nt.TicketEntity.TicketEntity;
import com.nt.TicketService.TicketService;
import com.nt.UserEntity.UserEntity;

import jakarta.servlet.http.HttpSession;

@Controller
public class TicketController {

	@Autowired
	private TicketService ticketService;
	
	@Autowired(required=true)
	SupportService supportService;

	@GetMapping("/getRaiseTicketForm")
	public String showTicketForm(HttpSession session, Model model) {
		UserEntity loggedInUser = (UserEntity) session.getAttribute("loggedInUser");

		TicketEntity ticketEntity = new TicketEntity();

		if (loggedInUser == null) {

			return "login";
		}
		ticketEntity.setEmail(loggedInUser.getEmail());
		model.addAttribute("ticketEntity", ticketEntity);
		model.addAttribute("userEmail", loggedInUser.getEmail());
		return "raiseTicket";

	}

	@PostMapping("/raiseTicketForm")
	public String submitTicket(@ModelAttribute TicketEntity ticketEntity, Model model, HttpSession session) {
		UserEntity loggedInUser = (UserEntity) session.getAttribute("loggedInUser");
		UserEntity user = (UserEntity) session.getAttribute("loggedInUser");
		if (loggedInUser == null) {
			return "login";
		}

		ticketEntity.setEmail(loggedInUser.getEmail());

		ticketService.saveTicket(ticketEntity);
		model.addAttribute("message", "🎉 Ticket submitted successfully!");
		model.addAttribute("ticketEntity", new TicketEntity());
		model.addAttribute("customerName", user.getEmail());
		model.addAttribute("openTickets", supportService.countOpenTickets(user.getEmail()));
		model.addAttribute("closedTickets", supportService.countClosedTickets(user.getEmail()));
		model.addAttribute("lastClosedDate", supportService.getLastClosedTicketDate(user.getEmail()));

		return "custmerDashboard";
	}

	@GetMapping("/getUpdateTicketForm")
	public String showUpdateForm(@RequestParam(value = "email", required = false) String email, HttpSession session,
			Model model) {

		UserEntity userEntity = (UserEntity) session.getAttribute("loggedInUser");
		System.out.println(userEntity);

		if (userEntity == null || userEntity.getEmail() == null || userEntity.getEmail().isEmpty()) {
			model.addAttribute("error", "User email not provided.");
			return "UpdateTicket"; // or redirect to login
		}

		List<TicketEntity> userTickets = ticketService.getTicketsByEmail(userEntity.getEmail());
		System.out.println(userTickets);

		model.addAttribute("userTickets", userTickets);

		// ✅ If an email is selected, fetch that ticket and add to model
		if (email != null && !email.isEmpty()) {
			List<TicketEntity> selected = ticketService.getTicketsByEmail(email);
			model.addAttribute("selectedTicket", selected);
		}

		return "UpdateTicket";
	}

	@PostMapping("/updateTicketForm")
	public String updateTicket(@ModelAttribute("selectedTicket") TicketEntity updatedTicket,
			RedirectAttributes redirectAttributes,Model model, HttpSession session) {
		UserEntity user = (UserEntity) session.getAttribute("loggedInUser");
		ticketService.updateTicket(updatedTicket);
		redirectAttributes.addAttribute("token", updatedTicket.getToken());
		model.addAttribute("customerName", user.getEmail());
		model.addAttribute("openTickets", supportService.countOpenTickets(user.getEmail()));
		model.addAttribute("closedTickets", supportService.countClosedTickets(user.getEmail()));
		model.addAttribute("lastClosedDate", supportService.getLastClosedTicketDate(user.getEmail()));
		return "custmerDashboard";
	}

//	@GetMapping("/getCustomerDashboard")
//	public String getCustomerDashboard(@RequestParam("token") int token, Model model) {
//		TicketEntity ticket = ticketService.getTicketByToken(token);
//
//		model.addAttribute("customerName", ticket.getEmail());
//		model.addAttribute("openTickets", ticketService.countOpenTickets(ticket.getEmail()));
//		System.out.println(ticket.getEmail());
//		model.addAttribute("closedTickets", ticketService.countClosedTickets(ticket.getEmail()));
//		model.addAttribute("lastClosedDate", ticketService.getLastClosedTicketDate(ticket.getEmail()));
//
//		return "customerDashboard";
//	}
	
	@GetMapping("/getDeleteTicketForm")
	public String showDeleteTicketForm(@RequestParam(value = "email", required = false) String email, HttpSession session,
			Model model) {

		UserEntity userEntity = (UserEntity) session.getAttribute("loggedInUser");
		System.out.println(userEntity);

		if (userEntity == null || userEntity.getEmail() == null || userEntity.getEmail().isEmpty()) {
			model.addAttribute("error", "User email not provided.");
			return "delete"; // or redirect to login
		}

		List<TicketEntity> userTickets = ticketService.getTicketsByEmail(userEntity.getEmail());
		System.out.println(userTickets);

		model.addAttribute("userTickets", userTickets);

		// ✅ If an email is selected, fetch that ticket and add to model
		if (email != null && !email.isEmpty()) {
			List<TicketEntity> selected = ticketService.getTicketsByEmail(email);
			model.addAttribute("selectedTicket", selected);
		}

		return "delete";
	}
	
	@PostMapping("/deleteTicketForm")
	public String deleteTicket(@ModelAttribute("selectedTicket") TicketEntity deleteTicket,
			RedirectAttributes redirectAttributes,Model model, HttpSession session) {
		UserEntity user = (UserEntity) session.getAttribute("loggedInUser");
		ticketService.deleteTicket(deleteTicket);
		redirectAttributes.addAttribute("token", deleteTicket.getToken());
		model.addAttribute("customerName", user.getEmail());
		model.addAttribute("openTickets", supportService.countOpenTickets(user.getEmail()));
		model.addAttribute("closedTickets", supportService.countClosedTickets(user.getEmail()));
		model.addAttribute("lastClosedDate", supportService.getLastClosedTicketDate(user.getEmail()));
		return "custmerDashboard";
	}

}
