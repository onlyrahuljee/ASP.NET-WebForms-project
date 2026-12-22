# M-UPGRADE: webfodotnet

## Job

- Application: webfodotnet
- Component: webfodotnet
- Stack: .NET
- Build tool: MSBuild (built here with `dotnet build`)
- Current version: 4.6 (ASP.NET Web Forms, .NET Framework)
- Target version: 8 (net8.0, ASP.NET Core Razor Pages)

## Analysis summary

- totalIssues: 66
- criticalIssues: 3
- highIssues: 59
- mediumIssues: 4
- lowIssues: 0
- estimatedEffort: 80-160 hours (re-platform of an ASP.NET Web Forms application to ASP.NET Core)
- upgradeComplexity: Complex
- deprecatedApisFound: 0
- breakingChanges: 66
- compatibilityScore: 5
- projectType: dotnet-framework
- currentFramework: v4.6 (ASP.NET Web Forms, non-SDK project)
- targetFramework: net8.0
- packagesAnalyzed: 24

## Analysis issues

### issue-1 - Project targets .NET Framework 4.6

- Severity: critical
- Category: project-configuration
- File: FIlms.csproj (line 16)
- Description: TargetFrameworkVersion v4.6 is a .NET Framework target that the .NET 8 SDK cannot build for net8.0.
- Remediation: Convert FIlms.csproj to an SDK-style project (Microsoft.NET.Sdk.Web) and set net8.0 and remove TargetFrameworkVersion, TargetFrameworkProfile and the old MSBuild imports

### issue-2 - Web Forms project type GUIDs and Library output

- Severity: critical
- Category: project-configuration
- File: FIlms.csproj (line 11)
- Description: ProjectTypeGuids marks a classic ASP.NET Web Application (OutputType Library, IIS Express settings), a project type the .NET 8 SDK does not load.
- Remediation: Remove ProjectTypeGuids, ProductVersion, SchemaVersion, UseIISExpress and the other IIS Express properties and the WebProjectProperties block in ProjectExtensions, and use Microsoft.NET.Sdk.Web with OutputType Exe

### issue-3 - Import of Microsoft.WebApplication.targets

- Severity: high
- Category: project-configuration
- File: FIlms.csproj (line 517)
- Description: The project imports Visual Studio's WebApplications targets and Microsoft.CSharp.targets by path, which do not exist for the .NET 8 SDK build.
- Remediation: Delete the Import lines for Microsoft.Common.props, Microsoft.CSharp.targets and Microsoft.WebApplication.targets and the explicit Compile/Content item lists (SDK globbing replaces them)

### issue-4 - Reference to System.Data.Entity

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 50)
- Description: System.Data.Entity (EF 4 / ObjectContext in the .NET Framework) does not exist on .NET 8, so the reference fails to resolve.
- Remediation: Remove the reference and use the EntityFramework 6.x or Microsoft.EntityFrameworkCore package for data access

### issue-5 - Reference to System.Web

- Severity: critical
- Category: deprecated-api
- File: FIlms.csproj (line 55)
- Description: System.Web (HttpApplication, Page, HttpContext, HttpCookie, FormsAuthentication) does not exist on .NET 8; all code using it fails to compile.
- Remediation: Remove the reference and rewrite the code that uses System.Web types with ASP.NET Core (Microsoft.AspNetCore.Http.HttpContext, cookies, Razor Pages or MVC) and Microsoft.AspNetCore.Authentication.Cookies

### issue-6 - Reference to System.Web.Extensions

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 56)
- Description: System.Web.Extensions (ScriptManager, UpdatePanel, ASP.NET AJAX) does not exist on .NET 8.
- Remediation: Remove the reference and replace server-side AJAX controls with client-side JavaScript calls to ASP.NET Core endpoints

### issue-7 - Reference to System.Web.Services

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 59)
- Description: System.Web.Services (ASMX web services) does not exist on .NET 8.
- Remediation: Remove the reference and expose any web service as an ASP.NET Core Web API or CoreWCF endpoint

### issue-8 - Reference to System.EnterpriseServices

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 60)
- Description: System.EnterpriseServices (COM+) does not exist on .NET 8.
- Remediation: Remove the reference; nothing in the code uses it

### issue-9 - Reference to System.Web.DynamicData

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 61)
- Description: System.Web.DynamicData (ASP.NET Dynamic Data) does not exist on .NET 8.
- Remediation: Remove the reference; nothing in the code uses it

### issue-10 - Reference to System.Web.Entity

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 62)
- Description: System.Web.Entity (EntityDataSource for Web Forms) does not exist on .NET 8.
- Remediation: Remove the reference; nothing in the code uses it

### issue-11 - Reference to System.Web.ApplicationServices

- Severity: high
- Category: deprecated-api
- File: FIlms.csproj (line 63)
- Description: System.Web.ApplicationServices (Membership/Role/Profile services) does not exist on .NET 8.
- Remediation: Remove the reference and use ASP.NET Core Identity or cookie authentication

