<%@ page import="java.sql.*" %>
<html>
<head>
    <title> EMS Application </title>
    <link rel="stylesheet" href="mystyle.css" />
</head>

<body>
    <div class="nav">
        <a href="index.jsp"> Home </a>
        <a href="view.jsp"> View </a>
    </div>
    <br/>

    <%
        if (request.getParameter("id") != null)
        {
            int did = Integer.parseInt(request.getParameter("id"));

            try
            {
                DriverManager.registerDriver(
                    new com.mysql.cj.jdbc.Driver());

                String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843179";
                Connection con = DriverManager.getConnection(
                    url, "sql12843179", "kW5IjeYRiK");

                String sql = "delete from emp where id=?";
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setInt(1, did);
                pst.executeUpdate();
                con.close();
            }
            catch(SQLException e)
            {
                out.println("sql issue " + e);
            }
            catch(Exception e)
            {
                out.println("issue " + e);
            }
        }
    %>

    <table border="3">

        <thead>
            <tr>
                <th> Id </th>
                <th> Name </th>
                <th> Salary </th>
                <th> Delete </th>
            </tr>
        </thead>

        <tbody>
            <%
                try
                {
                    DriverManager.registerDriver(
                        new com.mysql.cj.jdbc.Driver());

                   String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843179";
                Connection con = DriverManager.getConnection(
                    url, "sql12843179", "kW5IjeYRiK");

                    String sql = "select id, name, salary from emp";
                    PreparedStatement pst = con.prepareStatement(sql);
                    ResultSet rs = pst.executeQuery();

                    while(rs.next())
                    {
                        int id = rs.getInt(1);
                        String name = rs.getString(2);
                        double salary = rs.getDouble(3);
            %>

            <tr>
                <td><%=id %></td>
                <td><%=name %></td>
                <td><%=salary %></td>
                <td>
                    <a href="?id=<%=id %>"
                       onclick="return confirm('r u sure ???')">
                        Delete
                    </a>
                </td>
            </tr>

            <%
                    }
                    rs.close();
                    con.close();
                }
                catch(SQLException e)
                {
                    out.println("sql issue " + e);
                }
                catch(Exception e)
                {
                    out.println("issue " + e);
                }
            %>
        </tbody>

    </table>
</body>
</html>