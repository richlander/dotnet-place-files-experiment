using GetTimestamp;

if (args.Length != 1)
{
    Console.WriteLine("Usage: timestamper <file-path>");
    Environment.Exit(1);
}

string filePath = args[0];

if (!File.Exists(filePath))
{
    Console.WriteLine($"Error: File '{filePath}' does not exist.");
    Environment.Exit(1);
}

try
{
    string timestamp = TimestampProvider.GetCurrentTimestamp();
    await File.AppendAllTextAsync(filePath, $"\n{timestamp}");
    Console.WriteLine($"Added timestamp {timestamp} to {filePath}");
}
catch (Exception ex)
{
    Console.WriteLine($"Error: {ex.Message}");
    Environment.Exit(1);
}