using Newtonsoft.Json;

namespace FitsGood.Models
{
    public class CustomerData
    {
        public int id { get; set; }

        [JsonProperty("cust_name")]
        public string cust_name { get; set; }

        [JsonProperty("cust_age")]
        public int cust_age { get; set; }

        [JsonProperty("cust_gender")]
        public string cust_gender { get; set; }
    }

    public class CustomerContact
    {
        public int id { get; set; }
        [JsonProperty("cust_email")] public string cust_email { get; set; }
        [JsonProperty("cust_phone_num")] public string cust_phone_num { get; set; }
    }

    public class CustomerMembership
    {
        public int id { get; set; }

        [JsonProperty("type")]
        public string type { get; set; }
    }

    public class Reservation
    {
        public int id { get; set; }
        public int? table_id { get; set; }
        public DateTime date { get; set; }
        public DateTime period { get; set; }
        public DateTime end_time { get; set; }
        public int guests { get; set; }

        public Customer customer { get; set; }
    }

    public class Customer
    {
        public int id { get; set; }

        [JsonProperty("cust_data")]
        public CustomerData custData { get; set; }

        [JsonProperty("cust_contact")]
        public CustomerContact custContact { get; set; }

        [JsonProperty("cust_membership")]
        public CustomerMembership custMembership { get; set; }

        public string FullDisplayName => custData?.cust_name ?? "Unknown Customer";

        [JsonProperty("reservations")]
        public List<Reservation> Reservations { get; set; } = new List<Reservation>();
    }
}
