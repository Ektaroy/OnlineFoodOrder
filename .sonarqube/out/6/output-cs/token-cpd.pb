†
|C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderCustomerWebServices\Program.cs
	namespace 	.
"OnlineFoodOrderCustomerWebServices
 ,
{ 
public 

class 
Program 
{ 
public 
static 
void 
Main 
(  
string  &
[& '
]' (
args) -
)- .
{		 	
var

 
builder

 
=

 
WebApplication

 (
.

( )
CreateBuilder

) 6
(

6 7
args

7 ;
)

; <
;

< =
builder 
. 
Services 
. 
AddControllers +
(+ ,
), -
;- .
builder 
. 
Services 
. #
AddEndpointsApiExplorer 4
(4 5
)5 6
;6 7
builder 
. 
Services 
. 
AddSwaggerGen *
(* +
)+ ,
;, -
builder 
. 
Services 
. 
AddTransient )
<) *$
OnlineFoodOrderDBContext* B
>B C
(C D
)D E
;E F
builder 
. 
Services 
. 
AddTransient )
<) *
CustomerRepository* <
>< =
(= >
c> ?
=>@ B
newC F
CustomerRepositoryG Y
(Y Z
cZ [
.[ \
GetRequiredService\ n
<n o%
OnlineFoodOrderDBContext	o ‡
>
‡ ˆ
(
ˆ ‰
)
‰ Š
)
Š ‹
)
‹ Œ
;
Œ 
var 
app 
= 
builder 
. 
Build #
(# $
)$ %
;% &
if 
( 
app 
. 
Environment 
.  
IsDevelopment  -
(- .
). /
)/ 0
{ 
app 
. 

UseSwagger 
( 
)  
;  !
app 
. 
UseSwaggerUI  
(  !
)! "
;" #
} 
app 
. 
UseHttpsRedirection #
(# $
)$ %
;% &
app!! 
.!! 
UseAuthorization!!  
(!!  !
)!!! "
;!!" #
app$$ 
.$$ 
MapControllers$$ 
($$ 
)$$  
;$$  !
app&& 
.&& 
Run&& 
(&& 
)&& 
;&& 
}'' 	
}(( 
})) Ë
C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderCustomerWebServices\Models\Order.cs
	namespace 	.
"OnlineFoodOrderCustomerWebServices
 ,
., -
Models- 3
{ 
public 

class 
Order 
{ 
public 
int 
OrderId 
{ 
get  
;  !
set" %
;% &
}' (
[ 	
Required	 
] 
public		 
int		 

CustomerId		 
{		 
get		  #
;		# $
set		% (
;		( )
}		* +
[

 	
Required

	 
]

 
public 
string 
ItemId 
{ 
get "
;" #
set$ '
;' (
}) *
[ 	
Required	 
] 
public 
int 
Quantity 
{ 
get !
;! "
set# &
;& '
}( )
public 
decimal 

TotalPrice !
{" #
get$ '
;' (
set) ,
;, -
}. /
[ 	
Required	 
] 
public 
string 
DeliveryAddress %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
[ 	
Required	 
] 
public 
DateTime 
	OrderDate !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
DeliveryStatus $
{% &
get' *
;* +
set, /
;/ 0
}1 2
} 
} ú
€C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderCustomerWebServices\Models\Item.cs
	namespace 	.
"OnlineFoodOrderCustomerWebServices
 ,
., -
Models- 3
{ 
public 

class 
Item 
{ 
public 
string 
ItemId 
{ 
get "
;" #
set$ '
;' (
}) *
[

 	
StringLength

	 
(

 
$num

 
,

 
MinimumLength

 '
=

( )
$num

* +
)

+ ,
]

, -
public 
string 
ItemName 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
int 

CategoryId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
decimal 
Price 
{ 
get "
;" #
set$ '
;' (
}) *
} 
} ¬	
„C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderCustomerWebServices\Models\Customer.cs
	namespace 	.
"OnlineFoodOrderCustomerWebServices
 ,
