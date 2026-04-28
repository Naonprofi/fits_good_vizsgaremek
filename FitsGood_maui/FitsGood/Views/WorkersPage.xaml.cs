using FitsGood.Models;
using FitsGood.Views;

namespace FitsGood;

public partial class WorkersPage : ContentPage
{
    private readonly ApiService _apiService = new ApiService();

    public WorkersPage()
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
        await LoadWorkers();
    }

    private async void OnRefreshClicked(object sender, EventArgs e)
    {
        await LoadWorkers();
    }

    private async Task LoadWorkers()
    {
        try
        {
            var workers = await _apiService.GetWorkersAsync();
            WorkersCollection.ItemsSource = workers;
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", ex.Message, "OK");
        }
    }

    private async void OnCreateClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new WorkerEditPage());
    }

    private async void OnUpdateClicked(object sender, EventArgs e)
    {
        var button = sender as Button;
        var worker = button?.CommandParameter as Worker;

        await Navigation.PushAsync(new WorkerEditPage(worker));
    }

    private async void OnDeleteClicked(object sender, EventArgs e)
    {
        var button = sender as Button;
        var worker = button?.CommandParameter as Worker;

        if (worker == null) return;

        bool confirm = await DisplayAlert("Confirm",
            $"Are you sure you want to delete {worker.FullDisplayName} and all related data?",
            "Yes", "No");

        if (confirm)
        {
            try
            {
                bool success = await _apiService.DeleteWorkerAsync(worker.id);

                if (success)
                {
                    var workers = (List<Worker>)WorkersCollection.ItemsSource;
                    var newList = new List<Worker>(workers);
                    newList.Remove(worker);
                    WorkersCollection.ItemsSource = newList;

                    await DisplayAlert("Success", "Worker removed.", "OK");
                }
            }
            catch (Exception ex)
            {
                await DisplayAlert("Error", ex.Message, "OK");
            }
        }
    }

}