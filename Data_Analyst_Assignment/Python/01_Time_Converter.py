def format_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60

    result = ""

    if hours > 0:
        result += str(hours) + (" hr" if hours == 1 else " hrs")

    if minutes > 0:
        if result:
            result += " "
        result += str(minutes) + " minutes"

    return result


# Examples
print(format_minutes(130))  # 2 hrs 10 minutes
print(format_minutes(110))  # 1 hr 50 minutes