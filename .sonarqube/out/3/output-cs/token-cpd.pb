ï
oC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Program.cs
	namespace 	!
OnlineFoodOrderClient
 
{ 
public 

class 
Program 
{ 
public 
static 
void 
Main 
(  
string  &
[& '
]' (
args) -
)- .
{ 	
var 
builder 
= 
WebApplication (
.( )
CreateBuilder) 6
(6 7
args7 ;
); <
;< =
builder 
. 
Services 
. 
AddControllers +
(+ ,
), -
;- .
builder 
. 
Services 
. #
AddEndpointsApiExplorer 4
(4 5
)5 6
;6 7
builder 
. 
Services 
. 
AddSwaggerGen *
(* +
)+ ,
;, -
builder 
. 
Services 
. 
AddHttpClient *
(* +
$str+ :
,: ;

httpClient< F
=>G I
{J K

httpClientL V
.V W
BaseAddressW b
=c d
newe h
Urii l
(l m
$str	m Ü
)
Ü á
;
á à
}
â ä
)
ä ã
;
ã å
builder 
. 
Services 
. 
AddHttpClient *
(* +
$str+ =
,= >

httpClient? I
=>J L
{M N

httpClientO Y
.Y Z
BaseAddressZ e
=f g
newh k
Uril o
(o p
$str	p â
)
â ä
;
ä ã
}
å ç
)
ç é
;
é è
var 
app 
= 
builder 
. 
Build #
(# $
)$ %
;% &
if 
( 
app 
. 
Environment 
.  
IsDevelopment  -
(- .
). /
)/ 0
{ 
app 
. 

UseSwagger 
( 
)  
;  !
app 
. 
UseSwaggerUI  
(  !
)! "
;" #
} 
app 
. 
UseHttpsRedirection #
(# $
)$ %
;% &
app 
. 
UseAuthorization  
(  !
)! "
;" #
app"" 
."" 
MapControllers"" 
("" 
)""  
;""  !
app$$ 
.$$ 
Run$$ 
($$ 
)$$ 
;$$ 
}%% 	
}&& 
}'' ∞
tC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Models\Order.cs
	namespace 	!
OnlineFoodOrderClient
 
.  
Models  &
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
} ﬂ
sC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Models\Item.cs
	namespace 	!
OnlineFoodOrderClient
 
