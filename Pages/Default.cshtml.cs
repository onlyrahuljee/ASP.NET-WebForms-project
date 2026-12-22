using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace FIlms.Pages
{
    public class DefaultModel : PageModel
    {
        public void OnGet()
        {
        }

        public IActionResult OnPost()
        {
            return Redirect("https://moodle.unwe.bg");
        }
    }
}
