using System;
using System.IO;
using System.Windows;

namespace PS2CoopLauncher
{
    public static class Program
    {
        [STAThread]
        public static int Main(string[] args)
        {
            AppDomain.CurrentDomain.UnhandledException += (s, e) => Log.Error("Unhandled", e.ExceptionObject as Exception);
            try
            {
                string self = Environment.ProcessPath;

                // 1) we are a donor stub (our exe sits where a donor game's exe used to be)
                if (File.Exists(Donor.SidecarPath(self)))
                {
                    var spec = StubMode.ReadSpec(self);
                    if (spec != null && spec.WaitForPlayers > 0)
                    {
                        // remote friends' pads only exist once they have joined, so wait here (inside the Steam session) before the game starts
                        if (spec.StartFirst != null) foreach (var x in spec.StartFirst) Helpers.StartIfNotRunning(x);
                        if (!string.IsNullOrEmpty(spec.Ds4Exe) && !Ds4.IsRunning()) Ds4.Launch(spec.Ds4Exe);
                        var waitApp = new Application();
                        waitApp.Run(new WaitWindow(spec.WaitForPlayers));
                    }
                    return StubMode.Run(self);
                }

                // 2) elevated helper calls
                if (args.Length >= 3 && args[0] == "--elevated-swap") return Donor.ElevatedSwap(args[1], args[2]);
                if (args.Length >= 2 && args[0] == "--elevated-restore") return Donor.ElevatedRestore(args[1]);

                // 3) normal launcher window
                // software rendering: stops the Steam overlay from hooking our window's Direct3D (a common WPF + overlay crash)
                System.Windows.Media.RenderOptions.ProcessRenderMode = System.Windows.Interop.RenderMode.SoftwareOnly;
                var app = new Application();
                app.DispatcherUnhandledException += (s, e) =>
                {
                    Log.Error("UI", e.Exception);
                    e.Handled = true;
                    MessageBox.Show("Something went wrong, but the launcher kept running.\n\n" + e.Exception.Message + "\n\nDetails: " + Log.CrashLogPath, "PS2CoopLauncher");
                };
                return app.Run(new MainWindow());
            }
            catch (Exception ex)
            {
                Log.Error("Main", ex);
                Native.Msg("PS2CoopLauncher crashed:\n" + ex.Message + "\n\nSee " + Log.CrashLogPath, "PS2CoopLauncher");
                return 1;
            }
        }
    }
}