.  
Models  &
{ 
public 

class 
Item 
{ 
public		 
string		 
ItemId		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
[ 	
StringLength	 
( 
$num 
, 
MinimumLength '
=( )
$num* +
)+ ,
], -
public 
string 
ItemName 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
int 

CategoryId 
{ 
get  #
;# $
set% (
;( )
}* +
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
} ë	
wC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Models\Customer.cs
	namespace 	!
OnlineFoodOrderClient
 
.  
Models  &
{ 
public 

class 
Customer 
{ 
public 
int 

CustomerId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
CustomerName "
{# $
get% (
;( )
set* -
;- .
}/ 0
public		 
string		 
Address		 
{		 
get		  #
;		# $
set		% (
;		( )
}		* +
[

 	
EmailAddress

	 
]

 
public 
string 
EmailId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
PhoneNumber !
{" #
get$ '
;' (
set) ,
;, -
}. /
} 
} Ül
åC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Controllers\CustomerClientController.cs
	namespace 	!
OnlineFoodOrderClient
 
.  
Controllers  +
{ 
[ 
Route 

(
 
$str 
) 
] 
[		 
ApiController		 
]		 
public

 

class

 $
CustomerClientController

 )
:

* +

Controller

, 6
{ 
readonly 
IHttpClientFactory #
httpClientFactory$ 5
;5 6
readonly !
JsonSerializerOptions &#
jsonSerializationOption' >
;> ?
public $
CustomerClientController '
(' (
IHttpClientFactory( :
_httpClientFactory; M
)M N
{ 	
httpClientFactory 
= 
_httpClientFactory  2
;2 3#
jsonSerializationOption #
=$ %
new& )!
JsonSerializerOptions* ?
{ '
PropertyNameCaseInsensitive +
=, -
true. 2
} 
; 
} 	
[ 	
HttpGet	 
] 
public 

JsonResult 

GetAllItem $
($ %
)% &
{ 	

HttpClient 

httpClient !
=" #
httpClientFactory$ 5
.5 6
CreateClient6 B
(B C
$strC U
)U V
;V W
Task 
< 
HttpResponseMessage $
>$ %#
httpResponseMessageTask& =
=> ?

httpClient@ J
.J K
GetAsyncK S
(S T
$strT b
)b c
;c d#
httpResponseMessageTask #
.# $
Wait$ (
(( )
)) *
;* +
HttpResponseMessage    
httpResponseMesssage    4
=  5 6#
httpResponseMessageTask  7 N
.  N O
Result  O U
;  U V
if!! 
(!!  
httpResponseMesssage!! $
.!!$ %
IsSuccessStatusCode!!% 8
)!!8 9
{"" 
HttpContent## 
httpContent## '
=##( ) 
httpResponseMesssage##* >
.##> ?
Content##? F
;##F G
Task$$ 
<$$ 
string$$ 
>$$ 

stringtask$$ '
=$$( )
httpContent$$* 5
.$$5 6
ReadAsStringAsync$$6 G
($$G H
)$$H I
;$$I J

stringtask%% 
.%% 
Wait%% 
(%%  
)%%  !
;%%! "
string&& 
serialization&& $
=&&% &

stringtask&&' 1
.&&1 2
Result&&2 8
;&&8 9
var'' 
items'' 
='' 
JsonSerializer'' *
.''* +
Deserialize''+ 6
<''6 7
List''7 ;
<''; <*
OnlineFoodOrderDataAccessLayer''< Z
.''Z [
Models''[ a
.''a b
Item''b f
>''f g
>''g h
(''h i
serialization''i v
,''v w$
jsonSerializationOption	''x è
)
''è ê
;
''ê ë
return(( 
Json(( 
((( 
items(( !
)((! "
;((" #
})) 
else** 
{++ 
return,, 
Json,, 
(,, 
$str,, U
),,U V
;,,V W
}-- 
}.. 	
[22 	
HttpGet22	 
(22 
$str22 *
)22* +
]22+ ,
public33 

JsonResult33 
GetItemDetails33 (
(33( )
string33) /
CategoryName330 <
)33< =
{44 	

HttpClient55 

httpClient55 !
=55" #
httpClientFactory55$ 5
.555 6
CreateClient556 B
(55B C
$str55C U
)55U V
;55V W
Task66 
<66 
HttpResponseMessage66 $
>66$ %#
httpResponseMessageTask66& =
=66> ?

httpClient66@ J
.66J K
GetAsync66K S
(66S T
$"66T V
$str66V l
{66l m
CategoryName66m y
}66y z
"66z {
)66{ |
;66| }#
httpResponseMessageTask77 #
.77# $
Wait77$ (
(77( )
)77) *
;77* +
HttpResponseMessage88  
httpResponseMesssage88  4
=885 6#
httpResponseMessageTask887 N
.88N O
Result88O U
;88U V
if99 
(99  
httpResponseMesssage99 $
.99$ %
IsSuccessStatusCode99% 8
)998 9
{:: 
HttpContent;; 
httpContent;; '
=;;( ) 
httpResponseMesssage;;* >
.;;> ?
Content;;? F
;;;F G
Task<< 
<<< 
string<< 
><< 

stringtask<< '
=<<( )
httpContent<<* 5
.<<5 6
ReadAsStringAsync<<6 G
(<<G H
)<<H I
;<<I J

stringtask== 
.== 
Wait== 
(==  
)==  !
;==! "
string>> 
serialization>> $
=>>% &

stringtask>>' 1
.>>1 2
Result>>2 8
;>>8 9
var?? 
items?? 
=?? 
JsonSerializer?? *
.??* +
Deserialize??+ 6
<??6 7
List??7 ;
<??; <*
OnlineFoodOrderDataAccessLayer??< Z
.??Z [
Models??[ a
.??a b
Itemdetails??b m
>??m n
>??n o
(??o p
serialization??p }
,??} ~$
jsonSerializationOption	?? ñ
)
??ñ ó
;
??ó ò
return@@ 
Json@@ 
(@@ 
items@@ !
)@@! "
;@@" #
}AA 
elseBB 
{CC 
returnDD 
JsonDD 
(DD 
$strDD U
)DDU V
;DDV W
}EE 
}FF 	
[JJ 	
HttpGetJJ	 
(JJ 
$strJJ  
)JJ  !
]JJ! "
publicKK 

JsonResultKK 
GetItemPriceKK &
(KK& '
stringKK' -
ItemIdKK. 4
)KK4 5
{LL 	
decimalMM 
priceMM 
=MM 
$numMM 
;MM 

HttpClientNN 

httpClientNN !
=NN" #
httpClientFactoryNN$ 5
.NN5 6
CreateClientNN6 B
(NNB C
$strNNC U
)NNU V
;NNV W
TaskOO 
<OO 
HttpResponseMessageOO $
>OO$ %#
httpResponseMessageTaskOO& =
=OO> ?

httpClientOO@ J
.OOJ K
GetAsyncOOK S
(OOS T
$"OOT V
$strOOV h
{OOh i
ItemIdOOi o
}OOo p
"OOp q
)OOq r
;OOr s#
httpResponseMessageTaskPP #
.PP# $
WaitPP$ (
(PP( )
)PP) *
;PP* +
HttpResponseMessageQQ  
httpResponseMesssageQQ  4
=QQ5 6#
httpResponseMessageTaskQQ7 N
.QQN O
ResultQQO U
;QQU V
ifRR 
(RR  
httpResponseMesssageRR $
.RR$ %
IsSuccessStatusCodeRR% 8
)RR8 9
{SS 
HttpContentTT 
httpContentTT '
=TT( ) 
httpResponseMesssageTT* >
.TT> ?
ContentTT? F
;TTF G
TaskUU 
<UU 
stringUU 
>UU 

stringtaskUU '
=UU( )
httpContentUU* 5
.UU5 6
ReadAsStringAsyncUU6 G
(UUG H
)UUH I
;UUI J

stringtaskVV 
.VV 
WaitVV 
(VV  
)VV  !
;VV! "
stringWW 
serializationWW $
=WW% &

stringtaskWW' 1
.WW1 2
ResultWW2 8
;WW8 9
priceXX 
=XX 
JsonSerializerXX &
.XX& '
DeserializeXX' 2
<XX2 3
decimalXX3 :
>XX: ;
(XX; <
serializationXX< I
,XXI J#
jsonSerializationOptionXXK b
)XXb c
;XXc d
}YY 
elseZZ 
{[[ 
return\\ 
Json\\ 
(\\ 
$str\\ U
)\\U V
;\\V W
}]] 
return^^ 
Json^^ 
(^^ 
price^^ 
)^^ 
;^^ 
}__ 	
[cc 	
HttpPostcc	 
]cc 
publicdd 

JsonResultdd 

PlaceOrderdd $
(dd$ %
Orderdd% *
orderdd+ 0
)dd0 1
{ee 	
stringff 
messageff 
=ff 
stringff #
.ff# $
Emptyff$ )
;ff) *

HttpClientgg 

httpClientgg !
=gg" #
httpClientFactorygg$ 5
.gg5 6
CreateClientgg6 B
(ggB C
$strggC U
)ggU V
;ggV W
Taskhh 
<hh 
HttpResponseMessagehh $
>hh$ %#
httpResponseMessageTaskhh& =
=hh> ?

httpClienthh@ J
.hhJ K
PostAsJsonAsynchhK Z
(hhZ [
$"hh[ ]
$strhh] i
"hhi j
,hhj k
orderhhl q
)hhq r
;hhr s#
httpResponseMessageTaskii #
.ii# $
Waitii$ (
(ii( )
)ii) *
;ii* +
HttpResponseMessagejj  
httpResponseMesssagejj  4
=jj5 6#
httpResponseMessageTaskjj7 N
.jjN O
ResultjjO U
;jjU V
ifkk 
(kk  
httpResponseMesssagekk $
.kk$ %
IsSuccessStatusCodekk% 8
)kk8 9
{ll 
HttpContentmm 
httpContentmm '
=mm( ) 
httpResponseMesssagemm* >
.mm> ?
Contentmm? F
;mmF G
Tasknn 
<nn 
stringnn 
>nn 

stringtasknn '
=nn( )
httpContentnn* 5
.nn5 6
ReadAsStringAsyncnn6 G
(nnG H
)nnH I
;nnI J

stringtaskoo 
.oo 
Waitoo 
(oo  
)oo  !
;oo! "
stringpp 
serializationpp $
=pp% &

stringtaskpp' 1
.pp1 2
Resultpp2 8
;pp8 9
messageqq 
=qq 
JsonSerializerqq (
.qq( )
Deserializeqq) 4
<qq4 5
stringqq5 ;
>qq; <
(qq< =
serializationqq= J
,qqJ K#
jsonSerializationOptionqqL c
)qqc d
;qqd e
}rr 
elsess 
{tt 
returnuu 
Jsonuu 
(uu 
$struu U
)uuU V
;uuV W
}vv 
returnww 
Jsonww 
(ww 
messageww 
)ww  
;ww  !
}xx 	
[|| 	
HttpPut||	 
]|| 
public}} 

JsonResult}} 
UpdateOrder}} %
(}}% &
Customer}}& .
customer}}/ 7
)}}7 8
{~~ 	
string 
message 
= 
string #
.# $
Empty$ )
;) *

