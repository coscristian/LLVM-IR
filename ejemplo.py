def suma(n):
    arr = array(n)   
    i = 0
    while i < n:
        arr[i] = i + 1
        i = i + 1
    s = 0
    for j in range(0, n, 1):
        s = s + arr[j]
    print(s)
    return s


def main():
    return suma(5)  
