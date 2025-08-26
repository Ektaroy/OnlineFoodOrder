”
qC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Program.cs
	namespace 	#
OnlineFoodOrderServices
 !
{ 
public 

class 
Program 
{ 
public		 
static		 
void		 
Main		 
(		  
string		  &
[		& '
]		' (
args		) -
)		- .
{

 	
var 
builder 
= 
WebApplication (
.( )
CreateBuilder) 6
(6 7
args7 ;
); <
;< =
builder 
. 
Services 
. 
AddControllers +
(+ ,
), -
;- .
builder 
. 
Services 
. #
AddEndpointsApiExplorer 4
(4 5
)5 6
;6 7
builder 
. 
Services 
. 
AddSwaggerGen *
(* +
)+ ,
;, -
builder 
. 
Services 
. 
AddTransient )
<) *$
OnlineFoodOrderDBContext* B
>B C
(C D
)D E
;E F
builder 
. 
Services 
. 
AddTransient )
<) *
CustomerRepository* <
>< =
(= >
c> ?
=>@ B
newC F
CustomerRepositoryG Y
(Y Z
cZ [
.[ \
GetRequiredService\ n
<n o%
OnlineFoodOrderDBContext	o á
>
á à
(
à â
)
â ä
)
ä ã
)
ã å
;
å ç
builder 
. 
Services 
. 
AddTransient )
<) *
AdminRepository* 9
>9 :
(: ;
c; <
=>= ?
new@ C
AdminRepositoryD S
(S T
cT U
.U V
GetRequiredServiceV h
<h i%
OnlineFoodOrderDBContext	i Å
>
Å Ç
(
Ç É
)
É Ñ
)
Ñ Ö
)
Ö Ü
;
Ü á
var 
app 
= 
builder 
. 
Build #
(# $
)$ %
;% &
if 
( 
app 
. 
Environment 
.  
IsDevelopment  -
(- .
). /
)/ 0
{ 
app 
. 

UseSwagger 
( 
)  
;  !
app 
. 
UseSwaggerUI  
(  !
)! "
;" #
}   
app"" 
."" 
UseHttpsRedirection"" #
(""# $
)""$ %
;""% &
app$$ 
.$$ 
UseAuthorization$$  
($$  !
)$$! "
;$$" #
app'' 
.'' 
MapControllers'' 
('' 
)''  
;''  !
app)) 
.)) 
Run)) 
()) 
))) 
;)) 
}** 	
}++ 
},, ¥
vC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Models\Order.cs
	namespace 	#
OnlineFoodOrderServices
 !
.! "
Models" (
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
}  
|C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Models\Itemdetails.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )
Models) /
{ 
public		 

class		 
Itemdetails		 
{

 
public 
string 
CategoryName "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
string 
ItemId 
{ 
get "
;" #
set$ '
;' (
}) *
public 
string 
ItemName 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
decimal 
Price 
{ 
get "
;" #
set$ '
;' (
}) *
} 
} „
uC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Models\Item.cs
	namespace 	#
OnlineFoodOrderServices
 !
.! "
Models" (
{ 
public 

class 
Item 
{ 
public 
string 
ItemId 
{ 
get "
;" #
set$ '
;' (
}) *
[		 	
StringLength			 
(		 
$num		 
,		 
MinimumLength		 '
=		( )
$num		* +
)		+ ,
]		, -
public

 
string

 
ItemName

 
{

  
get

! $
;

$ %
set

& )
;

) *
}

+ ,
public 
int 

CategoryId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
decimal 
Price 
{ 
get "
;" #
set$ '
;' (
}) *
} 
} ï	
yC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Models\Customer.cs
	namespace 	#
OnlineFoodOrderServices
 !
.! "
Models" (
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
} í	
yC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Models\Category.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )
Models) /
{ 
public 

partial 
class 
Category !
{ 
public 
Category 
( 
) 
{		 	
Items

 
=

 
new

 
HashSet

 
<

  
Item

  $
>

$ %
(

% &
)

& '
;

' (
} 	
public 
int 

CategoryId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
CategoryName "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
virtual 
ICollection "
<" #
Item# '
>' (
Items) .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
} 
} ≠
ÜC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Controllers\IAdminController.cs
	namespace 	#
OnlineFoodOrderServices
 !
.! "
Controllers" -
{ 
public 

	interface 
IAdminController %
{ 

JsonResult		 
addItem		 
(		 
Item		 
item		  $
)		$ %
;		% &

JsonResult

 

updateItem

 
(

 
string

 $
itemId

% +
,

+ ,
decimal

- 4
newPrice

5 =
)

= >
;

> ?

JsonResult 
deleteOrder 
( 
int "
orderId# *
)* +
;+ ,
} 
} ì3
àC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Controllers\CustomerController.cs
	namespace 	.
