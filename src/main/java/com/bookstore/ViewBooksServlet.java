package com.bookstore;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ViewBooksServlet")

public class ViewBooksServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            // 🔥 PAGINATION
            int page = 1;
            int limit = 5;

            if(request.getParameter("page") != null){
                page = Integer.parseInt(request.getParameter("page"));
            }

            if(request.getParameter("limit") != null){
                limit = Integer.parseInt(request.getParameter("limit"));
            }

            int start = (page - 1) * limit;

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM books LIMIT ?, ?");
            ps.setInt(1, start);
            ps.setInt(2, limit);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] book = {
                        rs.getString("id"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("price"),
                        rs.getString("category"),
                        rs.getString("quantity")
                };

                list.add(book);
            }

            // 🔥 TOTAL COUNT
            PreparedStatement countPs = con.prepareStatement(
                    "SELECT COUNT(*) FROM books");

            ResultSet countRs = countPs.executeQuery();

            int totalBooksDB = 0;

            if(countRs.next()){
                totalBooksDB = countRs.getInt(1);
            }

            int totalPages =
                    (int)Math.ceil((double)totalBooksDB / limit);

            // 🔥 STATS (current page)
            double totalValue = 0;
            HashSet<String> categories = new HashSet<>();

            for(String[] b : list){
                totalValue += Double.parseDouble(b[3]);
                categories.add(b[4]);
            }

            // 📊 CATEGORY DATA (FULL DB FOR CHART)
            HashMap<String,Integer> categoryMap = new HashMap<>();

            PreparedStatement chartPs =
                    con.prepareStatement("SELECT category FROM books");

            ResultSet chartRs = chartPs.executeQuery();

            while(chartRs.next()){
                String cat = chartRs.getString("category");
                categoryMap.put(cat,
                        categoryMap.getOrDefault(cat,0)+1);
            }

            // SEND DATA
            request.setAttribute("books", list);
            request.setAttribute("totalBooks", totalBooksDB);
            request.setAttribute("totalValue", totalValue);
            request.setAttribute("totalCategory", categories.size());
            request.setAttribute("categoryData", categoryMap);

            request.setAttribute("totalPages", totalPages);
            request.setAttribute("currentPage", page);
            request.setAttribute("limit", limit);

            RequestDispatcher rd =
                    request.getRequestDispatcher("viewBooks.jsp");

            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}