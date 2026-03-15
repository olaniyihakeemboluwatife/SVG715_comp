program distance
implicit none
real :: x1,y1,x2,y2,d

print *, "Enter x1 y1:"
read *, x1,y1

print *, "Enter x2 y2:"
read *, x2,y2

d = sqrt((x2-x1)**2 + (y2-y1)**2)

print *, "Distance =", d

end program distance