package com.employee.controller;

import java.io.IOException;
import java.util.List;

import com.employee.model.Employee;
import com.employee.model.EmployeeDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/employee")
public class EmployeeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private EmployeeDAO dao = new EmployeeDAO();

	public EmployeeServlet() {
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		List<Employee> list = dao.findAll();
		request.setAttribute("List", list);
		request.getRequestDispatcher("employee-read.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String department = request.getParameter("department");
		Double salary = Double.parseDouble(request.getParameter("salary"));

		Employee e = new Employee(name, email, department, salary);
		int i = dao.save(e);
		if (i != 0) {
			response.sendRedirect("index.jsp");
		} else {
			request.setAttribute("message", "Data is not register...");
			request.getRequestDispatcher("employee-register.jsp").forward(request, response);
		}

	}

}
