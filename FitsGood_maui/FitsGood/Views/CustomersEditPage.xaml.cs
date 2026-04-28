using FitsGood.Models;

namespace FitsGood.Views;

public partial class CustomerEditPage : ContentPage
{
    private readonly ApiService _apiService = new ApiService();
    private Customer _customer;

    public CustomerEditPage(Customer customer)
    {
        InitializeComponent();
        _customer = customer;
        FillForm();
    }

    private void FillForm()
    {
        NameEntry.Text = _customer.custData?.cust_name;
        AgeEntry.Text = _customer.custData?.cust_age.ToString();
        GenderEntry.Text = _customer.custData?.cust_gender;
        EmailEntry.Text = _customer.custContact?.cust_email;
        PhoneEntry.Text = _customer.custContact?.cust_phone_num;
        TypeEntry.Text = _customer.custMembership?.type;
    }

    private async void OnCancelClicked(object sender, EventArgs e)
    {
        await Navigation.PopAsync();
    }

    private async void OnSaveClicked(object sender, EventArgs e)
    {
        var updatedData = new
        {
            name = NameEntry.Text,
            age = int.TryParse(AgeEntry.Text, out int age) ? age : 0,
            gender = GenderEntry.Text,
            email = EmailEntry.Text,
            phone = PhoneEntry.Text,
            mem_type = TypeEntry.Text
        };

        try
        {
            bool success = await _apiService.SaveCustomerAsync(updatedData, _customer.id);
            if (success)
            {
                await DisplayAlert("Success", "Customer updated!", "OK");
                await Navigation.PopAsync();
            }
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", ex.Message, "OK");
        }
    }
}