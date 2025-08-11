<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Our Works - RM Photography</title>
  <style>
    body { font-family: Arial; background: #f4f4f4; }
    h1 { text-align:center; }
    .gallery {
      display: grid;
      grid-template-columns: repeat(auto-fit,minmax(250px,1fr));
      gap: 20px;
      padding: 20px;
    }
    .gallery-item {
      background: white;
      padding: 10px;
      text-align: center;
      border: 1px solid #ddd;
      box-shadow: 0 0 5px rgba(0,0,0,0.1);
    }
    .gallery-item img {
      width: 100%;
      height: 200px;
      object-fit: cover;
    }
  </style>
</head>
<body>
  <h1>Our Works</h1>
  <div class="gallery">
  <%
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/photodb","root","1234");
      Statement st = con.createStatement();
      ResultSet rs = st.executeQuery("SELECT * FROM photos ORDER BY uploaded_at DESC");
      while(rs.next()) {
  %>
    <div class="gallery-item">
      <img src="<%=rs.getString("file_path")%>" alt="<%=rs.getString("title")%>">
      <h3><%=rs.getString("title")%></h3>
      <p><%=rs.getString("description")%></p>
    </div>
  <%
      }
      con.close();
    } catch(Exception e){
      out.println("Error loading photos: "+e.getMessage());
    }
  %>
  </div>
</body>
</html>
