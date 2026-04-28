
namespace FitsGood.Views;

public partial class FoodEditPage : ContentPage
{
    private Food _food;

    public FoodEditPage(Food food = null)
    {
        InitializeComponent();
        _food = food;
        if (_food != null) FillForm();
    }



    private async void OnSaveClicked(object sender, EventArgs e)
    {
        try
        {
            if (CategoryPicker.SelectedIndex == -1)
            {
                await DisplayAlert("Error", "Please select a category!", "OK");
                return;
            }

            double parse(string val) => double.TryParse(val, out double res) ? res : 0;

            var foodData = new
            {
                category_id = CategoryPicker.SelectedIndex + 1,
                name = NameEntry.Text ?? "No name",
                calories = parse(CalorieEntry.Text),
                protein = parse(ProteinEntry.Text),
                carbs = parse(CarbsEntry.Text),
                fat = parse(FatEntry.Text),
                price = parse(PriceEntry.Text)
            };

            bool success = await ApiService.Instance.SaveFoodAsync(foodData, _food?.id ?? 0);

            if (success)
            {
                await DisplayAlert("Success", "Food saved!", "OK");
                await Navigation.PopAsync();
            }
            else
            {
                await DisplayAlert("Error", "Something went wrong.", "OK");
            }
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", $"Error: {ex.Message}", "OK");
        }
    }

    private async void OnCancelClicked(object sender, EventArgs e)
    {
        await Navigation.PopAsync();
    }

    private void FillForm()
    {
        if (_food == null) return;

        NameEntry.Text = _food.name;
        PriceEntry.Text = _food.price.ToString();
        CalorieEntry.Text = _food.calories.ToString();
        ProteinEntry.Text = _food.protein.ToString();
        CarbsEntry.Text = _food.carbs.ToString();
        FatEntry.Text = _food.fat.ToString();
        CategoryPicker.SelectedIndex = _food.category_id - 1;
    }


}