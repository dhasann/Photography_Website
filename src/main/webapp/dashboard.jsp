<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - RM Photography</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #333;
        }

        table {
            width: 90%;
            margin: 0 auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }
    </style>
</head>
<body>
    <h1>Admin Dashboard - Booking Payments</h1>

    <%
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/photodb", "root", "1234"); // 
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM payments");

    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Event</th>
            <th>Amount</th>
            <th>Card No.</th>
            <th>Expiry</th>
            <th>CVV</th>
            <th>Date</th>
        </tr>

        <%
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("event") %></td>
            <td>₹<%= rs.getBigDecimal("amount") %></td>
            <td><%= rs.getString("card_number") %></td>
            <td><%= rs.getString("expiry") %></td>
            <td><%= rs.getString("cvv") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
        </tr>
        <%
            }
        %>
    </table>

    <%
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    %>
</body>
</html>
