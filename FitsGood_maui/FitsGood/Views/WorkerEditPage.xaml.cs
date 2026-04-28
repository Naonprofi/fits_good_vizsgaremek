using FitsGood.Models;

namespace FitsGood.Views;

public partial class WorkerEditPage : ContentPage
{
    private readonly ApiService _apiService = new ApiService();
    private Worker _worker;

    public WorkerEditPage(Worker worker = null)
    {
        InitializeComponent();
        _worker = worker;

        if (_worker != null)
        {
            this.Title = "Worker update";
            FillForm();
        }
        else
        {
            this.Title = "New worker";
        }
    }

    private void FillForm()
    {
        NameEntry.Text = _worker.workerData?.worker_name;
        AgeEntry.Text = _worker.workerData?.worker_age.ToString();
        GenderEntry.Text = _worker.workerData?.worker_gender;

        EmailEntry.Text = _worker.workerContact?.worker_email;
        PhoneEntry.Text = _worker.workerContact?.worker_phone_num;

        TitleEntry.Text = _worker.workerJobTitle?.title;
        ShiftEntry.Text = _worker.workerSchedule?.shift;
    }

    private async void OnCancelClicked(object sender, EventArgs e)
    {
        await Navigation.PopAsync();
    }

    private async void OnSaveClicked(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(NameEntry.Text))
        {
            await DisplayAlert("Error", "Name is required!", "OK");
            return;
        }

        var workerToSave = new
        {
            name = NameEntry.Text,
            age = int.TryParse(AgeEntry.Text, out int age) ? age : 0,
            gender = GenderEntry.Text,
            email = EmailEntry.Text,
            phone = PhoneEntry.Text,
            title = TitleEntry.Text,
            shift = ShiftEntry.Text
        };



        bool success = await _apiService.SaveWorkerAsync(workerToSave, _worker?.id);

        if (success)
        {
            await DisplayAlert("Success", "Saved!", "OK");
            await Navigation.PopAsync();
        }
        else
        {
            await DisplayAlert("Error", "Server error", "OK");
        }
    }
}