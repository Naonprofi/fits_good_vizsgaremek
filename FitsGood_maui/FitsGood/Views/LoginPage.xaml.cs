namespace FitsGood.Views;

public partial class LoginPage : ContentPage
{
    private readonly ApiService _apiService = new ApiService();

    public LoginPage()
    {
        InitializeComponent();
    }

    private async void OnLoginClicked(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(EmailEntry.Text) || string.IsNullOrEmpty(PasswordEntry.Text))
        {
            await DisplayAlert("Error", "Please fill in both email and password!", "OK");
            return;
        }
        LoadingOverlay.IsVisible = true;
        LoginBtn.IsEnabled = false;
        LoadingIndicator.IsRunning = true;

        try
        {
            var result = await _apiService.LoginAsync(EmailEntry.Text, PasswordEntry.Text);
            if (result != null)
            {
                await SecureStorage.Default.SetAsync("auth_token", result.access_token);
                Application.Current.MainPage = new NavigationPage(new HomePage());
            }
        }
        catch (Exception ex)
        {
            await DisplayAlert("Oops!", ex.Message, "OK");
            LoadingOverlay.IsVisible = false;
        }
        finally
        {
            LoginBtn.IsEnabled = true;
            LoadingIndicator.IsRunning = false;
        }
    }

    private void OnPasswordCompleted(object sender, EventArgs e)
    {
        OnLoginClicked(LoginBtn, EventArgs.Empty);
    }
}