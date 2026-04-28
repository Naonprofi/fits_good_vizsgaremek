using FitsGood;
using FitsGood.Models;
using Newtonsoft.Json;
using System.Diagnostics;
using System.Net.Http.Headers;
using System.Text;

public class ApiService
{
    private readonly HttpClient _httpClient;
    private const string BaseUrl = "http://localhost:8000/api/";
    public static ApiService Instance { get; } = new ApiService();

    public ApiService()
    {
        _httpClient = new HttpClient();
        _httpClient.DefaultRequestHeaders.Accept.Clear();
        _httpClient.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
    }

    public async Task<AuthResponse> LoginAsync(string email, string password)
    {
        var loginData = new { email = email, password = password };
        string json = JsonConvert.SerializeObject(loginData);
        var content = new StringContent(json, Encoding.UTF8, "application/json");

        var response = await _httpClient.PostAsync($"{BaseUrl}login", content);
        var responseJson = await response.Content.ReadAsStringAsync();

        if (response.IsSuccessStatusCode)
        {
            var authData = JsonConvert.DeserializeObject<AuthResponse>(responseJson);
            _httpClient.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", authData.access_token);

            var userResponse = await _httpClient.GetAsync($"{BaseUrl}user");
            if (userResponse.IsSuccessStatusCode)
            {
                var userJson = await userResponse.Content.ReadAsStringAsync();
                authData.user = JsonConvert.DeserializeObject<User>(userJson);

                if (authData.user != null && !authData.user.is_admin)
                {
                    throw new Exception("You dont have the admin privileges!");
                }
            }
            return authData;
        }
        else
        {
            var errorData = JsonConvert.DeserializeObject<dynamic>(responseJson);
            string errorMsg = errorData?.message ?? "Wrong credentials!";
            throw new Exception(errorMsg);
        }
    }

    public async Task<List<Worker>> GetWorkersAsync()
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");

            if (string.IsNullOrEmpty(token))
                throw new Exception("No valid session. Please log in again!");

            _httpClient.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", token);

            var response = await _httpClient.GetAsync($"{BaseUrl}workersApi");

