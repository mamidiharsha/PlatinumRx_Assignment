def remove_duplicates(s):
    unique = ""

    for char in s:
        if char not in unique:
            unique += char

    return unique



print(remove_duplicates("programming"))  