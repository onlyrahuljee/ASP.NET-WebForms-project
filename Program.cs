using System;
using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

var builder = WebApplication.CreateBuilder(args);

// Replaces Global.asax / RouteConfig: the old *.aspx addresses stay reachable next to the extension-less ones.
builder.Services.AddRazorPages(options =>
{
    options.Conventions.AddPageRoute("/Default", "");
    options.Conventions.AddPageRoute("/Default", "Default.aspx");
    options.Conventions.AddPageRoute("/About", "About.aspx");
    options.Conventions.AddPageRoute("/Contact", "Contact.aspx");
    options.Conventions.AddPageRoute("/LogIn", "LogIn.aspx");
    options.Conventions.AddPageRoute("/Register", "Register.aspx");
});

// Replaces <authentication mode="Forms"> (loginUrl ~/Account/Login, timeout 2880 minutes).
builder.Services.AddAuthentication("Cookies")
    .AddCookie("Cookies", options =>
    {
        options.LoginPath = "/Account/Login";
        options.ExpireTimeSpan = TimeSpan.FromMinutes(2880);
    });
builder.Services.AddAuthorization();

// Replaces <sessionState mode="InProc">.
builder.Services.AddDistributedMemoryCache();
builder.Services.AddSession();

var app = builder.Build();

app.UseStaticFiles();
app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();
app.UseSession();
app.MapRazorPages();

app.Run();
