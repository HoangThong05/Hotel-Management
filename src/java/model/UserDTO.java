package model;

import java.sql.Timestamp;

public class UserDTO {
    private int userID;
    private String name;
    private String email;
    private String password;
    private String phone;
    private String cccd;
    private String role;
    private boolean status;
    private int expPoints;
    private Timestamp createdAt;

    public UserDTO() {
    }

    public UserDTO(int userID, String name, String email, String password, String phone,
                   String cccd, String role, boolean status,int expPoints, Timestamp createdAt) {
        this.userID = userID;
        this.name = name;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.cccd = cccd;
        this.role = role;
        this.status = status;
        this.expPoints = expPoints;
        this.createdAt = createdAt;
    }

    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getCccd() { return cccd; }
    public void setCccd(String cccd) { this.cccd = cccd; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }


    public boolean isStatus() { return status; }
    public void setStatus(boolean status) { this.status = status; }
public int getExpPoints() { return expPoints; }
public void setExpPoints(int expPoints) { this.expPoints = expPoints; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "UserDTO{" +
                "userID=" + userID +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", cccd='" + cccd + '\'' +
                ", role='" + role + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}