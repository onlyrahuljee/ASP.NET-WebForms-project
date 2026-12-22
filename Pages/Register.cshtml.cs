using System;
using System.Collections.Generic;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace FIlms.Pages
{
    // Replaces Register.aspx / Register.aspx.cs.
    public class RegisterModel : PageModel
    {
        [BindProperty] public string TextBox1 { get; set; }
        [BindProperty] public string TextBox2 { get; set; }
        [BindProperty] public string TextBox3 { get; set; }
        [BindProperty] public string TextBox4 { get; set; }
        [BindProperty] public string TextBox5 { get; set; }
        [BindProperty] public string TextBox6 { get; set; }
        [BindProperty] public string TextBox7 { get; set; }
        [BindProperty] public string DropDownList1 { get; set; } = "0";
        // Replaces the Calendar control with an HTML date input.
        [BindProperty] public DateTime? BirthDate { get; set; }

        public Dictionary<string, string> Errors { get; } = new Dictionary<string, string>();

        public void OnGet()
        {
        }

        // Button1: "Регистрация" (the Web Forms button posted to ~/LogIn.aspx; its handler was empty)
        public IActionResult OnPost()
        {
            if (string.IsNullOrEmpty(TextBox1)) Errors["TextBox1"] = "Не сте въвели потребителско име";
            if (string.IsNullOrEmpty(TextBox2)) Errors["TextBox2"] = "Не сте въвели парола";
            if (string.IsNullOrEmpty(TextBox2)) Errors["TextBox3"] = "Не сте въвели парола";
            if (string.IsNullOrEmpty(TextBox4)) Errors["TextBox4"] = "Не сте въвели таен въпрос";
            if (string.IsNullOrEmpty(TextBox5))
            {
                Errors["TextBox5"] = "не сте въвели таен отговор";
                Errors["TextBox6"] = "не сте въвели име";
                Errors["TextBox7"] = "не сте въвели фамилия";
            }
            if (DropDownList1 == "0" || string.IsNullOrEmpty(DropDownList1)) Errors["DropDownList1"] = "не сте избрали пол";

            if (Errors.Count > 0)
            {
                ModelState.Clear();
                return Page();
            }
            return RedirectToPage("/LogIn");
        }
    }
}