"OnlineFoodOrderCustomerWebServices
 ,
., -
Controllers- 8
{ 
[ 
ApiController 
] 
[ 
Route 

(
 
$str 
) 
] 
public		 

class		 
CustomerController		 #
:		$ %

Controller		& 0
{

 
readonly 
CustomerRepository #

repository$ .
;. /
public 
CustomerController !
(! "
CustomerRepository" 4
_repository5 @
)@ A
{ 	

repository 
= 
_repository $
;$ %
} 	
[ 	
HttpGet	 
] 
public 

JsonResult 

GetAllItem $
($ %
)% &
{ 	
try 
{ 
var 
	itemsList 
= 

repository  *
.* +

GetAllItem+ 5
(5 6
)6 7
;7 8
if 
( 
	itemsList 
!=  
null! %
&&& (
	itemsList) 2
.2 3
Count3 8
>9 :
$num; <
)< =
return 
Json 
(  
	itemsList  )
)) *
;* +
else 
return 
Json 
(  
null  $
)$ %
;% &
} 
catch 
( 
	Exception 
) 
{ 
return   
Json   
(   
null    
)    !
;  ! "
}!! 
}"" 	
['' 	
HttpGet''	 
('' 
$str'' *
)''* +
]''+ ,
public(( 

JsonResult(( 
GetItemDetails(( (
(((( )
string(() /
CategoryName((0 <
)((< =
{)) 	
try** 
{++ 
var,, 
	itemsList,, 
=,, 

repository,,  *
.,,* +
GetItemDetails,,+ 9
(,,9 :
CategoryName,,: F
),,F G
;,,G H
if-- 
(-- 
	itemsList-- 
!=--  
null--! %
&&--& (
	itemsList--) 2
.--2 3
Count--3 8
>--9 :
$num--; <
)--< =
return.. 
Json.. 
(..  
	itemsList..  )
)..) *
;..* +
else// 
return00 
Json00 
(00  
null00  $
)00$ %
;00% &
}11 
catch22 
(22 
	Exception22 
)22 
{33 
return44 
Json44 
(44 
null44  
)44  !
;44! "
}55 
}66 	
[;; 	
HttpGet;;	 
(;; 
$str;;  
);;  !
];;! "
public<< 

JsonResult<< 
GetItemPrice<< &
(<<& '
string<<' -
ItemId<<. 4
)<<4 5
{== 	
try>> 
{?? 
var@@ 
price@@ 
=@@ 

repository@@ &
.@@& '
GetItemPrice@@' 3
(@@3 4
ItemId@@4 :
)@@: ;
;@@; <
ifAA 
(AA 
priceAA 
>AA 
$numAA 
)AA 
returnBB 
JsonBB 
(BB  
priceBB  %
)BB% &
;BB& '
elseCC 
returnDD 
JsonDD 
(DD  
$numDD  !
)DD! "
;DD" #
}EE 
catchFF 
(FF 
	ExceptionFF 
)FF 
{GG 
returnHH 
JsonHH 
(HH 
$numHH 
)HH 
;HH 
}II 
}JJ 	
[OO 	
HttpPostOO	 
]OO 
publicPP 

JsonResultPP 

PlaceOrderPP $
(PP$ %
OrderPP% *
orderPP+ 0
)PP0 1
{QQ 	
decimalSS 

totalpriceSS 
;SS 
intTT 
orderIdTT 
;TT 
tryVV 
{WW 
intXX 
resultXX 
=XX 

repositoryXX '
.XX' (

PlaceOrderXX( 2
(XX2 3
orderXX3 8
.XX8 9

CustomerIdXX9 C
,XXC D
orderXXE J
.XXJ K
ItemIdXXK Q
,XXQ R
orderXXS X
.XXX Y
QuantityXXY a
,XXa b
orderXXc h
.XXh i
DeliveryAddressXXi x
,XXx y
orderXXz 
.	XX Ä
	OrderDate
XXÄ â
,
XXâ ä
out
XXã é

totalprice
XXè ô
,
XXô ö
out
XXõ û
orderId
XXü ¶
)
XX¶ ß
;
XXß ®
ifYY 
(YY 
resultYY 
>YY 
$numYY 
)YY 
returnZZ 
JsonZZ 
(ZZ  
$strZZ  ;
)ZZ; <
;ZZ< =
else[[ 
return\\ 
Json\\ 
(\\  
$str\\  8
)\\8 9
;\\9 :
}]] 
catch^^ 
(^^ 
	Exception^^ 
)^^ 
{__ 
return`` 
Json`` 
(`` 
$str`` +
)``+ ,
;``, -
}aa 
}bb 	
[gg 	
HttpPutgg	 
]gg 
publichh 

JsonResulthh !
UpdateCustomerDetailshh /
(hh/ 0
Customerhh0 8
customerhh9 A
)hhA B
{ii 	
booljj 
resultjj 
=jj 

repositoryjj $
.jj$ %!
UpdateCustomerDetailsjj% :
(jj: ;
customerjj; C
.jjC D

CustomerIdjjD N
,jjN O
customerjjP X
.jjX Y
AddressjjY `
,jj` a
customerjjb j
.jjj k
PhoneNumberjjk v
)jjv w
;jjw x
ifkk 
(kk 
resultkk 
)kk 
returnll 
Jsonll 
(ll 
$strll C
)llC D
;llD E
elsemm 
returnnn 
Jsonnn 
(nn 
$strnn -
)nn- .
;nn. /
}oo 	
}pp 
}qq î%
ÖC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderServices\Controllers\AdminController.cs
	namespace 	%
OnlineFoodOrderWebService
 #
.# $
Controllers$ /
{		 
[

 
Route

 

(


 
$str

 
)

 
]

 
[ 
ApiController 
] 
public 

class 
AdminController  
:! "

Controller# -
{ 
readonly 
AdminRepository  

repository! +
;+ ,
public 
AdminController 
( 
AdminRepository .
_repository/ :
): ;
{ 	

repository 
= 
_repository $
;$ %
} 	
[ 	
HttpPost	 
] 
public 

JsonResult 
addItem !
(! "
Item" &
item' +
)+ ,
{ 	*
OnlineFoodOrderDataAccessLayer *
.* +
Models+ 1
.1 2
Item2 6
item27 <
== >
new? B*
OnlineFoodOrderDataAccessLayerC a
.a b
Modelsb h
.h i
Itemi m
(m n
)n o
;o p
try 
{ 
item2 
. 
ItemName 
=  
item! %
.% &
ItemName& .
;. /
item2 
. 

CategoryId  
=! "
item# '
.' (

CategoryId( 2
;2 3
item2   
.   
Price   
=   
item   "
.  " #
Price  # (
;  ( )
item2!! 
.!! 
ItemId!! 
=!! 
item!! #
.!!# $
ItemId!!$ *
;!!* +
bool"" 
result"" 
="" 

repository"" (
.""( )
AddItem"") 0
(""0 1
item2""1 6
)""6 7
;""7 8
if## 
(## 
result## 
)## 
return$$ 
Json$$ 
($$  
$str$$  9
)$$9 :
;$$: ;
else%% 
return&& 
Json&& 
(&&  
$str&&  4
)&&4 5
;&&5 6
}'' 
catch(( 
((( 
	Exception(( 
)(( 
{)) 
return** 
Json** 
(** 
null**  
)**  !
;**! "
}++ 
}-- 	
[11 	
HttpPut11	 
(11 
$str11 &
)11& '
]11' (
public22 

JsonResult22 

updateItem22 $
(22$ %
string22% +
itemId22, 2
,222 3
decimal224 ;
newPrice22< D
)22D E
{33 	
try44 
{55 
bool66 
result66 
=66 

repository66 (
.66( )

UpdateItem66) 3
(663 4
itemId664 :
,66: ;
newPrice66< D
)66D E
;66E F
if77 
(77 
result77 
)77 
return88 
Json88 
(88  
$str88  ;
)88; <
;88< =
else99 
return:: 
Json:: 
(::  
$str::  7
)::7 8
;::8 9
};; 
catch<< 
(<< 
	Exception<< 
)<< 
{== 
return>> 
Json>> 
(>> 
null>>  
)>>  !
;>>! "
}?? 
}@@ 	
[EE 	

HttpDeleteEE	 
(EE 
$strEE 
)EE  
]EE  !
publicFF 

JsonResultFF 
deleteOrderFF %
(FF% &
intFF& )
orderIdFF* 1
)FF1 2
{GG 	
tryHH 
{II 
boolJJ 
resultJJ 
=JJ 

repositoryJJ (
.JJ( )
DeleteOrderJJ) 4
(JJ4 5
orderIdJJ5 <
)JJ< =
;JJ= >
ifKK 
(KK 
resultKK 
)KK 
returnLL 
JsonLL 
(LL  
$strLL  <
)LL< =
;LL= >
elseMM 
returnNN 
JsonNN 
(NN  
$strNN  8
)NN8 9
;NN9 :
}OO 
catchPP 
(PP 
	ExceptionPP 
)PP 
{QQ 
returnRR 
JsonRR 
(RR 
nullRR  
)RR  !
;RR! "
}SS 
}TT 	
}VV 
}WW 