3;
1+3;
1.0;
fun double(x) = x*2.0;
double(5.0);

fun min(x,y) = if x < y then x else y;
min(1,3);
min(3,1);

fun fact(x) = if x = 0 then 1 
else x*fact(x-1);

fun sum(n) = 
if n = 0 then 0 
else n + sum(n-1);
sum(8);

fun gcd(n,m) =
if n = m then n
else if m>n then gcd(m-n,n)
else
gcd(m,m-n);
gcd(3,6);

fun concatb(l1, l2) = l1@l2;
concatb([1.0,2.0],[1.0]);
fun concatb(l1, []) = l1
  |concatb(l1,l2) = l1@l2;

fun concatun(x,y) = if x=[] then y
else hd(x)::concatun(tl(x),y);

fun length(L) = if (L=nil) then 0 
else 1+length(tl(L));
length([1,2,3,4,5]);

fun length(nil) = 0
  |length(L) = 1+length(tl(L));
length([1,2,2]);

fun doubleall(L) = if (L=nil) then [] 
else (2*hd(L))::doubleall(tl(L));
doubleall([2,3,5]);

fun reverse(L) = if (L=nil) then nil 
else reverse( tl(L)) @[hd(L)] ;
reverse([0,1,2]);

fun filter_even(L) = if (L=nil) then [] 
else if hd(L) mod 2 = 0 then [hd(L)] @ filter_even(tl(L))
else filter_even(tl(L));
filter_even([1,2,3,4,5,6]);

fun sumlist(L) = if (L = nil) then 0 
else hd(L) + sumlist(tl(L));
sumlist([1,2,5]);

fun fact(0) = 1
  |fact(n) = n*(fact(n-1));
fact(5);

