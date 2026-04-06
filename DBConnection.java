package com.hotel;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	public static Connection getConnection() {
		System.out.println("Trying to connect to DB...");

		Connection con = null;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db?useSSL=false&serverTimezone=UTC",
					"root", "Pawan@123");

			System.out.println("Database Connected Successfully");

		} catch (Exception e) {
			e.printStackTrace();
		}

		return con;
	}
}