., -
Models- 3
{ 
public 

class 
Customer 
{ 
public 
int 

CustomerId 
{ 
get  #
;# $
set% (
;( )
}* +
public		 
string		 
CustomerName		 "
{		# $
get		% (
;		( )
set		* -
;		- .
}		/ 0
public

 
string

 
Address

 
{

 
get

  #
;

# $
set

% (
;

( )
}

* +
[ 	
EmailAddress	 
] 
public 
string 
EmailId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
PhoneNumber !
{" #
get$ '
;' (
set) ,
;, -
}. /
} 
} ž3
“C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderCustomerWebServices\Controllers\CustomerController.cs
	namespace		 	.
"OnlineFoodOrderCustomerWebServices		
 ,
.		, -
Controllers		- 8
{

 
[ 
ApiController 
] 
[ 
Route 

(
 
$str 
) 
] 
public 

class 
CustomerController #
:$ %

Controller& 0
{ 
readonly 
CustomerRepository #

repository$ .
;. /
public 
CustomerController !
(! "
CustomerRepository" 4
_repository5 @
)@ A
{ 	

repository 
= 
_repository $
;$ %
} 	
[ 	
HttpGet	 
] 
public 

JsonResult 

GetAllItem $
($ %
)% &
{ 	
try 
{ 
var 
	itemsList 
= 

repository  *
.* +

GetAllItem+ 5
(5 6
)6 7
;7 8
if 
( 
	itemsList 
!=  
null! %
&&& (
	itemsList) 2
.2 3
Count3 8
>9 :
$num; <
)< =
return 
Json 
(  
	itemsList  )
)) *
;* +
else 
return   
Json   
(    
null    $
)  $ %
;  % &
}!! 
catch"" 
("" 
	Exception"" 
)"" 
{## 
return$$ 
Json$$ 
($$ 
null$$  
)$$  !
;$$! "
}%% 
}&& 	
[** 	
HttpGet**	 
(** 
$str** *
)*** +
]**+ ,
public++ 

JsonResult++ 
GetItemDetails++ (
(++( )
string++) /
CategoryName++0 <
)++< =
{,, 	
try-- 
{.. 
var// 
	itemsList// 
=// 

repository//  *
.//* +
GetItemDetails//+ 9
(//9 :
CategoryName//: F
)//F G
;//G H
if00 
(00 
	itemsList00 
!=00  
null00! %
&&00& (
	itemsList00) 2
.002 3
Count003 8
>009 :
$num00; <
)00< =
return11 
Json11 
(11  
	itemsList11  )
)11) *
;11* +
else22 
return33 
Json33 
(33  
null33  $
)33$ %
;33% &
}44 
catch55 
(55 
	Exception55 
)55 
{66 
return77 
Json77 
(77 
null77  
)77  !
;77! "
}88 
}99 	
[>> 	
HttpGet>>	 
(>> 
$str>>  
)>>  !
]>>! "
public?? 

JsonResult?? 
GetItemPrice?? &
(??& '
string??' -
ItemId??. 4
)??4 5
{@@ 	
tryAA 
{BB 
varCC 
priceCC 
=CC 

repositoryCC &
.CC& '
GetItemPriceCC' 3
(CC3 4
ItemIdCC4 :
)CC: ;
;CC; <
ifDD 
(DD 
priceDD 
>DD 
$numDD 
)DD 
returnEE 
JsonEE 
(EE  
priceEE  %
)EE% &
;EE& '
elseFF 
returnGG 
JsonGG 
(GG  
$numGG  !
)GG! "
;GG" #
}HH 
catchII 
(II 
	ExceptionII 
)II 
{JJ 
returnKK 
JsonKK 
(KK 
$numKK 
)KK 
;KK 
}LL 
}MM 	
[QQ 	
HttpPostQQ	 
]QQ 
publicRR 

JsonResultRR 

PlaceOrderRR $
(RR$ %
OrderRR% *
orderRR+ 0
)RR0 1
{SS 	
decimalUU 

totalpriceUU 
;UU 
intVV 
orderIdVV 
;VV 
tryXX 
{YY 
intZZ 
resultZZ 
=ZZ 

repositoryZZ '
.ZZ' (

PlaceOrderZZ( 2
(ZZ2 3
orderZZ3 8
.ZZ8 9

CustomerIdZZ9 C
,ZZC D
orderZZE J
.ZZJ K
ItemIdZZK Q
,ZZQ R
orderZZS X
.ZZX Y
QuantityZZY a
,ZZa b
orderZZc h
.ZZh i
DeliveryAddressZZi x
,ZZx y
orderZZz 
.	ZZ €
	OrderDate
ZZ€ ‰
,
ZZ‰ Š
out
ZZ‹ Ž

totalprice
ZZ ™
,
ZZ™ š
out
ZZ› ž
orderId
ZZŸ ¦
)
ZZ¦ §
;
ZZ§ ¨
if[[ 
([[ 
result[[ 
>[[ 
$num[[ 
)[[ 
return\\ 
Json\\ 
(\\  
$str\\  ;
)\\; <
;\\< =
else]] 
return^^ 
Json^^ 
(^^  
$str^^  8
)^^8 9
;^^9 :
}__ 
catch`` 
(`` 
	Exception`` 
)`` 
{aa 
returnbb 
Jsonbb 
(bb 
$strbb +
)bb+ ,
;bb, -
}cc 
}dd 	
[hh 	
HttpPuthh	 
]hh 
publicii 

JsonResultii !
UpdateCustomerDetailsii /
(ii/ 0
Customerii0 8
customerii9 A
)iiA B
{jj 	
boolkk 
resultkk 
=kk 

repositorykk $
.kk$ %!
UpdateCustomerDetailskk% :
(kk: ;
customerkk; C
.kkC D

CustomerIdkkD N
,kkN O
customerkkP X
.kkX Y
AddresskkY `
,kk` a
customerkkb j
.kkj k
PhoneNumberkkk v
)kkv w
;kkw x
ifll 
(ll 
resultll 
)ll 
returnmm 
Jsonmm 
(mm 
$strmm C
)mmC D
;mmD E
elsenn 
returnoo 
Jsonoo 
(oo 
$stroo -
)oo- .
;oo. /
}pp 	
}qq 
}rr 