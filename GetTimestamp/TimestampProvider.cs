namespace GetTimestamp;

public static class TimestampProvider
{
    public static string GetCurrentTimestamp()
    {
        return DateTime.UtcNow.ToString("yyyy-MM-ddTHH:mm:ss.fffZ");
    }
}