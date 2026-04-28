using Microsoft.Extensions.DependencyInjection;
using FitsGood.Views;


namespace FitsGood
{
    public partial class App : Application
    {
        public App()
        {
            InitializeComponent();
            MainPage = new NavigationPage(new Views.LoginPage());
        }
    }
}