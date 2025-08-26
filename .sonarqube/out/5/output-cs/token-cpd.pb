É
sC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder		 
.		 
Services		 
.		 
AddControllers		 
(		  
)		  !
;		! "
builder 
. 
Services 
. #
AddEndpointsApiExplorer (
(( )
)) *
;* +
builder 
. 
Services 
. 
AddSwaggerGen 
( 
)  
;  !
builder 
. 
Services 
. 
AddTransient 
< $
OnlineFoodOrderDBContext 6
>6 7
(7 8
)8 9
;9 :
builder 
. 
Services 
. 
AddTransient 
< 
AdminRepository -
>- .
(. /
c/ 0
=>1 3
new4 7
AdminRepository8 G
(G H
cH I
.I J
GetRequiredServiceJ \
<\ ]$
OnlineFoodOrderDBContext] u
>u v
(v w
)w x
)x y
)y z
;z {
var 
app 
= 	
builder
 
. 
Build 
( 
) 
; 
if 
( 
app 
. 
Environment 
. 
IsDevelopment !
(! "
)" #
)# $
{ 
app 
. 

UseSwagger 
( 
) 
; 
app 
. 
UseSwaggerUI 
( 
) 
; 
} 
app 
. 
UseHttpsRedirection 
( 
) 
; 
app 
. 
UseAuthorization 
( 
) 
; 
app   
.   
MapControllers   
(   
)   
;   
app"" 
."" 
Run"" 
("" 
)"" 	
;""	 
õ
xC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Models\Order.cs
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
}( )
[ 	
Required	 
] 
public 
decimal 

TotalPrice !
{" #
get$ '
;' (
set) ,
;, -
}. /
[ 	
Required	 
] 
public 
string 
DeliveryAddress %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
[ 	
Required	 
] 
public 
DateTime 
	OrderDate !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
DeliveryStatus $
{% &
get' *
;* +
set, /
;/ 0
}1 2
} 
} ì
wC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Models\Item.cs
	namespace 	*
OnlineFoodOrderAdminWebService
 (
.( )
Models) /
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
} 
} ¢	
{C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Models\Customer.cs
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
} ¶
ˆC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Controllers\IAdminController.cs
	namespace 	*
OnlineFoodOrderAdminWebService
 (
.( )
Controllers) 4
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
} –%
‡C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderWebService\Controllers\AdminController.cs
	namespace 	%
OnlineFoodOrderWebService
 #
.# $
Controllers$ /
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public 

class 
AdminController  
:! "

Controller# -
{ 
readonly 
AdminRepository  

repository! +
;+ ,
public 
AdminController 
( 
AdminRepository .
_repository/ :
): ;
{ 	

repository 
= 
_repository $
;$ %
} 	
[ 	
HttpPost	 
] 
public 

JsonResult 
addItem !
(! "
Item" &
item' +
)+ ,
{ 	*
OnlineFoodOrderDataAccessLayer *
.* +
Models+ 1
.1 2
Item2 6
item27 <
== >
new? B*
OnlineFoodOrderDataAccessLayerC a
.a b
Modelsb h
.h i
Itemi m
(m n
)n o
;o p
try 
{   
item2!! 
.!! 
ItemName!! 
=!!  
item!!! %
.!!% &
ItemName!!& .
;!!. /
item2"" 
."" 

CategoryId""  
=""! "
item""# '
.""' (

CategoryId""( 2
;""2 3
item2## 
.## 
Price## 
=## 
item## "
.##" #
Price### (
;##( )
item2$$ 
.$$ 
ItemId$$ 
=$$ 
item$$ #
.$$# $
ItemId$$$ *
;$$* +
bool%% 
result%% 
=%% 

repository%% (
.%%( )
AddItem%%) 0
(%%0 1
item2%%1 6
)%%6 7
;%%7 8
if&& 
(&& 
result&& 
)&& 
return'' 
Json'' 
(''  
$str''  9
)''9 :
;'': ;
else(( 
return)) 
Json)) 
())  
$str))  4
)))4 5
;))5 6
}** 
catch++ 
(++ 
	Exception++ 
)++ 
{,, 
return-- 
Json-- 
(-- 
null--  
)--  !
;--! "
}.. 
}00 	
[44 	
HttpPut44	 
(44 
$str44 &
)44& '
]44' (
public55 

JsonResult55 

updateItem55 $
(55$ %
string55% +
itemId55, 2
,552 3
decimal554 ;
newPrice55< D
)55D E
{66 	
try77 
{88 
bool99 
result99 
=99 

repository99 (
.99( )

UpdateItem99) 3
(993 4
itemId994 :
,99: ;
newPrice99< D
)99D E
;99E F
if:: 
(:: 
result:: 
):: 
return;; 
Json;; 
(;;  
$str;;  ;
);;; <
;;;< =
else<< 
return== 
Json== 
(==  
$str==  7
)==7 8
;==8 9
}>> 
catch?? 
(?? 
	Exception?? 
)?? 
{@@ 
returnAA 
JsonAA 
(AA 
nullAA  
)AA  !
;AA! "
}BB 
}CC 	
[GG 	

HttpDeleteGG	 
(GG 
$strGG 
)GG  
]GG  !
publicHH 

JsonResultHH 
deleteOrderHH %
(HH% &
intHH& )
orderIdHH* 1
)HH1 2
{II 	
tryJJ 
{KK 
boolLL 
resultLL 
=LL 

repositoryLL (
.LL( )
DeleteOrderLL) 4
(LL4 5
orderIdLL5 <
)LL< =
;LL= >
ifMM 
(MM 
resultMM 
)MM 
returnNN 
JsonNN 
(NN  
$strNN  <
)NN< =
;NN= >
elseOO 
returnPP 
JsonPP 
(PP  
$strPP  8
)PP8 9
;PP9 :
}QQ 
catchRR 
(RR 
	ExceptionRR 
)RR 
{SS 
returnTT 
JsonTT 
(TT 
nullTT  
)TT  !
;TT! "
}UU 
}VV 	
}XX 
}YY 