### issue-12 - Web.config compilation targetFramework 4.6

- Severity: medium
- Category: project-configuration
- File: Web.config (line 33)
- Description: system.web/compilation is read only by ASP.NET on .NET Framework; ASP.NET Core ignores Web.config compilation settings.
- Remediation: Remove the compilation element and the system.web section and move settings to appsettings.json and Program.cs

### issue-13 - Web.config httpRuntime targetFramework 4.5.2

- Severity: medium
- Category: project-configuration
- File: Web.config (line 34)
- Description: httpRuntime is not read by ASP.NET Core, so the 4.5.2 runtime behaviour switch has no meaning on .NET 8.
- Remediation: Remove the element and set request limits through Kestrel/IIS options in Program.cs

### issue-14 - Web.config pages controls and namespaces registration

- Severity: medium
- Category: project-configuration
- File: Web.config (line 35)
- Description: system.web/pages namespaces and control registrations (webopt, ajaxToolkit) apply to Web Forms markup, which ASP.NET Core does not have.
- Remediation: Remove the pages element together with the Web Forms markup and register tag helpers or view imports in _ViewImports.cshtml for the replacement views

### issue-15 - Forms authentication configured in Web.config

- Severity: high
- Category: security
- File: Web.config (line 44)
- Description: authentication mode=Forms is handled by System.Web FormsAuthenticationModule, which ASP.NET Core does not load, so login is not enforced.
- Remediation: Add AddAuthentication().AddCookie(o => { o.LoginPath = "/Account/Login"; o.ExpireTimeSpan = TimeSpan.FromMinutes(2880); }) and app.UseAuthentication() and app.UseAuthorization() in Program.cs

### issue-16 - ASP.NET Profile provider (System.Web.Providers)

- Severity: high
- Category: deprecated-api
- File: Web.config (line 47)
- Description: The profile section uses System.Web.Providers.DefaultProfileProvider, which has no .NET 8 build and ASP.NET Core has no profile system.
- Remediation: Remove the section and store profile data in application tables or ASP.NET Core Identity claims

### issue-17 - ASP.NET Membership provider (System.Web.Providers)

- Severity: high
- Category: deprecated-api
- File: Web.config (line 52)
- Description: The membership section uses System.Web.Providers.DefaultMembershipProvider, which ASP.NET Core does not support, so users and passwords stored in the aspnet_ tables cannot be used.
- Remediation: Remove the section and migrate to ASP.NET Core Identity, including a password hasher/user migration for existing rows

### issue-18 - ASP.NET Role provider (System.Web.Providers)

- Severity: high
- Category: deprecated-api
- File: Web.config (line 57)
- Description: The roleManager section uses System.Web.Providers.DefaultRoleProvider, which ASP.NET Core does not support.
- Remediation: Remove the section and use roles/policies of ASP.NET Core Identity

### issue-19 - Session state with System.Web.Providers provider

- Severity: high
- Category: deprecated-api
- File: Web.config (line 68)
- Description: sessionState with DefaultSessionStateProvider is a System.Web feature; ASP.NET Core sessions are configured with AddSession and do not read this section.
- Remediation: Remove the section and add builder.Services.AddDistributedMemoryCache() and AddSession() and app.UseSession() in Program.cs

### issue-20 - assemblyBinding redirects for DotNetOpenAuth

- Severity: medium
- Category: project-configuration
- File: Web.config (line 74)
- Description: Binding redirects (runtime/assemblyBinding) are not used by .NET 8 and refer to packages that are removed.
- Remediation: Remove the runtime section

### issue-21 - entityFramework configSection for EF 5

- Severity: high
- Category: package-references
- File: Web.config (line 9)
- Description: The EntityFrameworkSection of EntityFramework 5.0.0 Version=5.0.0.0 is a Web.config feature; .NET 8 does not read Web.config.
- Remediation: Remove the configSection and configure the DbContext in code (EF 6.5 DbConfiguration or EF Core AddDbContext)

### issue-22 - EF LocalDbConnectionFactory v11.0

- Severity: high
- Category: package-references
- File: Web.config (line 86)
- Description: The default connection factory points to LocalDB v11.0 via Web.config, which .NET 8 does not read, and the config uses EF 5 types.
- Remediation: Remove the entityFramework section and set the connection explicitly in code

### issue-23 - DefaultConnection LocalDB connection string for membership

- Severity: high
- Category: data-access
- File: Web.config (line 12)
- Description: The string uses (LocalDb)\v11.0 with AttachDBFilename=|DataDirectory| for the System.Web.Providers aspnet database, which is not available on .NET 8 and needs Encrypt settings when moved to Microsoft.Data.SqlClient.
- Remediation: Replace the EDMX model with EF Core code-first classes (scaffold with dotnet ef dbcontext scaffold) and use a plain SQL Server connection string with Encrypt=False in appsettings.json

### issue-25 - SQL Server connection string without Encrypt

