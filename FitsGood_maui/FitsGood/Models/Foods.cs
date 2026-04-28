using Newtonsoft.Json;

namespace FitsGood
{
    public class Categories
    {
        public int id { get; set; }
        public string name { get; set; }
    }

    public class Food
    {
        public int id { get; set; }
        public int category_id { get; set; }
        public string name { get; set; }
        public double calories { get; set; }
        public double protein { get; set; }
        public double carbs { get; set; }
        public double fat { get; set; }
        public double price { get; set; }
        [JsonProperty("category")]
        public Categories Category { get; set; }
    }

    public class RestaurantTable
    {
        public int id { get; set; }
        public int table_number { get; set; }
        public int capacity { get; set; }
        public string status { get; set; }

        public string next_reservation_time { get; set; }
    }

    public class CartItem
    {
        public string food_name { get; set; }
        public int quantity { get; set; }
        public decimal price { get; set; }
        public decimal subtotal { get; set; }
    }

    public class TodayReservationDto
    {
        public int? table_id { get; set; }
        public string time { get; set; }
        public string customer_name { get; set; }

        public DateTime end_time { get; set; }
    }
}