using System.Threading.Tasks;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace FIlms.Pages.Account
{
    // Replaces <asp:LoginStatus LogoutAction="Redirect" LogoutPageUrl="~/" />.
    public class LogOffModel : PageModel
    {
        public IActionResult OnGet()
        {
            return Redirect("~/");
        }

        public async Task<IActionResult> OnPostAsync()
        {
            await HttpContext.SignOutAsync("Cookies");
            return Redirect("~/");
        }
    }
}