- Severity: high
- Category: data-access
- File: Web.config (line 16)
- Description: On Microsoft.Data.SqlClient (used by EF Core 7+) a string without Encrypt connects with Encrypt=True and fails against a server with an untrusted certificate.
- Remediation: [internal details hidden] UseExceptionHandler

### issue-27 - Global derives from HttpApplication

- Severity: high
- Category: deprecated-api
- File: Global.asax.cs (line 12)
- Description: System.Web.HttpApplication does not exist on .NET 8, so the class fails to compile.
- Remediation: Delete the class and use WebApplication.CreateBuilder in Program.cs with the lifetime events replaced by IHostApplicationLifetime and UseExceptionHandler

### issue-28 - BundleConfig.RegisterBundles with System.Web.Optimization

- Severity: high
- Category: deprecated-api
- File: Global.asax.cs (line 17)
- Description: BundleTable and System.Web.Optimization do not exist on .NET 8.
- Remediation: Remove the call and bundle/minify static files with LibMan, WebOptimizer or a front-end build and reference them in layout files

### issue-29 - AuthConfig.RegisterOpenAuth (DotNetOpenAuth)

- Severity: high
- Category: deprecated-api
- File: Global.asax.cs (line 18)
- Description: RegisterOpenAuth uses Microsoft.AspNet.Membership.OpenAuth and DotNetOpenAuth, which have no .NET 8 build.
- Remediation: Remove the call and add external login with Microsoft.AspNetCore.Authentication.Google/Facebook/MicrosoftAccount via AddAuthentication().AddGoogle(options)

### issue-30 - RouteConfig.RegisterRoutes with System.Web.Routing RouteTable

- Severity: high
- Category: deprecated-api
- File: Global.asax.cs (line 19)
- Description: RouteTable.Routes (System.Web.Routing) does not exist on .NET 8.
- Remediation: Remove the call and map routes with app.MapRazorPages() or app.MapControllerRoute in Program.cs

### issue-31 - SiteMaster derives from System.Web.UI.MasterPage

- Severity: high
- Category: deprecated-api
- File: Site.Master.cs (line 11)
- Description: Web Forms MasterPage does not exist on .NET 8.
- Remediation: Replace Site.Master and Site.Master.cs with a Razor _Layout.cshtml

### issue-32 - Page.ViewStateUserKey anti-XSRF token

- Severity: high
- Category: deprecated-api
- File: Site.Master.cs (line 26)
- Description: Page.ViewStateUserKey and ViewState are Web Forms features that do not exist on .NET 8.
- Remediation: Remove the code and use ASP.NET Core antiforgery with builder.Services.AddAntiforgery() and [ValidateAntiForgeryToken] or AutoValidateAntiforgeryTokenAttribute

### issue-33 - System.Web.HttpCookie in anti-XSRF code

- Severity: high
- Category: deprecated-api
- File: Site.Master.cs (line 34)
- Description: System.Web.HttpCookie and Response.Cookies.Set do not exist on .NET 8 (ASP.NET Core uses CookieOptions).
- Remediation: Remove with the XSRF code, or write cookies with Response.Cookies.Append(name, value, new CookieOptions { HttpOnly = true })

### issue-34 - FormsAuthentication.RequireSSL

- Severity: high
- Category: deprecated-api
- File: Site.Master.cs (line 39)
- Description: System.Web.Security.FormsAuthentication does not exist on .NET 8.
- Remediation: Remove and set CookieSecurePolicy.Always in the cookie authentication options

### issue-35 - ViewState used for the XSRF token

- Severity: high
- Category: deprecated-api
- File: Site.Master.cs (line 54)
- Description: The ViewState dictionary of Web Forms does not exist on .NET 8.
- Remediation: Remove together with the XSRF code in Site.Master.cs and rely on ASP.NET Core antiforgery

### issue-36 - Site_Mobile derives from System.Web.UI.MasterPage

- Severity: high
- Category: deprecated-api
- File: Site.Mobile.Master.cs (line 10)
- Description: Web Forms MasterPage does not exist on .NET 8.
- Remediation: Delete Site.Mobile.Master and its code-behind and use responsive Razor layouts

### issue-37 - FriendlyUrls namespace used in ViewSwitcher

- Severity: high
- Category: deprecated-api
- File: ViewSwitcher.ascx.cs (line 8)
- Description: Microsoft.AspNet.FriendlyUrls has no .NET 8 build and its namespace does not exist.
- Remediation: Remove the using and the ViewSwitcher control; ASP.NET Core Razor Pages provides extension-less URLs

### issue-38 - ViewSwitcher derives from System.Web.UI.UserControl

- Severity: high
- Category: deprecated-api
- File: ViewSwitcher.ascx.cs (line 12)
- Description: Web Forms UserControl does not exist on .NET 8.
- Remediation: Delete ViewSwitcher.ascx and its code-behind or rewrite it as a Razor partial view or view component

### issue-39 - WebFormsFriendlyUrlResolver and HttpContextWrapper

