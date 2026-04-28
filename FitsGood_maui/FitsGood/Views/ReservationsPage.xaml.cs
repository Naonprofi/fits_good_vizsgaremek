using FitsGood.Models;
using System.Diagnostics;

namespace FitsGood.Views;

public partial class ReservationsPage : ContentPage
{
    private List<Reservation> _allReservations = new List<Reservation>();
    public bool IsFutureView { get; set; } = true;

    public ReservationsPage()
    {
        InitializeComponent();
        BindingContext = this;
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();
        await LoadReservations();
    }

    private async Task LoadReservations()
    {
        _allReservations = await ApiService.Instance.GetReservationsAsync();
        ShowCurrent();
        Debug.WriteLine($"NOW: {DateTime.Now}");
        foreach (var r in _allReservations)
            Debug.WriteLine($"RES: {r.end_time}");
    }

    private void OnShowCurrentClicked(object sender, EventArgs e)
    {
        IsFutureView = true;
        OnPropertyChanged(nameof(IsFutureView));
        ShowCurrent();
        CurrentBtn.BackgroundColor = Colors.Green;
        PastBtn.BackgroundColor = Colors.Gray;
    }

    private void OnShowPastClicked(object sender, EventArgs e)
    {
        IsFutureView = false;
        OnPropertyChanged(nameof(IsFutureView));
        ShowPast();
        CurrentBtn.BackgroundColor = Colors.Gray;
        PastBtn.BackgroundColor = Colors.DarkSlateGray;
    }

    private void ShowCurrent()
    {
        var now = DateTime.Now;

        var filtered = _allReservations.Where(r => r.end_time > DateTime.Now)
            .OrderBy(r => r.end_time)
            .ToList();
        ReservationsCollection.ItemsSource = filtered.ToList();
    }

    private void ShowPast()
    {
        var now = DateTime.Now;

        var filtered = _allReservations
            .Where(r => r.end_time <= DateTime.Now)
            .OrderByDescending(r => r.end_time)
            .ToList();
        ReservationsCollection.ItemsSource = filtered.ToList();
    }

    private async void OnDeleteClicked(object sender, EventArgs e)
    {
        var res = (Reservation)((Button)sender).CommandParameter;

        bool confirm = await DisplayAlert("Confirm", "Are you sure you want to delete this reservation?", "Yes", "No");

        if (confirm)
        {
            bool success = await ApiService.Instance.DeleteReservationAsync(res.id);
            if (success)
            {
                _allReservations.Remove(res);
                ShowCurrent();
                await DisplayAlert("Success", "Reservation deleted.", "OK");
            }
            else
            {
                await DisplayAlert("Error", "Failed to delete the reservation.", "OK");
            }
        }
    }
    private async void OnModifyClicked(object sender, EventArgs e)
    {
        var res = (Reservation)((Button)sender).CommandParameter;

        string result = await DisplayPromptAsync("Modify", "How many guests?", "OK", "Cancel", initialValue: res.guests.ToString(), keyboard: Keyboard.Numeric);

        if (result != null && int.TryParse(result, out int newGuests))
        {
            bool success = await ApiService.Instance.UpdateReservationAsync(res.id, newGuests);
            if (success)
            {
                res.guests = newGuests;
                ShowCurrent();
                await DisplayAlert("Success", "Modified!", "OK");
            }
        }
    }
    private async void OnBackClicked(object sender, EventArgs e) => await Navigation.PopAsync();
}