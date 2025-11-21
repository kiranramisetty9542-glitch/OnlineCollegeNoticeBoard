package com.college.dao;

import java.sql.*;
import java.util.*;

import com.college.model.Notice;
import com.college.util.DBConnection;

public class NoticeDAO {

    // Add Notice
    public boolean addNotice(Notice notice) {
        boolean result = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO notice(title, description, date, posted_by) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, notice.getTitle());
            ps.setString(2, notice.getDescription());
            ps.setString(3, notice.getDate());
            ps.setString(4, notice.getPostedBy());

            result = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    // View All Notices
    public List<Notice> getAllNotices() {
        List<Notice> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM notice ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Notice n = new Notice();
                n.setId(rs.getInt("id"));
                n.setTitle(rs.getString("title"));
                n.setDescription(rs.getString("description"));
                n.setDate(rs.getString("date"));
                n.setPostedBy(rs.getString("posted_by"));

                list.add(n);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Delete Notice
    public boolean deleteNotice(int id) {
        boolean result = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM notice WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            result = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
 // Get Single Notice by ID
    public Notice getNoticeById(int id) {
        Notice notice = null;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM notice WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                notice = new Notice();
                notice.setId(rs.getInt("id"));
                notice.setTitle(rs.getString("title"));
                notice.setDescription(rs.getString("description"));
                notice.setDate(rs.getString("date"));
                notice.setPostedBy(rs.getString("posted_by"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return notice;
    }
 // Get Notices Posted by Specific User
    public List<Notice> getNoticesByUser(String username) {
        List<Notice> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM notice WHERE posted_by=? ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Notice n = new Notice();
                n.setId(rs.getInt("id"));
                n.setTitle(rs.getString("title"));
                n.setDescription(rs.getString("description"));
                n.setDate(rs.getString("date"));
                n.setPostedBy(rs.getString("posted_by"));

                list.add(n);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public boolean updateNotice(Notice notice) {
    	boolean result = false;

    	
    	try {
    	    Connection con = DBConnection.getConnection();
    	    String sql = "UPDATE notice SET title=?, description=? WHERE id=?";
    	    PreparedStatement ps = con.prepareStatement(sql);

    	    ps.setString(1, notice.getTitle());
    	    ps.setString(2, notice.getDescription());
    	    ps.setInt(3, notice.getId());

    	    result = ps.executeUpdate() > 0;

    	} catch (Exception e) {
    	    e.printStackTrace();
    	}

    	return result;
    	

    	}
    public boolean deleteNoticeByOwner(int id, String username) {
        boolean result = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM notice WHERE id=? AND posted_by=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);
            ps.setString(2, username);

            result = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }




    
}

