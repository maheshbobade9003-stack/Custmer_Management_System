package com.nt.SupportController;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.SupportService.SupportService;
import com.nt.UserEntity.UserEntity;

import jakarta.servlet.http.HttpSession;

@Controller
public class SupportController {

	@Autowired
	SupportService supportService;

	@RequestMapping("/")
	public String index() {
		return "index";
	}

	@RequestMapping("/registerPage")
	public String showRegisterPage() {
		return "register";
	}

	@RequestMapping("/register")
	public String registerUser(@ModelAttribute UserEntity userEntity) {
		supportService.registerUser(userEntity);
		return "login";
	}

	@RequestMapping("/loginPage")
	public String showLoginPage() {
		return "login";
	}

	@RequestMapping("/login")
	public String loginUser(@RequestParam("email") String email, @RequestParam("password") String password,
			@RequestParam("role") String role, HttpSession session, Model model) {

		UserEntity user = supportService.loginUser(email, password, role);

		if (user == null) {
			return "login";
		} else {

			session.setAttribute("loggedInUser", user);

			String userRole = user.getRole().toUpperCase();

			switch (userRole) {
			case "ADMIN":
				model.addAttribute("customerName", email);
				model.addAttribute("openTickets", supportService.countOpenTickets(email));
				model.addAttribute("closedTickets", supportService.countClosedTickets(email));
				model.addAttribute("lastClosedDate", supportService.getLastClosedTicketDate(email));
				return "adminDashboard";
			case "USER":
				model.addAttribute("customerName", email);
				model.addAttribute("openTickets", supportService.countOpenTickets(email));
				model.addAttribute("closedTickets", supportService.countClosedTickets(email));
				model.addAttribute("lastClosedDate", supportService.getLastClosedTicketDate(email));
				return "custmerDashboard";
			case "AGENT":
				return "agentDashboard";
			default:
				return "login"; // Unknown role
			}
		}
	}
	@RequestMapping("/update")
	public String updateUser(@ModelAttribute UserEntity userEntity, HttpSession session, Model model) {
	    UserEntity updatedUser = supportService.updateUser(userEntity);

	    if (updatedUser == null) {
	        model.addAttribute("error", "Update failed. Please try again.");
	        return "updateForm"; // show update form again
	    }

	    // Refresh session with updated user
	    session.setAttribute("loggedInUser", updatedUser);

	    // Redirect based on role
	    String userRole = updatedUser.getRole().toUpperCase();
	    switch (userRole) {
	        case "ADMIN":
	            return "redirect:/adminDashboard";
	        case "USER":
	            return "redirect:/custmerDashboard";
	        case "AGENT":
	            return "redirect:/agentDashboard";
	        default:
	            return "redirect:/loginPage";
	    }
	}

	@RequestMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate(); // ✅ Clear session
		return "redirect:/loginPage";
	}

}