HttpClient
ÄÄ 

httpClient
ÄÄ !
=
ÄÄ" #
httpClientFactory
ÄÄ$ 5
.
ÄÄ5 6
CreateClient
ÄÄ6 B
(
ÄÄB C
$str
ÄÄC U
)
ÄÄU V
;
ÄÄV W
Task
ÅÅ 
<
ÅÅ !
HttpResponseMessage
ÅÅ $
>
ÅÅ$ %%
httpResponseMessageTask
ÅÅ& =
=
ÅÅ> ?

httpClient
ÅÅ@ J
.
ÅÅJ K
PutAsJsonAsync
ÅÅK Y
(
ÅÅY Z
$"
ÅÅZ \
$str
ÅÅ\ h
"
ÅÅh i
,
ÅÅi j
customer
ÅÅk s
)
ÅÅs t
;
ÅÅt u%
httpResponseMessageTask
ÇÇ #
.
ÇÇ# $
Wait
ÇÇ$ (
(
ÇÇ( )
)
ÇÇ) *
;
ÇÇ* +!
HttpResponseMessage
ÉÉ "
httpResponseMesssage
ÉÉ  4
=
ÉÉ5 6%
httpResponseMessageTask
ÉÉ7 N
.
ÉÉN O
Result
ÉÉO U
;
ÉÉU V
if
ÑÑ 
(
ÑÑ "
httpResponseMesssage
ÑÑ $
.
ÑÑ$ %!
IsSuccessStatusCode
ÑÑ% 8
)
ÑÑ8 9
{
ÖÖ 
HttpContent
ÜÜ 
httpContent
ÜÜ '
=
ÜÜ( )"
httpResponseMesssage
ÜÜ* >
.
ÜÜ> ?
Content
ÜÜ? F
;
ÜÜF G
Task
áá 
<
áá 
string
áá 
>
áá 

stringtask
áá '
=
áá( )
httpContent
áá* 5
.
áá5 6
ReadAsStringAsync
áá6 G
(
ááG H
)
ááH I
;
ááI J

stringtask
àà 
.
àà 
Wait
àà 
(
àà  
)
àà  !
;
àà! "
string
ââ 
serialization
ââ $
=
ââ% &

stringtask
ââ' 1
.
ââ1 2
Result
ââ2 8
;
ââ8 9
message
ää 
=
ää 
JsonSerializer
ää (
.
ää( )
Deserialize
ää) 4
<
ää4 5
string
ää5 ;
>
ää; <
(
ää< =
serialization
ää= J
,
ääJ K%
jsonSerializationOption
ääL c
)
ääc d
;
ääd e
}
ãã 
else
åå 
{
çç 
return
éé 
Json
éé 
(
éé 
$str
éé U
)
ééU V
;
ééV W
}
èè 
return
êê 
Json
êê 
(
êê 
message
êê 
)
êê  
;
êê  !
}
ëë 	
}
íí 
}ìì ÎD
âC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderClient\Controllers\AdminClientController.cs
	namespace 	!
