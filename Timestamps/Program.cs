using System.Globalization;

if (args.Length != 3 || args[0] != "-n")
{
    Console.WriteLine("Usage: timestamps -n <count> <file-path>");
    Environment.Exit(1);
}

if (!int.TryParse(args[1], out int count) || count <= 0)
{
    Console.WriteLine("Error: Count must be a positive integer.");
    Environment.Exit(1);
}

string filePath = args[2];

if (!File.Exists(filePath))
{
    Console.WriteLine($"Error: File '{filePath}' does not exist.");
    Environment.Exit(1);
}

try
{
    string[] lines = await File.ReadAllLinesAsync(filePath);
    var timestamps = new List<DateTime>();

    foreach (string line in lines)
    {
        if (DateTime.TryParseExact(line.Trim(), "yyyy-MM-ddTHH:mm:ss.fffZ",
            CultureInfo.InvariantCulture, DateTimeStyles.AssumeUniversal, out DateTime timestamp))
        {
            timestamps.Add(timestamp);
        }
    }

    var lastTimestamps = timestamps.TakeLast(count).ToList();
    DateTime now = DateTime.UtcNow;

    Console.WriteLine($"Last {Math.Min(count, lastTimestamps.Count)} timestamps:");
    foreach (var timestamp in lastTimestamps)
    {
        double minutesAgo = (now - timestamp).TotalMinutes;
        Console.WriteLine($"{timestamp:yyyy-MM-ddTHH:mm:ss.fffZ} ({minutesAgo:F1} minutes ago)");
    }
}
catch (Exception ex)
{
    Console.WriteLine($"Error: {ex.Message}");
    Environment.Exit(1);
}