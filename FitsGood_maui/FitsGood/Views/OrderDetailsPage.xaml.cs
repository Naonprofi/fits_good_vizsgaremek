namespace FitsGood.Views;

public partial class OrderDetailsPage : ContentPage
{
    RestaurantTable _table;
    int _quantity = 1;
    List<Food> _allFoods;
    Button _selectedButton;
    List<Categories> _categories = new()
{
    new Categories { id = 1, name = "Main course" },
    new Categories { id = 2, name = "Dessert" },
    new Categories { id = 3, name = "Soup" },
    new Categories { id = 4, name = "Breakfast" },
    new Categories { id = 5, name = "Drink" }
};

    public OrderDetailsPage(RestaurantTable table)
    {
        InitializeComponent();
        _table = table;
        lblTableInfo.Text = $"{table.table_number}. table ({table.capacity} customer)";
        LoadFoods();
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();
        LoadCart();
    }

    private async void LoadFoods()
    {
        _allFoods = await ApiService.Instance.GetFoodsAsync();
        CreateCategoryButtons();

        pickerFoods.ItemsSource = _allFoods;
        pickerFoods.ItemDisplayBinding = new Binding("name");
    }

    private Button CreateAllButton()
    {
        var btn = new Button
        {
            Text = "All",
            BackgroundColor = Colors.DarkGray,
            TextColor = Colors.White
        };

        btn.Clicked += (s, e) =>
        {
            ResetButton(btn);

            pickerFoods.SelectedItem = null;

            pickerFoods.ItemsSource = _allFoods;
        };

        return btn;
    }

    private void CreateCategoryButtons()
    {
        categoryBar.Children.Clear();

        int col = 0;

        categoryBar.Add(CreateAllButton(), col++, 0);

        foreach (var cat in _categories)
        {
            categoryBar.Add(CreateCategoryButton(cat.name, cat.id), col++, 0);
        }
    }

    private void ResetButton(Button btn)
    {
        if (_selectedButton != null)
        {
            _selectedButton.BackgroundColor = Colors.DarkGray;
            _selectedButton.TextColor = Colors.White;
        }

        btn.BackgroundColor = Color.FromArgb("#d4af37");
        btn.TextColor = Colors.Black;

        _selectedButton = btn;
    }

    private Button CreateCategoryButton(string name, int categoryId)
    {
        var btn = new Button
        {
            Text = name,
            BackgroundColor = Colors.DarkGray,
            TextColor = Colors.White
        };

        btn.Clicked += (s, e) =>
        {
            ResetButton(btn);

            pickerFoods.SelectedItem = null;

            pickerFoods.ItemsSource = _allFoods
                .Where(x => x.category_id == categoryId)
                .ToList();
        };

        return btn;
    }

    private async void OnCheckoutClicked(object sender, EventArgs e)
    {
        string method = await DisplayActionSheet("Payment", "Cancel", null, "cash", "card");
        if (method == "Cancel" || method == null) return;

        bool success = await ApiService.Instance.CheckoutAsync(_table.id, method);

        if (success)
        {
            await DisplayAlert("Success", "Checkout done", "OK");
            await Navigation.PopAsync();
        }
        else
        {
            await DisplayAlert("Error", "Checkout failed", "OK");
        }
    }

    public async void OnBackButtonClicked(object sender, EventArgs e)
        => await Navigation.PopAsync();

    public void OnDecreaseQty(object sender, EventArgs e)
    {
        if (_quantity > 1) _quantity--;
        lblQty.Text = _quantity.ToString();
    }

    public void OnIncreaseQty(object sender, EventArgs e)
    {
        _quantity++;
        lblQty.Text = _quantity.ToString();
    }

    private async void LoadCart()
    {
        var cart = await ApiService.Instance.GetCartAsync(_table.id);
        cartView.ItemsSource = cart;

        decimal total = 0;

        foreach (var item in cart)
            total += item.subtotal;

        lblTotalAmount.Text = $"Total: {total} Ft";
    }

    private async void OnAddItemClicked(object sender, EventArgs e)
    {
        var food = pickerFoods.SelectedItem as Food;
        if (food == null)
        {
            await DisplayAlert("Error", "Select food first", "OK");
            return;
        }

        bool success = await ApiService.Instance.AddItemToOrderAsync(_table.id, food.id, _quantity);

        if (success)
        {
            LoadCart();
            await DisplayAlert("Success", "Item added", "OK");
        }
        else
        {
            await DisplayAlert("Error", "Failed to add item", "OK");
        }
    }
}