package model;

public class EntertainmentDTO {
    private int entertainmentID;
    private int destinationID;
    private String name;
    private String address;
    private String description;
    private String feature1;
    private String feature2;
    private double price;
    private double rating;
    private int reviewCount;
    private int bookedCount;
    private String imageUrl;
    private String discountType;
    private int discountPercent;
    private String comboDescription;

    public int getEntertainmentID() { return entertainmentID; }
    public void setEntertainmentID(int v) { this.entertainmentID = v; }
    public int getDestinationID() { return destinationID; }
    public void setDestinationID(int v) { this.destinationID = v; }
    public String getName() { return name; }
    public void setName(String v) { this.name = v; }
    public String getAddress() { return address; }
    public void setAddress(String v) { this.address = v; }
    public String getDescription() { return description; }
    public void setDescription(String v) { this.description = v; }
    public String getFeature1() { return feature1; }
    public void setFeature1(String v) { this.feature1 = v; }
    public String getFeature2() { return feature2; }
    public void setFeature2(String v) { this.feature2 = v; }
    public double getPrice() { return price; }
    public void setPrice(double v) { this.price = v; }
    public double getRating() { return rating; }
    public void setRating(double v) { this.rating = v; }
    public int getReviewCount() { return reviewCount; }
    public void setReviewCount(int v) { this.reviewCount = v; }
    public int getBookedCount() { return bookedCount; }
    public void setBookedCount(int v) { this.bookedCount = v; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String v) { this.imageUrl = v; }
    public String getDiscountType() { return discountType; }
    public void setDiscountType(String v) { this.discountType = v; }
    public int getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(int v) { this.discountPercent = v; }
    public String getComboDescription() { return comboDescription; }
    public void setComboDescription(String v) { this.comboDescription = v; }
}