- Severity: high
- Category: deprecated-api
- File: ViewSwitcher.ascx.cs (line 23)
- Description: WebFormsFriendlyUrlResolver.IsMobileView and HttpContextWrapper do not exist on .NET 8.
- Remediation: Remove with the control, or detect mobile through the User-Agent header of HttpContext.Request

### issue-40 - RouteTable.Routes lookup in ViewSwitcher

- Severity: high
- Category: deprecated-api
- File: ViewSwitcher.ascx.cs (line 31)
- Description: System.Web.Routing.RouteTable does not exist on .NET 8.
- Remediation: Remove with the ViewSwitcher control

### issue-41 - About page derives from System.Web.UI.Page

- Severity: high
- Category: deprecated-api
- File: About.aspx.cs (line 10)
- Description: Web Forms Page (About.aspx) does not exist on .NET 8.
- Remediation: Replace About.aspx and About.aspx.cs and About.aspx.designer.cs with a Razor Page or MVC view

### issue-42 - Contact page derives from System.Web.UI.Page

- Severity: high
- Category: deprecated-api
- File: Contact.aspx.cs (line 10)
- Description: Web Forms Page (Contact.aspx) does not exist on .NET 8.
- Remediation: Replace Contact.aspx and Contact.aspx.cs and Contact.aspx.designer.cs with a Razor Page or MVC view

### issue-43 - Default page derives from System.Web.UI.Page

- Severity: high
- Category: deprecated-api
- File: Default.aspx.cs (line 10)
- Description: Web Forms Page (Default.aspx) with Button1_Click and Response.Redirect does not exist on .NET 8.
- Remediation: Replace Default.aspx and Default.aspx.cs and Default.aspx.designer.cs with a Razor Page whose handler returns Redirect("https://moodle.unwe.bg")

### issue-44 - LogIn page derives from System.Web.UI.Page

- Severity: high
- Category: deprecated-api
- File: LogIn.aspx.cs (line 10)
- Description: Web Forms Page (LogIn.aspx) with server controls Panel, CheckBox, TextBox and postback events does not exist on .NET 8.
- Remediation: Replace LogIn.aspx and LogIn.aspx.cs and LogIn.aspx.designer.cs with a Razor Page and client-side toggling of panels

### issue-45 - Register page derives from System.Web.UI.Page

- Severity: high
- Category: deprecated-api
- File: Register.aspx.cs (line 10)
- Description: Web Forms Page (Register.aspx) with Calendar controls does not exist on .NET 8.
- Remediation: Replace Register.aspx and Register.aspx.cs and Register.aspx.designer.cs with a Razor Page using an HTML date input

### issue-46 - AjaxControlToolkit 16.1.1.0 needs System.Web

- Severity: high
- Category: package-references
- File: packages.config (line 3)
- Description: AjaxControlToolkit is a Web Forms control library built on System.Web with no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj and the ajaxToolkit tag registration in Web.config

### issue-47 - AspNet.ScriptManager.jQuery needs Web Forms

- Severity: high
- Category: package-references
- File: packages.config (line 4)
- Description: The package is a Web Forms ScriptManager helper with a net45 build only.
- Remediation: Remove the package and its Reference in FIlms.csproj and load jQuery with a script tag

### issue-48 - AspNet.ScriptManager.jQuery.UI.Combined needs Web Forms

- Severity: high
- Category: package-references
- File: packages.config (line 5)
- Description: The package is a Web Forms ScriptManager helper with a net45 build only.
- Remediation: Remove the package and its Reference in FIlms.csproj and load jQuery UI with a script tag

### issue-49 - DotNetOpenAuth.AspNet has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 6)
- Description: DotNetOpenAuth.AspNet 4.1.4 only has net40 builds and depends on System.Web.
- Remediation: Remove the package and its Reference in FIlms.csproj and add Microsoft.AspNetCore.Authentication.* external providers

### issue-50 - DotNetOpenAuth.Core has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 7)
- Description: DotNetOpenAuth.Core 4.1.4 only has net40 builds.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-51 - DotNetOpenAuth.OAuth.Consumer has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 8)
- Description: DotNetOpenAuth.OAuth.Consumer 4.1.4 only has net40 builds.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-52 - DotNetOpenAuth.OAuth.Core has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 9)
- Description: DotNetOpenAuth.OAuth.Core 4.1.4 only has net40 builds.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-53 - DotNetOpenAuth.OpenId.Core has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 10)
- Description: DotNetOpenAuth.OpenId.Core 4.1.4 only has net40 builds.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-54 - DotNetOpenAuth.OpenId.RelyingParty has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 11)
- Description: DotNetOpenAuth.OpenId.RelyingParty 4.1.4 only has net40 builds.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-55 - EntityFramework 5.0.0 has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 12)
- Description: EntityFramework 5.0.0 contains only net40 and net45 assemblies and does not run on .NET 8 (EF 6.3 and later add .NET Core support).
- Remediation: Move to EntityFramework 6.5.x (smallest step that supports net8.0) and its Reference in FIlms.csproj to a PackageReference, or migrate to Microsoft.EntityFrameworkCore.SqlServer 8.0.x and replace the EDMX model

