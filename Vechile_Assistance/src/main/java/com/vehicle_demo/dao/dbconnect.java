package com.vehicle_demo.dao;

import java.sql.Connection;

import java.sql.DriverManager;
import java.sql.SQLException;

public class dbconnect {
	
	private static final String URL = "jdbc:mysql://localhost:3306/vehicle_breakdown";
    private static final String USER = "root";
    private static final String PASSWORD = "Admin123";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Load MySQL JDBC Driver
            Class.forName(DRIVER);
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Connection failed!");
            e.printStackTrace();
        }
        return conn;
    }
}
