#progettare un algoritmo efficiente che, dato un array ordinato A[1:n] di n interi e un intero x, trova, 
#se esistono due indici i < j, tale che A[i]+A[j] = x


    



def trovaIndici(A, x):

    i, j = 0, len(A)-1


    while i < j: 
        if A[i]+A[j]== x: 
            return i, j

        if A[i]+A[j]< x: 
            i+=1

        else: 
            j-=1

    else:
        return -1, -1
        

                



A = [1, 2, 3, 4, 5, 6, 7, 8, 9]
print(trovaIndici(A, 8))