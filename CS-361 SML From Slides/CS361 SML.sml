(* Basic Expressions and Types *)
3;
1+3;
1.0;
Math.sqrt(4.0);
true;
false;
not(true);
true andalso false;
true orelse false;
"strings";
val three = 3;
val five = 2 + 3;
three + five;

(* Basic Functions *)
fun double(x) = x*2;
double(5);

fun max(x, y, z) = if ((x>y) andalso (x>z)) then x
else if y>z then y
else z;
max(3,2,2);
max(1,4,1);
max(2,3,5);

fun min(x,y) = if x < y then x else y;
min(1,3);
min(3,1);

(* Recursive Functions *)
fun fact(x) = if x = 0 then 1 
else x*fact(x-1);

fun sum(n) = 
if n = 0 then 0 
else n + sum(n-1);
sum(8);

fun gcd(n,m) =
if n = m then n
else if m > n then gcd(n,m-n)
else gcd(n-m,m);
gcd(3,6);

(* Tuples *)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");
#1(t1);
#2(t2);
#3(t3);

(* Lists *)
[1,2,3];
[true,false,true];
[[1],[2],[3]];
[];
nil;
hd[1,2,3];
tl[1,2,3];
5::[];
5::[1,2];
[5]@[1,2];
[1] = [1];
[1] = [1,2];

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

(* Additional Functions *)
fun filter_even(L) = if (L=nil) then [] 
else if hd(L) mod 2 = 0 then [hd(L)] @ filter_even(tl(L))
else filter_even(tl(L));
filter_even([1,2,3,4,5,6]);

fun sumlist(L) = if (L = nil) then 0 
else hd(L) + sumlist(tl(L));
sumlist([1,2,5]);

(* Equality Operators *)
[1,2] <> [1,2,3];
5 <> 5;

(* Pattern Matching *)
fun reversepat(nil) = nil
  | reversepat(L::ls) = reversepat(ls)@[L];
reversepat([1,2,3]);

fun fact(0) = 1
  |fact(n) = n*(fact(n-1));
fact(5);

(* Higher Order Functions *)
fun apply(f,L) = 
if L = [] then []
else f(hd(L))::apply(f,tl(L));
apply(double, [1,2]);

map double [1,2];

(* Curried Functions *)
fun exp(x,0) = 1
  | exp(x,y) = x*exp(x,y-1);
exp(2,2);
exp(2,5);

(* Datatypes *)
datatype Nat = Zero | Suc of Nat;
val n0 = Zero;
val n1 = Suc(Zero);
val n2 = Suc(Suc(Zero));
val n3 = Suc(Suc(Suc(Zero)));

fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);
plus n3 n3;

fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;
times n1 n2;
times n0 n2;
times n2 n2;

fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;
natint n0;
natint n3;

fun intnat 0 = Zero 
  | intnat n = Suc(intnat(n-1));
intnat(3);
intnat(0);

(* Binary Trees *)
datatype 'a BinaryTree =
btempty
|bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,bt(3,btempty,bt(7,bt(6,bt(5,btempty,btempty),btempty),bt(8,btempty,btempty))));

val Tree1 = bt(1,btempty,btempty);

fun lookup(btempty,_) = false
  | lookup(bt(root:int, left, right), x:int) = if x = root then true
else if x <= root then lookup(left, x)
else lookup(right,x);

lookup(Tree,6);
lookup(Tree,1);
lookup(Tree1, 1);

fun inorder(btempty) = []
  | inorder(bt(root:'a,left,right)) =
inorder(left)@(root::inorder(right));
inorder(Tree);

fun preorder(btempty) = []
  | preorder(bt(root:'a,left,right)) =
root::(preorder(left)@preorder(right));
preorder(Tree);

fun postorder(btempty) = []
  | postorder(bt(root:'a,left,right)) =
(postorder(left)@postorder(right))@[root];
postorder(Tree);