OnlineFoodOrderClient
 
.  
Controllers  +
{ 
[ 
Route 

(
 
$str 
) 
] 
[		 
ApiController		 
]		 
public

 

class

 !
AdminClientController

 &
:

' (

Controller

) 3
{ 
readonly 
IHttpClientFactory #
httpClientFactory$ 5
;5 6
readonly !
JsonSerializerOptions &#
jsonSerializationOption' >
;> ?
public !
AdminClientController $
($ %
IHttpClientFactory% 7
_httpClientFactory8 J
)J K
{ 	
httpClientFactory 
= 
_httpClientFactory  2
;2 3#
jsonSerializationOption #
=$ %
new& )!
JsonSerializerOptions* ?
{ '
PropertyNameCaseInsensitive +
=, -
true. 2
} 
; 
} 	
[ 	
HttpPost	 
] 
public 

JsonResult 
AddItem !
(! "
Item" &
item' +
)+ ,
{ 	
string 
message 
= 
string #
.# $
Empty$ )
;) *

HttpClient 

httpClient !
=" #
httpClientFactory$ 5
.5 6
CreateClient6 B
(B C
$strC R
)R S
;S T
Task 
< 
HttpResponseMessage $
>$ %#
httpResponseMessageTask& =
=> ?

httpClient@ J
.J K
PostAsJsonAsyncK Z
(Z [
$str[ f
,f g
itemh l
)l m
;m n#
httpResponseMessageTask #
.# $
Wait$ (
(( )
)) *
;* +
HttpResponseMessage  
httpResponseMesssage  4
=5 6#
httpResponseMessageTask7 N
.N O
ResultO U
;U V
if   
(    
httpResponseMesssage   $
.  $ %
IsSuccessStatusCode  % 8
)  8 9
{!! 
HttpContent"" 
httpContent"" '
=""( ) 
httpResponseMesssage""* >
.""> ?
Content""? F
;""F G
Task## 
<## 
string## 
>## 

stringtask## '
=##( )
httpContent##* 5
.##5 6
ReadAsStringAsync##6 G
(##G H
)##H I
;##I J

stringtask$$ 
.$$ 
Wait$$ 
($$  
)$$  !
;$$! "
string%% 
serialization%% $
=%%% &

stringtask%%' 1
.%%1 2
Result%%2 8
;%%8 9
message&& 
=&& 
JsonSerializer&& (
.&&( )
Deserialize&&) 4
<&&4 5
string&&5 ;
>&&; <
(&&< =
serialization&&= J
,&&J K#
jsonSerializationOption&&L c
)&&c d
;&&d e
}'' 
else(( 
{)) 
Json** 
(** 
$str** N
)**N O
;**O P
}++ 
return,, 
Json,, 
(,, 
message,, 
),,  
;,,  !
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
{33 	
string44 
message44 
=44 
string44 #
.44# $
Empty44$ )
;44) *

HttpClient55 

httpClient55 !
=55" #
httpClientFactory55$ 5
.555 6
CreateClient556 B
(55B C
$str55C R
)55R S
;55S T
Task66 
<66 
HttpResponseMessage66 $
>66$ %#
httpResponseMessageTask66& =
=66> ?

httpClient66@ J
.66J K
PutAsync66K S
(66S T
$"66T V
$str66V `
{66` a
itemId66a g
}66g h
$str66h i
{66i j
newPrice66j r
}66r s
"66s t
,66t u
null66v z
)66z {
;66{ |#
httpResponseMessageTask77 #
.77# $
Wait77$ (
(77( )
)77) *
;77* +
HttpResponseMessage88  
httpResponseMesssage88  4
=885 6#
httpResponseMessageTask887 N
.88N O
Result88O U
;88U V
if99 
(99  
httpResponseMesssage99 $
.99$ %
IsSuccessStatusCode99% 8
)998 9
{:: 
HttpContent;; 
httpContent;; '
=;;( ) 
httpResponseMesssage;;* >
.;;> ?
Content;;? F
;;;F G
Task<< 
<<< 
string<< 
><< 

stringtask<< '
=<<( )
httpContent<<* 5
.<<5 6
ReadAsStringAsync<<6 G
(<<G H
)<<H I
;<<I J

stringtask== 
.== 
Wait== 
(==  
)==  !
;==! "
string>> 
serialization>> $
=>>% &

stringtask>>' 1
.>>1 2
Result>>2 8
;>>8 9
message?? 
=?? 
JsonSerializer?? (
.??( )
Deserialize??) 4
<??4 5
string??5 ;
>??; <
(??< =
serialization??= J
,??J K#
jsonSerializationOption??L c
)??c d
;??d e
}@@ 
elseAA 
{BB 
JsonCC 
(CC 
$strCC N
)CCN O
;CCO P
}DD 
returnEE 
JsonEE 
(EE 
messageEE 
)EE  
;EE  !
}FF 	
[KK 	

HttpDeleteKK	 
(KK 
$strKK 
)KK  
]KK  !
publicLL 

JsonResultLL 
deleteOrderLL %
(LL% &
intLL& )
orderIdLL* 1
)LL1 2
{MM 	
stringNN 
messageNN 
=NN 
stringNN #
.NN# $
EmptyNN$ )
;NN) *