### issue-56 - Microsoft.AspNet.FriendlyUrls has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 15)
- Description: Microsoft.AspNet.FriendlyUrls 1.0.0 depends on System.Web and has no .NET 8 build.
- Remediation: Remove the package and use Razor Pages routing

### issue-57 - Microsoft.AspNet.FriendlyUrls.Core has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 16)
- Description: Microsoft.AspNet.FriendlyUrls.Core 1.0.0 depends on System.Web and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-58 - Microsoft.AspNet.Membership.OpenAuth has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 17)
- Description: Microsoft.AspNet.Membership.OpenAuth 1.0.1 depends on System.Web and DotNetOpenAuth and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj and use ASP.NET Core external authentication

### issue-59 - Microsoft.AspNet.Providers.Core has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 18)
- Description: Microsoft.AspNet.Providers.Core 1.2 (System.Web.Providers) depends on System.Web and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj and use ASP.NET Core Identity

### issue-60 - Microsoft.AspNet.Providers.LocalDB has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 19)
- Description: Microsoft.AspNet.Providers.LocalDB 1.1 configures System.Web.Providers for LocalDB and has no .NET 8 build.
- Remediation: Remove the package

### issue-61 - Microsoft.AspNet.ScriptManager.MSAjax has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 20)
- Description: Microsoft.AspNet.ScriptManager.MSAjax 4.5.6 registers Web Forms ScriptManager scripts and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-62 - Microsoft.AspNet.ScriptManager.WebForms has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 21)
- Description: Microsoft.AspNet.ScriptManager.WebForms 4.5.6 registers Web Forms ScriptManager scripts and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-63 - Microsoft.AspNet.Web.Optimization has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 22)
- Description: Microsoft.AspNet.Web.Optimization 1.0.0 (System.Web.Optimization) depends on System.Web and has no .NET 8 build.
- Remediation: Remove the package and its Reference in FIlms.csproj and replace bundling with WebOptimizer or a front-end build

### issue-64 - Microsoft.AspNet.Web.Optimization.WebForms has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 23)
- Description: Microsoft.AspNet.Web.Optimization.WebForms 1.0.0 is a Web Forms control library with a net45 build only.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-65 - Microsoft.Web.Infrastructure is .NET Framework only

- Severity: high
- Category: package-references
- File: packages.config (line 24)
- Description: Microsoft.Web.Infrastructure 1.0.0.0 supports System.Web module registration and has a net40 build only.
- Remediation: Remove the package and its Reference in FIlms.csproj

### issue-66 - WebGrease 1.1.0 has no .NET 8 build

- Severity: high
- Category: package-references
- File: packages.config (line 26)
- Description: WebGrease 1.1.0 and Antlr3.Runtime are net40 assemblies used only by System.Web.Optimization.
- Remediation: Remove the package and the WebGrease and Antlr3.Runtime References in FIlms.csproj

## Dependencies

- Incompatible: none listed
- Upgradeable:
  - jQuery 1.8.2
  - jQuery.UI.Combined 1.8.24
  - Modernizr 2.6.2
- Build-tool analysis: old non-SDK MSBuild project (ToolsVersion 12.0, Microsoft.WebApplication.targets, packages.config); it is now an SDK-style project with no package references.

## Transformation summary

- updatesCompleted: 17
- updatesFailed: 5
- filesModified: 54
- successRate: 77
- description: Re-platformed the ASP.NET Web Forms (.NET Framework 4.6) project to an SDK-style Microsoft.NET.Sdk.Web net8.0 project: Web.config, Global.asax, Site.Master and the About, Contact, Default, LogIn and Register pages became Program.cs, appsettings.json, a Razor layout and Razor Pages, and all Web Forms, DotNetOpenAuth, Providers and EF 5 packages were removed. The solution builds on the .NET 8 SDK; the application was not started, there are no tests, and the data model, Account/Administrator pages and static folders are not in the repository.

## Changes made

### Convert FIlms.csproj to SDK-style Microsoft.NET.Sdk.Web targeting net8.0

- File: FIlms.csproj (Line 1)
- Severity: Critical
- Category: project-configuration
- Impact: The project now loads and builds with the .NET 8 SDK; the IIS Express/Web Forms project flavour, old MSBuild imports and explicit Compile/Content lists are gone.
- Issues: issue-1, issue-2, issue-3
- Original: `<TargetFrameworkVersion>v4.6</TargetFrameworkVersion> + ProjectTypeGuids {349c5851-65df-11da-9384-00065b846f21} + OutputType Library + Import Microsoft.WebApplication.targets`
- Fixed: `<Project Sdk="Microsoft.NET.Sdk.Web"><PropertyGroup><TargetFramework>net8.0</TargetFramework><RootNamespace>FIlms</RootNamespace><AssemblyName>FIlms</AssemblyName></PropertyGroup></Project>`

### Remove System.* and package assembly references

