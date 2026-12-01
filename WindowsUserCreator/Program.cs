using System;
using System.Diagnostics;

namespace WindowsUserCreator;

class Program
{
    static int Main(string[] args)
    {
        if (args.Length < 1)
        {
            Console.WriteLine("Uso: WindowsUserCreator.exe <NombreUsuario>");
            return 1;
        }

        string username = args[0];

        if (Environment.OSVersion.Platform == PlatformID.Win32NT ||
            Environment.OSVersion.Platform == PlatformID.Win32S ||
            Environment.OSVersion.Platform == PlatformID.Win32Windows)
        {
            try
            {
                var startInfo = new ProcessStartInfo
                {
                    FileName = "cmd.exe",
                    Arguments = $"/c net user {username} /add",
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                };

                using var process = Process.Start(startInfo);
                process.WaitForExit(10000);

                if (process.ExitCode == 0)
                {
                    Console.WriteLine($"Usuario {username} creado correctamente en Windows.");
                }
                else
                {
                    Console.WriteLine($"Error al crear el usuario: {process.StandardError.ReadToEnd()}");
                    return process.ExitCode;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Excepción: {ex.Message}");
                return 1;
            }
        }
        else if (Environment.OSVersion.Platform == PlatformID.Unix ||
                 Environment.OSVersion.Platform == PlatformID.MacOSX)
        {
            try
            {
                var startInfo = new ProcessStartInfo
                {
                    FileName = "bash",
                    Arguments = $"-c \"useradd -m -s /bin/bash {username}\"",
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                };

                using var process = Process.Start(startInfo);
                process.WaitForExit(10000);

                if (process.ExitCode == 0)
                {
                    Console.WriteLine($"Usuario {username} creado correctamente en Linux.");
                }
                else
                {
                    Console.WriteLine($"Error al crear el usuario: {process.StandardError.ReadToEnd()}");
                    return process.ExitCode;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Excepción: {ex.Message}");
                return 1;
            }
        }
        else
        {
            Console.WriteLine("Sistema operativo no soportado.");
            return 1;
        }

        return 0;
    }
}