namespace FitsGood.Views;

public partial class HomePage : ContentPage
{
    public HomePage()
    {
        InitializeComponent();
    }
    private async void OnWorkersClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new WorkersPage());
    }

    private async void OnCustomersClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new CustomersPage());
    }

    private async void OnFoodsClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new FoodsPage());
    }

    private async void OnTableManagementClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new TableManagementPage());
    }

    private void OnLogoutClicked(object sender, EventArgs e)
    {
        Application.Current.Quit();
    }
}