- File: FIlms.csproj (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: System.Data.Entity, System.Web, System.Web.Extensions, System.Web.Services, System.EnterpriseServices, System.Web.DynamicData, System.Web.Entity and System.Web.ApplicationServices do not exist on .NET 8; the code that used System.Web was rewritten for ASP.NET Core.
- Issues: issue-4, issue-5, issue-6, issue-7, issue-8, issue-9, issue-10, issue-11
- Original: `<Reference Include="System.Web" /> and seven more System.* references`
- Fixed: `(references removed; the ASP.NET Core shared framework is implicit)`

### Replace Web.config with Program.cs and appsettings.json

- File: Program.cs (Line 1)
- Severity: Medium
- Category: project-configuration
- Impact: The compilation, httpRuntime, pages, assemblyBinding and entityFramework sections are not read by ASP.NET Core; Web.config, Web.Debug.config and Web.Release.config were removed and hosting is configured in Program.cs.
- Issues: issue-12, issue-13, issue-14, issue-20, issue-21, issue-22
- Original: `<compilation debug="true" targetFramework="4.6" /> <httpRuntime targetFramework="4.5.2" /> <pages> section, <assemblyBinding> section, <entityFramework> section`
- Fixed: `var builder = WebApplication.CreateBuilder(args); builder.Services.AddRazorPages(options => { ... }); app.MapRazorPages();`

### Forms authentication replaced by cookie authentication

- File: Program.cs (Line 21)
- Severity: High
- Category: security
- Impact: Same login path and 2880-minute lifetime as the Forms configuration, now enforced by ASP.NET Core middleware.
- Issues: issue-15
- Original: `<authentication mode="Forms"><forms loginUrl="~/Account/Login" timeout="2880" defaultUrl="~/" />`
- Fixed: `AddAuthentication("Cookies").AddCookie("Cookies", o => { o.LoginPath = "/Account/Login"; o.ExpireTimeSpan = TimeSpan.FromMinutes(2880); }); app.UseAuthentication(); app.UseAuthorization();`

### Session state moved to ASP.NET Core session

- File: Program.cs (Line 32)
- Severity: High
- Category: deprecated-api
- Impact: The System.Web.Providers session section was replaced by the in-memory distributed cache and the session middleware.
- Issues: issue-19
- Original: `<sessionState mode="InProc" customProvider="DefaultSessionProvider">`
- Fixed: `builder.Services.AddDistributedMemoryCache(); builder.Services.AddSession(); app.UseSession();`

### SQL Server connection string moved to appsettings.json with Encrypt=False

- File: appsettings.json (Line 3)
- Severity: High
- Category: data-access
- Impact: Microsoft.Data.SqlClient encrypts by default and rejects an untrusted server certificate; Encrypt=False keeps the old unencrypted behaviour. No code in this repository reads the entry yet.
- Issues: issue-25
- Original: `<add name="filmsConnectionString" connectionString="Data Source=...;Initial Catalog=films;Integrated Security=True;MultipleActiveResultSets=True;Application Name=EntityFramework" />`
- Fixed: `"filmsConnectionString": "Data Source=...;Initial Catalog=films;Integrated Security=True;MultipleActiveResultSets=True;Application Name=EntityFramework;Encrypt=False"`

### Global.asax replaced by Program.cs; bundling, OpenAuth and route registration removed

- File: Program.cs (Line 9)
- Severity: High
- Category: deprecated-api
- Impact: Global : HttpApplication and the BundleConfig/AuthConfig/RouteConfig calls are replaced by endpoint routing (the old *.aspx addresses and / still map to the pages), static files and cookie authentication. Application_End and Application_Error were empty. No external-login provider was added (the code present used none).
- Issues: issue-27, issue-28, issue-29, issue-30
- Original: `public class Global : HttpApplication { BundleConfig.RegisterBundles(BundleTable.Bundles); AuthConfig.RegisterOpenAuth(); RouteConfig.RegisterRoutes(RouteTable.Routes); }`
- Fixed: `options.Conventions.AddPageRoute("/Default", "Default.aspx"); app.UseStaticFiles(); app.MapRazorPages();`

### Site.Master replaced by Razor layout _Layout.cshtml

- File: Pages/Shared/_Layout.cshtml (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Same header, menu, login links and footer as Site.Master; the anti-XSRF ViewState code is replaced by the built-in ASP.NET Core antiforgery that Razor Pages forms apply automatically; Log off is a POST form to Pages/Account/LogOff.
- Issues: issue-31, issue-32, issue-33, issue-34, issue-35
- Original: `public partial class SiteMaster : MasterPage { Page.ViewStateUserKey = _antiXsrfTokenValue; new HttpCookie(AntiXsrfTokenKey); FormsAuthentication.RequireSSL; ViewState[AntiXsrfTokenKey] }`
- Fixed: `@RenderBody() and @await RenderSectionAsync("FeaturedContent", required: false); <form method="post" asp-page="/Account/LogOff">`

### Remove mobile master page and ViewSwitcher user control

- File: Pages/Shared/_Layout.cshtml (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Site.Mobile.Master and ViewSwitcher.ascx (FriendlyUrls mobile view switching) have no .NET 8 equivalent; the single Razor layout has the responsive viewport meta tag.
- Issues: issue-36, issue-37, issue-38, issue-39, issue-40
- Original: `public partial class ViewSwitcher : UserControl { WebFormsFriendlyUrlResolver.IsMobileView(new HttpContextWrapper(Context)); RouteTable.Routes[switchViewRouteName]; }`
- Fixed: `(files deleted; Razor Pages provides extension-less URLs)`

### About page ported to Razor Page

- File: Pages/About.cshtml (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Same markup, served at /About and /About.aspx.
- Issues: issue-41
- Original: `public partial class About : Page`
- Fixed: `@page "/About" with public class AboutModel : PageModel`

### Contact page ported to Razor Page

- File: Pages/Contact.cshtml (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Same markup, served at /Contact and /Contact.aspx.
- Issues: issue-42
- Original: `public partial class Contact : Page`
- Fixed: `@page "/Contact" with public class ContactModel : PageModel`

### Default page ported to Razor Page

- File: Pages/Default.cshtml.cs (Line 14)
- Severity: High
- Category: deprecated-api
- Impact: Same markup; the button posts and redirects to the same Moodle address. Served at /, /Default and /Default.aspx.
- Issues: issue-43
- Original: `Response.Redirect("https://moodle.unwe.bg");`
- Fixed: `return Redirect("https://moodle.unwe.bg");`

### LogIn page ported to Razor Page

- File: Pages/LogIn.cshtml.cs (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Panel/CheckBox/TextBox server controls became HTML with the same texts; the panel visibility that lived in view state is carried in hidden fields and the handlers OnPostForgot, OnPostToggle and OnPostShowPassword keep the original logic. Required-field and 9-character phone checks run on the server.
- Issues: issue-44
- Original: `public partial class LogIn : System.Web.UI.Page { protected void Button2_Click(object sender, EventArgs e) { Panel2.Visible = true; } }`
- Fixed: `public class LogInModel : PageModel { public void OnPostForgot() { Panel2Visible = true; } }`

### Register page ported to Razor Page

- File: Pages/Register.cshtml.cs (Line 1)
- Severity: High
- Category: deprecated-api
- Impact: Same fields, texts and checks; the Calendar control became an HTML date input; a valid form goes on to /LogIn as the PostBackUrl did.
- Issues: issue-45
- Original: `public partial class Register : System.Web.UI.Page; <asp:Calendar ID="Calendar1" />`
- Fixed: `public class RegisterModel : PageModel; <input type="date" asp-for="BirthDate" />`

### Remove Web Forms, DotNetOpenAuth, Providers, EF 5 and bundling packages

- File: packages.config (Line 1)
- Severity: High
- Category: package-references
- Impact: None of these packages has a .NET 8 build; packages.config, repositories.config and Bundle.config were removed. The new project has no package references: everything it uses is in the ASP.NET Core shared framework.
- Issues: issue-46, issue-47, issue-48, issue-49, issue-50, issue-51, issue-52, issue-53, issue-54, issue-56, issue-57, issue-58, issue-59, issue-60, issue-61, issue-62, issue-63, issue-64, issue-65, issue-66
- Original: `<package id="AjaxControlToolkit" version="16.1.1.0" /> and 22 more package entries`
- Fixed: `(file deleted; no PackageReference needed)`

### Solution points at the project file that exists

- File: FIlms.sln (Line 6)
- Severity: Low
- Category: project-configuration
- Impact: The solution named FIlms\FIlms.csproj, a path that is not in the repository, so it could not load; it now names FIlms.csproj and the SDK-style C# project type.
- Issues: none
- Original: `Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "FIlms", "FIlms\FIlms.csproj"`
- Fixed: `Project("{9A19103F-16F7-4668-BE54-9A1E7A4F7556}") = "FIlms", "FIlms.csproj"`

### Move favicon.ico to wwwroot

- File: wwwroot/favicon.ico (Line 1)
- Severity: Low
- Category: project-configuration
- Impact: ASP.NET Core serves static files from wwwroot; the layout links /favicon.ico as before.
- Issues: none
- Original: `favicon.ico (project root)`
- Fixed: `wwwroot/favicon.ico`

## Changes not made

### Not done: Entity Framework data model (EF 5 / EDMX) not migrated

- File: Web.config (Line 12)
- Severity: High
- Category: data-access
- Reason: The EDMX model and its generated classes (Models\FilmsData.edmx, Actor.cs, Film.cs and others) listed in the old FIlms.csproj are not in the repository (the folders Models, Account, AdministratorPages, App_Start and Properties are absent), and the films database is not reachable here, so no EF 6.5 or EF Core model could be scaffolded. The EntityFramework 5.0.0 package was removed because no code present uses it. Not run here: any data access.
- Suggested approach: Recover Models from FIlms.rar, then add Microsoft.EntityFrameworkCore.SqlServer 8.0.x and scaffold the model with dotnet ef dbcontext scaffold using the filmsConnectionString entry in appsettings.json.
- Issues: issue-23, issue-55

### Not done: Membership, Role and Profile providers not replaced by ASP.NET Core Identity

- File: Web.config (Line 47)
- Severity: High
- Category: deprecated-api
- Reason: The profile, membership and roleManager sections were removed with Web.config, but no ASP.NET Core Identity was added and the aspnet_ user tables were not migrated: the code present (LogIn, Register) never called the providers, the Account pages that would are not in the repository, and the DefaultConnection LocalDB database is not available here.
- Suggested approach: Add ASP.NET Core Identity (or own user tables) when the Account pages are recovered, with a password-hash migration for existing aspnet_ rows, and sign users in through the cookie authentication already registered.
- Issues: issue-16, issue-17, issue-18

### Not done: static content folders not in the repository

- File: wwwroot (Line 1)
- Severity: Medium
- Category: project-configuration
- Reason: The old project listed Content\Site.css, Scripts (jQuery 1.8.2, jQuery UI 1.8.24, Modernizr 2.6.2) and Images, but these folders are not in the repository, so the layout's links to /Content/Site.css, /Scripts/... and /Images/web_site (1).png will return 404 until they are copied into wwwroot. Not run here: the site was not started.
- Suggested approach: Copy Content, Scripts (without Scripts\WebForms) and Images from FIlms.rar into wwwroot, or restore them with LibMan.
- Issues: none

### Not needed: jQuery 1.8.2, jQuery.UI.Combined 1.8.24 and Modernizr 2.6.2 left at their versions

- File: Scripts (Line 1)
- Severity: Low
- Category: package-references
- Reason: Not needed: these are static script files, not references of the SDK-style project; they build on net8.0 and no skill names a run-time break for them.
- Suggested approach: Update them through LibMan or a front-end build when desired.
- Issues: none

### Not done: Account pages, AdministratorPages, Models and App_Start listed in the old project file are absent

- File: FIlms.csproj (Line 1)
- Severity: Medium
- Category: project-configuration
- Reason: The files the old project listed under Account, AdministratorPages, Models, App_Start and Properties are not in the repository, so they could not be ported or compiled. Not built or tested here.
- Suggested approach: Extract them from FIlms.rar and port each page to Razor Pages in the same way.
- Issues: none

## Files changed

- Modified: FIlms.csproj, FIlms.sln, M-UPGRADE.md (new)
- Added: Program.cs, appsettings.json, wwwroot/favicon.ico (moved from favicon.ico), Pages/_ViewImports.cshtml, Pages/_ViewStart.cshtml, Pages/Shared/_Layout.cshtml, Pages/Account/LogOff.cshtml(.cs), Pages/About.cshtml(.cs), Pages/Contact.cshtml(.cs), Pages/Default.cshtml(.cs), Pages/LogIn.cshtml(.cs), Pages/Register.cshtml(.cs)
- Deleted: About, Contact, Default, LogIn, Register (.aspx, .aspx.cs, .aspx.designer.cs), Site.Master, Site.Mobile.Master, ViewSwitcher.ascx (each with .cs and .designer.cs), Global.asax, Global.asax.cs, Web.config, Web.Debug.config, Web.Release.config, Bundle.config, packages.config, repositories.config, favicon.ico (moved)

## Build, tests and target

- `dotnet build FIlms.sln` compiled with 0 warnings and 0 errors (Razor views included). bin/ and obj/ were removed afterwards.
- Nothing was left out of the compile.
- Tests: the repository has no test project, so none were run.
- Target check: FIlms.csproj names net8.0; no Dockerfile, CI file or global.json exists.
- Not run here: the application was not started; the data model, Account and AdministratorPages files named by the old project file are not in the repository; the static folders (Content, Scripts, Images) are not in the repository.

## After the upgrade

- System.Web Web Forms was replaced by ASP.NET Core Razor Pages (Microsoft.NET.Sdk.Web); Forms authentication by cookie authentication (AddAuthentication().AddCookie); ViewState anti-XSRF by the built-in antiforgery; Web.config by Program.cs and appsettings.json; the Calendar control by an HTML date input.
- Copy the Content, Scripts and Images folders into wwwroot (they are not in the repository); the layout expects /Content/Site.css, /Scripts/modernizr-2.6.2.js, /Scripts/jquery-1.8.2.min.js and /Scripts/jquery-ui-1.8.24.min.js.
- The connection string in appsettings.json has Encrypt=False to keep the old unencrypted behaviour of the SQL client; switch to encryption with a server certificate the host trusts when the server has one. It also uses Integrated Security, which needs a Windows host.
- Recover the missing Models, Account and AdministratorPages files from FIlms.rar, scaffold an EF Core 8 model and add ASP.NET Core Identity before using login, registration and data pages; the LogIn page still only validates input, as before.
- Hosting: the old IIS Express and Web.config setup is gone; run with Kestrel or IIS using the ASP.NET Core Module (a web.config is generated on publish).