HttpClientOO 

httpClientOO !
=OO" #
httpClientFactoryOO$ 5
.OO5 6
CreateClientOO6 B
(OOB C
$strOOC R
)OOR S
;OOS T
TaskPP 
<PP 
HttpResponseMessagePP $
>PP$ %#
httpResponseMessageTaskPP& =
=PP> ?

httpClientPP@ J
.PPJ K
DeleteAsyncPPK V
(PPV W
$"PPW Y
$strPPY c
{PPc d
orderIdPPd k
}PPk l
"PPl m
)PPm n
;PPn o#
httpResponseMessageTaskQQ #
.QQ# $
WaitQQ$ (
(QQ( )
)QQ) *
;QQ* +
HttpResponseMessageRR  
httpResponseMesssageRR  4
=RR5 6#
httpResponseMessageTaskRR7 N
.RRN O
ResultRRO U
;RRU V
ifSS 
(SS  
httpResponseMesssageSS $
.SS$ %
IsSuccessStatusCodeSS% 8
)SS8 9
{TT 
HttpContentUU 
httpContentUU '
=UU( ) 
httpResponseMesssageUU* >
.UU> ?
ContentUU? F
;UUF G
TaskVV 
<VV 
stringVV 
>VV 

stringtaskVV '
=VV( )
httpContentVV* 5
.VV5 6
ReadAsStringAsyncVV6 G
(VVG H
)VVH I
;VVI J

stringtaskWW 
.WW 
WaitWW 
(WW  
)WW  !
;WW! "
stringXX 
serializationXX $
=XX% &

stringtaskXX' 1
.XX1 2
ResultXX2 8
;XX8 9
messageYY 
=YY 
JsonSerializerYY (
.YY( )
DeserializeYY) 4
<YY4 5
stringYY5 ;
>YY; <
(YY< =
serializationYY= J
,YYJ K#
jsonSerializationOptionYYL c
)YYc d
;YYd e
}ZZ 
else[[ 
{\\ 
Json]] 
(]] 
$str]] N
)]]N O
;]]O P
}^^ 
return__ 
Json__ 
(__ 
message__ 
)__  
;__  !
}`` 	
}aa 
}bb 