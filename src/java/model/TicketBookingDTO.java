package model;

import java.sql.Timestamp;
import java.sql.Date;

public class TicketBookingDTO {

    private int ticketBookingID;
    private int userID;
    private int entertainmentID;
    private Date visitDate;
    private int quantity;
    private double totalPrice;
    private String paymentMethod;
    private String status;
    private String paymentStatus;  // ✅ THÊM MỚI
    private Timestamp createdAt;
    // Join từ Entertainment
    private String entertainmentName;
    private String entertainmentImage;
    private String entertainmentAddress;

    public TicketBookingDTO() {
    }

    public int getTicketBookingID() {
        return ticketBookingID;
    }

    public void setTicketBookingID(int v) {
        this.ticketBookingID = v;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int v) {
        this.userID = v;
    }

    public int getEntertainmentID() {
        return entertainmentID;
    }

    public void setEntertainmentID(int v) {
        this.entertainmentID = v;
    }

    public Date getVisitDate() {
        return visitDate;
    }

    public void setVisitDate(Date v) {
        this.visitDate = v;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int v) {
        this.quantity = v;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double v) {
        this.totalPrice = v;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String v) {
        this.paymentMethod = v;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String v) {
        this.status = v;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String v) {
        this.paymentStatus = v;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp v) {
        this.createdAt = v;
    }

    public String getEntertainmentName() {
        return entertainmentName;
    }

    public void setEntertainmentName(String v) {
        this.entertainmentName = v;
    }

    public String getEntertainmentImage() {
        return entertainmentImage;
    }

    public void setEntertainmentImage(String v) {
        this.entertainmentImage = v;
    }

    public String getEntertainmentAddress() {
        return entertainmentAddress;
    }

    public void setEntertainmentAddress(String v) {
        this.entertainmentAddress = v;
    }
}
