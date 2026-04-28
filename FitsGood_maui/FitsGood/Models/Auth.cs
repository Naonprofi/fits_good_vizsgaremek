using System;
using System.Collections.Generic;
using System.Text;

namespace FitsGood.Models
{
    public class LoginRequest
    {
        public string email { get; set; }
        public string password { get; set; }
    }
    public class AuthResponse
    {
        public string access_token { get; set; }
        public string token_type { get; set; }
        public User user { get; set; }
    }

    public class User
    {
        public int id { get; set; }
        public string name { get; set; }
        public string email { get; set; }
        public bool is_admin { get; set; }
    }
}
