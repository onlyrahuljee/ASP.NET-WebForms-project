using System.Collections.Generic;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace FIlms.Pages
{
    // Replaces LogIn.aspx / LogIn.aspx.cs. The Web Forms view state (control visibility) is carried in hidden fields.
    public class LogInModel : PageModel
    {
        [BindProperty] public string TextBox1 { get; set; }
        [BindProperty] public string TextBox2 { get; set; }
        [BindProperty] public string TextBox3 { get; set; }
        [BindProperty] public string TextBox5 { get; set; }

        // CheckBox1 (checked = recover the password by mobile phone)
        [BindProperty] public bool CheckBox1Checked { get; set; }
        [BindProperty] public bool CheckBox1Visible { get; set; }
        [BindProperty] public bool Panel2Visible { get; set; }
        [BindProperty] public bool Panel3Visible { get; set; }
        [BindProperty] public bool Label4Visible { get; set; }

        public Dictionary<string, string> Errors { get; } = new Dictionary<string, string>();

        public void OnGet()
        {
        }

        // Button1: "Вход" (only validates, as in the Web Forms page)
        public void OnPostLogin()
        {
            Validate();
        }

        // Button2: "Забравена парола"
        public void OnPostForgot()
        {
            Validate();
            if (CheckBox1Checked == false)
            {
                CheckBox1Visible = true;
                Panel2Visible = true;
            }
            else
            {
                CheckBox1Visible = true;
                Panel2Visible = false;
            }
        }

        // CheckBox1_CheckedChanged (AutoPostBack)
        public void OnPostToggle()
        {
            Validate();
            if (CheckBox1Checked)
            {
                Panel2Visible = false;
                Panel3Visible = true;
            }
            else
            {
                Panel2Visible = true;
                Panel3Visible = false;
            }
            Label4Visible = false;
        }

        // Button3 / Button4: "Виж парола"
        public void OnPostShowPassword()
        {
            Validate();
            Label4Visible = true;
        }

        private void Validate()
        {
            ModelState.Clear();
            if (string.IsNullOrEmpty(TextBox1)) Errors["TextBox1"] = "Не сте въвели потребителско име";
            if (string.IsNullOrEmpty(TextBox2)) Errors["TextBox2"] = "Не сте въвели парола";
            if (Panel2Visible && string.IsNullOrEmpty(TextBox3)) Errors["TextBox3"] = "Не сте въвели таен отговор";
            if (Panel3Visible)
            {
                if (string.IsNullOrEmpty(TextBox5)) Errors["TextBox5"] = "Не сте въвели мобилен телефон";
                else if (TextBox5.Length != 9) Errors["TextBox5Format"] = "Не сте въвели коректен мобилен телефон";
            }
        }
    }
}
