package com.employee.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.employee.util.DBUtil;

// Employee DB work...
public class EmployeeDAO {

	public int save(Employee e) {
		int i = 0;

		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con
					.prepareStatement("insert into employee(name, email, salary, department) values (?, ?, ?, ?)");
			pst.setString(1, e.getName());
			pst.setString(2, e.getEmail());
			pst.setDouble(3, e.getSalary());
			pst.setString(4, e.getDepartment());

			i = pst.executeUpdate();

		} catch (SQLException e1) {
			e1.printStackTrace();
		}
		return i;
	}

	public List<Employee> findAll() {
		List<Employee> list = new ArrayList<>();
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement("select * from employee");

			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				Integer id = rs.getInt("id");
				String name = rs.getString("name");
				String email = rs.getString("email");
				String department = rs.getString("department");
				Double salary = rs.getDouble("salary");

				list.add(new Employee(id, name, email, department, salary));
			}

		} catch (SQLException e1) {
			e1.printStackTrace();
		}

		return list;
	}

}
