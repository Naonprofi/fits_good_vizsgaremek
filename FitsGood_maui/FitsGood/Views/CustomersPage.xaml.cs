using FitsGood.Models;
using FitsGood.Views;

namespace FitsGood.Views;

public partial class CustomersPage : ContentPage
{
    private readonly ApiService _apiService = new ApiService();

    public CustomersPage()
    {
        InitializeComponent();
    }

    private async void OnBackToHomeClicked(object sender, EventArgs e)
    {
        await Navigation.PopToRootAsync();
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();
        await LoadCustomers();
    }

    private async Task LoadCustomers()
    {
        try
        {
            var customers = await _apiService.GetCustomersAsync();
            CustomersCollection.ItemsSource = customers;
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", "Could not load customers: " + ex.Message, "OK");
        }
    }

    private async void OnReservationsClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new ReservationsPage());
    }

    private async void OnUpdateClicked(object sender, EventArgs e)
    {
        var customer = (sender as Button)?.CommandParameter as Customer;
        if (customer != null)
        {
            await Navigation.PushAsync(new CustomerEditPage(customer));
        }
    }

    private async void OnDeleteClicked(object sender, EventArgs e)
    {
        var customer = (sender as Button)?.CommandParameter as Customer;
        if (customer == null) return;

        bool confirm = await DisplayAlert("Delete", $"Are you sure you want to delete {customer.FullDisplayName}?", "Yes", "No");
        if (confirm)
        {
            bool success = await _apiService.DeleteCustomerAsync(customer.id);
            if (success) await LoadCustomers();
        }
    }
}