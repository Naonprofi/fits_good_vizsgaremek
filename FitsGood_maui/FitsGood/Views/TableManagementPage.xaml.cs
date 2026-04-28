namespace FitsGood.Views;

public partial class TableManagementPage : ContentPage
{
    public TableManagementPage()
    {
        InitializeComponent();
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();
        await LoadTables();
    }

    private async Task LoadTables()
    {
        TablesGrid.Children.Clear();

        var tables = await ApiService.Instance.GetTablesAsync();
        var reservations = await ApiService.Instance.GetTodayReservationsAsync();

        int index = 0;

        foreach (var table in tables)
        {
            var now = DateTime.Now;

            var res = reservations
                .FirstOrDefault(r =>
                    r.table_id.HasValue &&
                    r.table_id.Value == table.id &&
                    r.end_time > now
                );

            if (res != null)
            {
                var timeOnly = DateTime.Parse(res.time).ToString("HH:mm");

                table.next_reservation_time = $"{timeOnly} - {res.customer_name}";
            }
            else
            {
                table.next_reservation_time = null;
            }

            int row = index / 5;
            int col = index % 5;

            TablesGrid.Add(CreateTableUI(table), col, row);

            index++;
        }
    }

    private Frame CreateTableUI(RestaurantTable table)
    {
        string resInfo = string.IsNullOrEmpty(table.next_reservation_time)
            ? "Free for today"
            : $"Reserved: {table.next_reservation_time}";

        Color statusColor = table.status == "occupied" ? Colors.Red : Colors.Green;

        var frame = new Frame
        {
            WidthRequest = 130,
            HeightRequest = 150,
            Margin = 10,
            BackgroundColor = Color.FromArgb("#1e1e1e"),
            BorderColor = statusColor
        };

        var stack = new VerticalStackLayout
        {
            VerticalOptions = LayoutOptions.Center,
            Children =
            {
                new Label { Text = $"{table.table_number}. table", TextColor = Colors.White },
                new Label { Text = $"{table.capacity} people", TextColor = Colors.Gray },
                new Label { Text = resInfo, TextColor = Colors.Orange, FontSize = 10 }
            }
        };

        frame.Content = stack;

        var tap = new TapGestureRecognizer();
        tap.Tapped += async (s, e) =>
        {
            if (table.status == "free")
            {
                bool answer = await DisplayAlert("Seating",
                    $"Guests at table {table.table_number}?", "Yes", "No");

                if (!answer) return;

                bool success = await ApiService.Instance.OccupyTableAsync(table.id);

                if (success)
                {
                    await Navigation.PushAsync(new OrderDetailsPage(table));
                    await LoadTables();
                }
                else
                {
                    await DisplayAlert("Error", "Occupy failed", "OK");
                }
            }
            else
            {
                await Navigation.PushAsync(new OrderDetailsPage(table));
            }
        };

        frame.GestureRecognizers.Add(tap);

        return frame;
    }

    private async void OnBackToHomeClicked(object sender, EventArgs e)
    {
        await Navigation.PopToRootAsync();
    }
}