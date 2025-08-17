package com.senasoft.jdbc;

import java.sql.*;
import java.util.Properties;

/** Clase utilitaria para conexión JDBC (MySQL). */
public class DB {
    private static String URL, USER, PASS;
    static {
        try {
            Properties p = new Properties();
            p.load(DB.class.getClassLoader().getResourceAsStream("db.properties"));
            URL = p.getProperty("jdbc.url");
            USER = p.getProperty("jdbc.user");
            PASS = p.getProperty("jdbc.password");
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            throw new RuntimeException("Error iniciando JDBC", e);
        }
    }
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
