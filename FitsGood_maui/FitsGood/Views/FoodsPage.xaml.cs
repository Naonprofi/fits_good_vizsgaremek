namespace FitsGood.Views;

public partial class FoodsPage : ContentPage
{
    private List<Food> _allFoods = new List<Food>();
    Button _selectedCategoryButton;

    public FoodsPage()
    {
        InitializeComponent();
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();
        _allFoods = await ApiService.Instance.GetFoodsAsync();
        FoodsCollection.ItemsSource = null;
        FoodsCollection.ItemsSource = _allFoods;
    }

    private void OnCategoryFilterClicked(object sender, EventArgs e)
    {
        var button = (Button)sender;
        int catId = int.Parse(button.CommandParameter.ToString());
        if (_selectedCategoryButton != null)
        {
            _selectedCategoryButton.BackgroundColor = Color.FromArgb("#16231c");
            _selectedCategoryButton.TextColor = Color.FromArgb("#A5D6A7");
        }
        button.BackgroundColor = Color.FromArgb("#4CAF50");
        button.TextColor = Colors.White;

        _selectedCategoryButton = button;
        var filtered = _allFoods
            .Where(f => f.category_id == catId)
            .ToList();

        FoodsCollection.ItemsSource = filtered;
    }

    private async void OnCreateClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new FoodEditPage(null));
    }

    private async void OnUpdateClicked(object sender, EventArgs e)
    {
        var food = (Food)((Button)sender).CommandParameter;
        await Navigation.PushAsync(new FoodEditPage(food));
    }

    private async void OnDeleteClicked(object sender, EventArgs e)
    {
        var food = (Food)((Button)sender).CommandParameter;
        bool confirm = await DisplayAlert("Delete", $"Are you sure you want to delete: {food.name}?", "Yes", "No");
        if (confirm)
        {
            await ApiService.Instance.DeleteFoodAsync(food.id);
            _allFoods = await ApiService.Instance.GetFoodsAsync();
            FoodsCollection.ItemsSource = null;
        }
    }

    private async void OnBackToHomeClicked(object sender, EventArgs e)
    {
        await Navigation.PopToRootAsync();
    }
}