            if (response.IsSuccessStatusCode)
            {
                string json = await response.Content.ReadAsStringAsync();
                return JsonConvert.DeserializeObject<List<Worker>>(json);
            }
            else
            {
                throw new Exception($"Error during request: {response.StatusCode}");
            }
        }
        catch (Exception ex)
        {
            throw new Exception($"Failed to load workers: {ex.Message}");
        }
    }

    public async Task<bool> DeleteWorkerAsync(int id)
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");
            _httpClient.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", token);

            var response = await _httpClient.DeleteAsync($"{BaseUrl}workersApi/{id}");

            if (response.IsSuccessStatusCode)
            {
                return true;
            }
            else
            {
                var errorJson = await response.Content.ReadAsStringAsync();
                throw new Exception($"Server error during deletion: {response.StatusCode}");
            }
        }
        catch (Exception ex)
        {
            throw new Exception($"Delete unsuccessful: {ex.Message}");
        }
    }

    public async Task<bool> SaveWorkerAsync(object workerData, int? id = null)
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");
            _httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

            string json = JsonConvert.SerializeObject(workerData);
            var content = new StringContent(json, Encoding.UTF8, "application/json");

            HttpResponseMessage response;

            if (id == null)
            {
                response = await _httpClient.PostAsync($"{BaseUrl}workersApi", content);
            }
            else
            {
                response = await _httpClient.PutAsync($"{BaseUrl}workersApi/{id}", content);
            }

            return response.IsSuccessStatusCode;
        }
        catch (Exception ex)
        {
            Debug.WriteLine($"Error: {ex.Message}");
            return false;
        }
    }

    public async Task<List<Customer>> GetCustomersAsync()
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

        var response = await _httpClient.GetAsync($"{BaseUrl}customersApi");
        if (response.IsSuccessStatusCode)
        {
            var json = await response.Content.ReadAsStringAsync();
            return JsonConvert.DeserializeObject<List<Customer>>(json);
        }
        return new List<Customer>();
    }

    public async Task<bool> SaveCustomerAsync(object data, int id)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

        var json = JsonConvert.SerializeObject(data);
        var content = new StringContent(json, System.Text.Encoding.UTF8, "application/json");

        var response = await _httpClient.PutAsync($"{BaseUrl}customersApi/{id}", content);
        return response.IsSuccessStatusCode;
    }

    public async Task<bool> DeleteCustomerAsync(int id)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

        var response = await _httpClient.DeleteAsync($"{BaseUrl}customersApi/{id}");
        return response.IsSuccessStatusCode;
    }

    public async Task<List<Food>> GetFoodsAsync()
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

        var response = await _httpClient.GetAsync($"{BaseUrl}foodsApi");
        if (response.IsSuccessStatusCode)
        {
            string json = await response.Content.ReadAsStringAsync();
            return JsonConvert.DeserializeObject<List<Food>>(json);
        }
        return new List<Food>();
    }

    public async Task<bool> SaveFoodAsync(object data, int id = 0)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

        string json = JsonConvert.SerializeObject(data);
        var content = new StringContent(json, System.Text.Encoding.UTF8, "application/json");

        HttpResponseMessage response;
        if (id == 0)
            response = await _httpClient.PostAsync($"{BaseUrl}foodsApi", content);
        else
            response = await _httpClient.PutAsync($"{BaseUrl}foodsApi/{id}", content);

        return response.IsSuccessStatusCode;
    }

    public async Task<bool> DeleteFoodAsync(int id)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

        var response = await _httpClient.DeleteAsync($"{BaseUrl}foodsApi/{id}");
        return response.IsSuccessStatusCode;
    }

    public async Task<List<Reservation>> GetReservationsAsync()
    {
        try
        {


            string token = await SecureStorage.Default.GetAsync("auth_token");
            _httpClient.DefaultRequestHeaders.Authorization =
                new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

            var response = await _httpClient.GetAsync($"{BaseUrl}reservationsApi");

            if (response.IsSuccessStatusCode)
            {
                string json = await response.Content.ReadAsStringAsync();

                var reservations = JsonConvert.DeserializeObject<List<Reservation>>(json);

                return reservations ?? new List<Reservation>();
            }

            return new List<Reservation>();
        }
        catch (Exception ex)
        {
            Debug.WriteLine($"HIBA: {ex}");
            throw;
        }
    }

    public async Task<bool> DeleteReservationAsync(int id)
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");
            _httpClient.DefaultRequestHeaders.Authorization =
                new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

            var response = await _httpClient.DeleteAsync($"{BaseUrl}reservationsApi/{id}");

            return response.IsSuccessStatusCode;
        }
        catch (Exception ex)
        {
            Debug.WriteLine($"Delete error: {ex.Message}");
            return false;
        }
    }

    public async Task<bool> UpdateReservationAsync(int id, int guests)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

        var data = new { guests = guests };
        string json = JsonConvert.SerializeObject(data);
        var content = new StringContent(json, System.Text.Encoding.UTF8, "application/json");

        var response = await _httpClient.PutAsync($"{BaseUrl}reservationsApi/{id}", content);
        return response.IsSuccessStatusCode;
    }

    public async Task<List<RestaurantTable>> GetTablesAsync()
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");
            _httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);

            var response = await _httpClient.GetAsync($"{BaseUrl}waiter/tables");
            var json = await response.Content.ReadAsStringAsync();

            if (response.IsSuccessStatusCode)
            {
                var result = JsonConvert.DeserializeObject<List<RestaurantTable>>(json);
                return result ?? new List<RestaurantTable>();
            }

            System.Diagnostics.Debug.WriteLine($"API Error: {response.StatusCode} - {json}");
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine($"Error fetching tables: {ex.Message}");
        }
        return new List<RestaurantTable>();
    }

    public async Task<bool> OccupyTableAsync(int tableId)
    {
        var data = new { table_id = tableId };
        return await PostAsync("waiter/occupy", data);
    }

    public async Task<bool> AddItemToOrderAsync(int tableId, int foodId, int quantity)
    {
        var data = new { table_id = tableId, food_id = foodId, quantity = quantity };
        return await PostAsync("waiter/add-item", data);
    }

    public async Task<bool> CheckoutAsync(int tableId, string paymentMethod)
    {
        var data = new
        {
            table_id = tableId,
            payment_method = paymentMethod
        };

        return await PostAsync("waiter/checkout", data);
    }

    private async Task<bool> PostAsync(string endpoint, object data)
    {
        try
        {
            string token = await SecureStorage.Default.GetAsync("auth_token");

            _httpClient.DefaultRequestHeaders.Clear();
            _httpClient.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", token);

            var json = JsonConvert.SerializeObject(data);
            var content = new StringContent(json, Encoding.UTF8, "application/json");

            var response = await _httpClient.PostAsync($"{BaseUrl}{endpoint}", content);
            var responseBody = await response.Content.ReadAsStringAsync();

            System.Diagnostics.Debug.WriteLine($"POST {endpoint}");
            System.Diagnostics.Debug.WriteLine($"STATUS: {response.StatusCode}");
            System.Diagnostics.Debug.WriteLine($"RESPONSE: {responseBody}");

            return response.IsSuccessStatusCode;
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine($"ERROR: {ex.Message}");
            return false;
        }
    }

    public async Task<List<CartItem>> GetCartAsync(int tableId)
    {
        string token = await SecureStorage.Default.GetAsync("auth_token");
        _httpClient.DefaultRequestHeaders.Authorization =
            new AuthenticationHeaderValue("Bearer", token);

        var response = await _httpClient.GetAsync($"{BaseUrl}waiter/cart?table_id={tableId}");
        var json = await response.Content.ReadAsStringAsync();

        return JsonConvert.DeserializeObject<List<CartItem>>(json) ?? new List<CartItem>();
    }

    public async Task<List<TodayReservationDto>> GetTodayReservationsAsync()
    {
        var response = await _httpClient.GetStringAsync($"{BaseUrl}waiter/today-reservations");
        return JsonConvert.DeserializeObject<List<TodayReservationDto>>(response);
    }
}