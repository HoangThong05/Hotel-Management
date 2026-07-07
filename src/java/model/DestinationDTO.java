package model;

public class DestinationDTO {
    private int destinationID;
    private String name;
    private String city;
    private String country;
    private String description;
    private String imageUrl;
    private int hotelCount;

    public DestinationDTO() {}

    public int getDestinationID() { return destinationID; }
    public void setDestinationID(int destinationID) { this.destinationID = destinationID; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public int getHotelCount() { return hotelCount; }
    public void setHotelCount(int hotelCount) { this.hotelCount = hotelCount; }
}