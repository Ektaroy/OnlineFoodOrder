ß
åC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Repository\IAdminRepository.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )

Repository) 3
{		 
public

 

	interface

 
IAdminRepository

 %
{ 
bool 
AddItem 
( 
Item 
item 
) 
;  
bool 

UpdateItem 
( 
string 
itemId %
,% &
decimal' .
newPrice/ 7
)7 8
;8 9
bool 
DeleteOrder 
( 
int 
orderId $
)$ %
;% &
} 
} ËY
éC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Repository\CustomerRepository.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )

Repository) 3
{ 
public		 

class		 
CustomerRepository		 #
{

 
readonly $
OnlineFoodOrderDBContext )
context* 1
;1 2
public 
CustomerRepository !
(! "$
OnlineFoodOrderDBContext" :
_context; C
)C D
{ 	
context 
= 
_context 
; 
} 	
public 
List 
< 
Item 
> 

GetAllItem $
($ %
)% &
{ 	
List 
< 
Item 
> 
items 
= 
new "
List# '
<' (
Item( ,
>, -
(- .
). /
;/ 0
try 
{ 
items 
= 
context 
.  
Items  %
.% &
ToList& ,
(, -
)- .
;. /
} 
catch 
( 
	Exception 
) 
{ 
return 
null 
; 
} 
return 
items 
; 
} 	
public## 
List## 
<## 
Itemdetails## 
>##  
GetItemDetails##! /
(##/ 0
string##0 6
CategoryName##7 C
)##C D
{$$ 	
List%% 
<%% 
Itemdetails%% 
>%% 
items%% #
=%%$ %
new%%& )
List%%* .
<%%. /
Itemdetails%%/ :
>%%: ;
(%%; <
)%%< =
;%%= >
try&& 
{'' 
items)) 
=)) 
()) 
from)) 
c)) 
in))  "
context))# *
.))* +

Categories))+ 5
join** 
i** 
in**  "
context**# *
.*** +
Items**+ 0
on**1 3
c**4 5
.**5 6

CategoryId**6 @
equals**A G
i**H I
.**I J

CategoryId**J T
where++ 
c++  
.++  !
CategoryName++! -
==++. 0
CategoryName++1 =
select,, 
new,,  #
Itemdetails,,$ /
{-- 
CategoryName.. )
=..* +
c.., -
...- .
CategoryName... :
,..: ;
ItemId// #
=//$ %
i//& '
.//' (
ItemId//( .
,//. /
ItemName00 %
=00& '
i00( )
.00) *
ItemName00* 2
,002 3
Price11 "
=11# $
i11% &
.11& '
Price11' ,
}22 
)22 
.22 
ToList22 "
(22" #
)22# $
;22$ %
}33 
catch44 
(44 
	Exception44 
)44 
{55 
return66 
null66 
;66 
}77 
return88 
items88 
;88 
}99 	
public== 
decimal== 
GetItemPrice== #
(==# $
string==$ *
ItemId==+ 1
)==1 2
{>> 	
decimal?? 
price?? 
=?? 
$num?? 
;?? 
try@@ 
{AA 
priceBB 
=BB 
(BB 
fromBB 
itemBB "
inBB# %
contextBB& -
.BB- .
ItemsBB. 3
whereCC 
itemCC #
.CC# $
ItemIdCC$ *
==CC+ -
ItemIdCC. 4
selectDD 
itemDD  $
.DD$ %
PriceDD% *
)DD* +
.DD+ ,
FirstOrDefaultDD, :
(DD: ;
)DD; <
;DD< =
}EE 
catchFF 
(FF 
	ExceptionFF 
)FF 
{GG 
priceHH 
=HH 
$numHH 
;HH 
}II 
returnJJ 
priceJJ 
;JJ 
}KK 	
publicMM 
intMM 

PlaceOrderMM 
(MM 
intMM !

customerIdMM" ,
,MM, -
stringMM. 4
itemIdMM5 ;
,MM; <
intMM= @
quantityMMA I
,MMI J
stringMMK Q
deliveryAddressMMR a
,MMa b
DateTimeMMc k
	orderdateMMl u
,MMu v
outMMw z
decimal	MM{ Ç

totalPrice
MMÉ ç
,
MMç é
out
MMè í
int
MMì ñ
orderId
MMó û
)
MMû ü
{NN 	
intOO 
resultOO 
=OO 
$numOO 
;OO 

totalPricePP 
=PP 
-PP 
$numPP 
;PP 
orderIdQQ 
=QQ 
-QQ 
$numQQ 
;QQ 
intRR 
resultvalueRR 
=RR 
$numRR 
;RR  
trySS 
{TT 
SqlParameterUU 
prmcustomerIdUU *
=UU+ ,
newUU- 0
SqlParameterUU1 =
(UU= >
$strUU> K
,UUK L

customerIdUUM W
)UUW X
;UUX Y
SqlParameterVV 
	prmitemIdVV &
=VV' (
newVV) ,
SqlParameterVV- 9
(VV9 :
$strVV: C
,VVC D
itemIdVVE K
)VVK L
;VVL M
SqlParameterWW 
prmquantityWW (
=WW) *
newWW+ .
SqlParameterWW/ ;
(WW; <
$strWW< G
,WWG H
quantityWWI Q
)WWQ R
;WWR S
SqlParameterXX 
prmdeliveryAddressXX /
=XX0 1
newXX2 5
SqlParameterXX6 B
(XXB C
$strXXC U
,XXU V
deliveryAddressXXW f
)XXf g
;XXg h
SqlParameterYY 
prmorderdateYY )
=YY* +
newYY, /
SqlParameterYY0 <
(YY< =
$strYY= I
,YYI J
	orderdateYYK T
)YYT U
;YYU V
SqlParameter[[ 
prmtotalPrice[[ *
=[[+ ,
new[[- 0
SqlParameter[[1 =
([[= >
$str[[> K
,[[K L
System[[M S
.[[S T
Data[[T X
.[[X Y
	SqlDbType[[Y b
.[[b c
Money[[c h
)[[h i
;[[i j
prmtotalPrice\\ 
.\\ 
	Direction\\ '
=\\( )
System\\* 0
.\\0 1
Data\\1 5
.\\5 6
ParameterDirection\\6 H
.\\H I
Output\\I O
;\\O P
SqlParameter]] 

prmorderId]] '
=]]( )
new]]* -
SqlParameter]]. :
(]]: ;
$str]]; E
,]]E F
System]]G M
.]]M N
Data]]N R
.]]R S
	SqlDbType]]S \
.]]\ ]
Int]]] `
)]]` a
;]]a b

prmorderId^^ 
.^^ 
	Direction^^ $
=^^% &
System^^' -
.^^- .
Data^^. 2
.^^2 3
ParameterDirection^^3 E
.^^E F
Output^^F L
;^^L M
SqlParameter`` 
prmReturnResult`` ,
=``- .
new``/ 2
SqlParameter``3 ?
(``? @
$str``@ O
,``O P
System``Q W
.``W X
Data``X \
.``\ ]
	SqlDbType``] f
.``f g
Int``g j
)``j k
;``k l
prmReturnResultaa 
.aa  
	Directionaa  )
=aa* +
Systemaa, 2
.aa2 3
Dataaa3 7
.aa7 8
ParameterDirectionaa8 J
.aaJ K
OutputaaK Q
;aaQ R
resultvaluecc 
=cc 
contextcc %
.cc% &
Databasecc& .
.cc. /
ExecuteSqlRawcc/ <
(cc< =
$str	cc= √
,
cc√ ƒ
newdd 
[dd 
]dd 
{dd 
prmReturnResultdd +
,dd+ ,
prmcustomerIddd- :
,dd: ;
	prmitemIddd< E
,ddE F
prmquantityddG R
,ddR S
prmdeliveryAddressddT f
,ddf g
prmorderdateddh t
,ddt u
prmtotalPrice	ddv É
,
ddÉ Ñ

prmorderId
ddÖ è
}
ddê ë
)
ddë í
;
ddí ì
resultee 
=ee 
Convertee  
.ee  !
ToInt32ee! (
(ee( )
prmReturnResultee) 8
.ee8 9
Valueee9 >
)ee> ?
;ee? @
ifff 
(ff 
resultvalueff 
>ff  !
$numff" #
)ff# $
{gg 

totalPricehh 
=hh  
Converthh! (
.hh( )
	ToDecimalhh) 2
(hh2 3
prmtotalPricehh3 @
.hh@ A
ValuehhA F
)hhF G
;hhG H
orderIdii 
=ii 
Convertii %
.ii% &
ToInt32ii& -
(ii- .

prmorderIdii. 8
.ii8 9
Valueii9 >
)ii> ?
;ii? @
}jj 
elsejj 
{kk 

totalPricell 
=ll  
$numll! "
;ll" #
orderIdmm 
=mm 
$nummm 
;mm  
}nn 
}oo 
catchpp 
(pp 
	Exceptionpp 
)pp 
{qq 

totalPricerr 
=rr 
$numrr 
;rr 
orderIdss 
=ss 
$numss 
;ss 
resulttt 
=tt 
-tt 
$numtt 
;tt 
}uu 
returnww 
resultww 
;ww 
}xx 	
public|| 
bool|| !
UpdateCustomerDetails|| )
(||) *
int||* -

customerId||. 8
,||8 9
string||: @
address||A H
,||H I
string||J P
phoneNumber||Q \
)||\ ]
{}} 	
bool~~ 
result~~ 
=~~ 
false~~ 
;~~  
var 
customer 
= 
context "
." #
	Customers# ,
., -
Find- 1
(1 2

customerId2 <
)< =
;= >
try
ÄÄ 
{
ÅÅ 
if
ÇÇ 
(
ÇÇ 
customer
ÇÇ 
!=
ÇÇ 
null
ÇÇ  $
)
ÇÇ$ %
{
ÉÉ 
customer
ÑÑ 
.
ÑÑ 
Address
ÑÑ $
=
ÑÑ% &
address
ÑÑ' .
;
ÑÑ. /
customer
ÖÖ 
.
ÖÖ 
PhoneNumber
ÖÖ (
=
ÖÖ) *
phoneNumber
ÖÖ+ 6
;
ÖÖ6 7
context
ÜÜ 
.
ÜÜ 
SaveChanges
ÜÜ '
(
ÜÜ' (
)
ÜÜ( )
;
ÜÜ) *
result
áá 
=
áá 
true
áá !
;
áá! "
}
àà 
else
ââ 
result
ââ 
=
ââ 
false
ââ #
;
ââ# $
}
ãã 
catch
åå 
(
åå 
	Exception
åå 
)
åå 
{
çç 
result
éé 
=
éé 
false
éé 
;
éé 
}
èè 
return
êê 
result
êê 
;
êê 
}
ëë 	
}
îî 
}ññ ‰
ãC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Repository\AdminRepository.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )

Repository) 3
{ 
public 

class 
AdminRepository  
{ 
readonly $
OnlineFoodOrderDBContext )
context* 1
;1 2
public 
AdminRepository 
( $
OnlineFoodOrderDBContext 7
_context8 @
)@ A
{ 	
context 
= 
_context 
; 
} 	
public 
bool 
AddItem 
( 
Item  
item! %
)% &
{ 	
try 
{ 
context 
. 
Items 
. 
Add !
(! "
item" &
)& '
;' (
context 
. 
SaveChanges #
(# $
)$ %
;% &
return 
true 
; 
} 
catch 
( 
	Exception 
) 
{   
return!! 
false!! 
;!! 
}"" 
}## 	
public'' 
bool'' 

UpdateItem'' 
('' 
string'' %
itemId''& ,
,'', -
decimal''. 5
newPrice''6 >
)''> ?
{(( 	
try)) 
{** 
var++ 
item++ 
=++ 
context++ "
.++" #
Items++# (
.++( )
Find++) -
(++- .
itemId++. 4
)++4 5
;++5 6
if,, 
(,, 
item,, 
!=,, 
null,,  
),,  !
{-- 
item.. 
... 
Price.. 
=..  
newPrice..! )
;..) *
context// 
.// 
Items// !
.//! "
Update//" (
(//( )
item//) -
)//- .
;//. /
context00 
.00 
SaveChanges00 '
(00' (
)00( )
;00) *
return11 
true11 
;11  
}22 
return33 
false33 
;33 
}44 
catch55 
(55 
	Exception55 
)55 
{66 
return77 
false77 
;77 
}88 
}99 	
public== 
bool== 
DeleteOrder== 
(==  
int==  #
orderId==$ +
)==+ ,
{>> 	
try?? 
{@@ 
varAA 
orderdetailAA 
=AA  !
contextAA" )
.AA) *
OrdersAA* 0
.AA0 1
FindAA1 5
(AA5 6
orderIdAA6 =
)AA= >
;AA> ?
ifBB 
(BB 
orderdetailBB 
!=BB  "
nullBB# '
)BB' (
{CC 
contextDD 
.DD 
OrdersDD "
.DD" #
RemoveDD# )
(DD) *
orderdetailDD* 5
)DD5 6
;DD6 7
contextEE 
.EE 
SaveChangesEE '
(EE' (
)EE( )
;EE) *
returnFF 
trueFF 
;FF  
}GG 
returnHH 
falseHH 
;HH 
}II 
catchJJ 
(JJ 
	ExceptionJJ 
)JJ 
{KK 
returnLL 
falseLL 
;LL 
}MM 
}NN 	
}OO 
}RR ±
}C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\Order.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )
Models) /
{ 
public 

partial 
class 
Order 
{ 
public 
int 
OrderId 
{ 
get  
;  !
set" %
;% &
}' (
public		 
int		 

CustomerId		 
{		 
get		  #
;		# $
set		% (
;		( )
}		* +
public

 
string

 
ItemId

 
{

 
get

 "
;

" #
set

$ '
;

' (
}

) *
public 
int 
Quantity 
{ 
get !
;! "
set# &
;& '
}( )
public 
decimal 

TotalPrice !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
DeliveryAddress %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
DateTime 
	OrderDate !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
DeliveryStatus $
{% &
get' *
;* +
set, /
;/ 0
}1 2
public 
virtual 
Customer 
Customer  (
{) *
get+ .
;. /
set0 3
;3 4
}5 6
public 
virtual 
Item 
Item  
{! "
get# &
;& '
set( +
;+ ,
}- .
} 
} Á\
êC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\OnlineFoodOrderDBContext.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )
Models) /
{		 
public

 

partial

 
class

 $
OnlineFoodOrderDBContext

 1
:

2 3
	DbContext

4 =
{ 
public $
OnlineFoodOrderDBContext '
(' (
)( )
{ 	
} 	
public $
OnlineFoodOrderDBContext '
(' (
DbContextOptions( 8
<8 9$
OnlineFoodOrderDBContext9 Q
>Q R
optionsS Z
)Z [
: 
base 
( 
options 
) 
{ 	
} 	
public 
virtual 
DbSet 
< 
Category %
>% &

Categories' 1
{2 3
get4 7
;7 8
set9 <
;< =
}> ?
public 
virtual 
DbSet 
< 
Customer %
>% &
	Customers' 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
public 
virtual 
DbSet 
< 
Item !
>! "
Items# (
{) *
get+ .
;. /
set0 3
;3 4
}5 6
public 
virtual 
DbSet 
< 
Order "
>" #
Orders$ *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
	protected## 
override## 
void## 
OnConfiguring##  -
(##- .#
DbContextOptionsBuilder##. E
optionsBuilder##F T
)##T U
=>%% 

optionsBuilder%% 
.%% 
UseSqlServer%% &
(%%& '
new&&  
ConfigurationBuilder&&  
(&&  !
)&&! "
.'' 
SetBasePath'' 
('' 
	Directory'' "
.''" #
GetCurrentDirectory''# 6
(''6 7
)''7 8
)''8 9
.(( 
AddJsonFile(( 
((( 
$str(( +
)((+ ,
.)) 
Build)) 
()) 
))) 
.** 
GetConnectionString**  
(**  !
$str**! 5
)**5 6
)**6 7
;**7 8
	protected,, 
override,, 
void,, 
OnModelCreating,,  /
(,,/ 0
ModelBuilder,,0 <
modelBuilder,,= I
),,I J
{-- 	
modelBuilder.. 
... 
Entity.. 
<..  
Category..  (
>..( )
(..) *
entity..* 0
=>..1 3
{// 
entity00 
.00 
ToTable00 
(00 
$str00 )
)00) *
;00* +
entity22 
.22 
Property22 
(22  
e22  !
=>22" $
e22% &
.22& '
CategoryName22' 3
)223 4
.33 

IsRequired33 
(33  
)33  !
.44 
HasMaxLength44 !
(44! "
$num44" $
)44$ %
.55 
	IsUnicode55 
(55 
false55 $
)55$ %
;55% &
}66 
)66 
;66 
modelBuilder88 
.88 
Entity88 
<88  
Customer88  (
>88( )
(88) *
entity88* 0
=>881 3
{99 
entity:: 
.:: 
Property:: 
(::  
e::  !
=>::" $
e::% &
.::& '
Address::' .
)::. /
.;; 

IsRequired;; 
(;;  
);;  !
.<< 
HasMaxLength<< !
(<<! "
$num<<" $
)<<$ %
.== 
	IsUnicode== 
(== 
false== $
)==$ %
;==% &
entity?? 
.?? 
Property?? 
(??  
e??  !
=>??" $
e??% &
.??& '
CustomerName??' 3
)??3 4
.@@ 

IsRequired@@ 
(@@  
)@@  !
.AA 
HasMaxLengthAA !
(AA! "
$numAA" $
)AA$ %
.BB 
	IsUnicodeBB 
(BB 
falseBB $
)BB$ %
;BB% &
entityDD 
.DD 
PropertyDD 
(DD  
eDD  !
=>DD" $
eDD% &
.DD& '
EmailIdDD' .
)DD. /
.EE 

IsRequiredEE 
(EE  
)EE  !
.FF 
HasMaxLengthFF !
(FF! "
$numFF" $
)FF$ %
.GG 
	IsUnicodeGG 
(GG 
falseGG $
)GG$ %
;GG% &
entityII 
.II 
PropertyII 
(II  
eII  !
=>II" $
eII% &
.II& '
PhoneNumberII' 2
)II2 3
.JJ 

IsRequiredJJ 
(JJ  
)JJ  !
.KK 
HasMaxLengthKK !
(KK! "
$numKK" $
)KK$ %
.LL 
	IsUnicodeLL 
(LL 
falseLL $
)LL$ %
;LL% &
}MM 
)MM 
;MM 
modelBuilderOO 
.OO 
EntityOO 
<OO  
ItemOO  $
>OO$ %
(OO% &
entityOO& ,
=>OO- /
{PP 
entityQQ 
.QQ 
PropertyQQ 
(QQ  
eQQ  !
=>QQ" $
eQQ% &
.QQ& '
ItemIdQQ' -
)QQ- .
.RR 
HasMaxLengthRR !
(RR! "
$numRR" #
)RR# $
.SS 
	IsUnicodeSS 
(SS 
falseSS $
)SS$ %
.TT 
IsFixedLengthTT "
(TT" #
)TT# $
;TT$ %
entityVV 
.VV 
PropertyVV 
(VV  
eVV  !
=>VV" $
eVV% &
.VV& '
ItemNameVV' /
)VV/ 0
.WW 

IsRequiredWW 
(WW  
)WW  !
.XX 
HasMaxLengthXX !
(XX! "
$numXX" $
)XX$ %
.YY 
	IsUnicodeYY 
(YY 
falseYY $
)YY$ %
;YY% &
entity[[ 
.[[ 
Property[[ 
([[  
e[[  !
=>[[" $
e[[% &
.[[& '
Price[[' ,
)[[, -
.[[- .
HasColumnType[[. ;
([[; <
$str[[< C
)[[C D
;[[D E
entity]] 
.]] 
HasOne]] 
(]] 
d]] 
=>]]  "
d]]# $
.]]$ %
Category]]% -
)]]- .
.^^ 
WithMany^^ 
(^^ 
p^^ 
=>^^  "
p^^# $
.^^$ %
Items^^% *
)^^* +
.__ 
HasForeignKey__ "
(__" #
d__# $
=>__% '
d__( )
.__) *

CategoryId__* 4
)__4 5
.`` 
OnDelete`` 
(`` 
DeleteBehavior`` ,
.``, -
ClientSetNull``- :
)``: ;
.aa 
HasConstraintNameaa &
(aa& '
$straa' 6
)aa6 7
;aa7 8
}bb 
)bb 
;bb 
modelBuilderdd 
.dd 
Entitydd 
<dd  
Orderdd  %
>dd% &
(dd& '
entitydd' -
=>dd. 0
{ee 
entityff 
.ff 
Propertyff 
(ff  
eff  !
=>ff" $
eff% &
.ff& '
DeliveryAddressff' 6
)ff6 7
.gg 

IsRequiredgg 
(gg  
)gg  !
.hh 
HasMaxLengthhh !
(hh! "
$numhh" $
)hh$ %
.ii 
	IsUnicodeii 
(ii 
falseii $
)ii$ %
;ii% &
entitykk 
.kk 
Propertykk 
(kk  
ekk  !
=>kk" $
ekk% &
.kk& '
DeliveryStatuskk' 5
)kk5 6
.ll 

IsRequiredll 
(ll  
)ll  !
.mm 
HasMaxLengthmm !
(mm! "
$nummm" #
)mm# $
.nn 
	IsUnicodenn 
(nn 
falsenn $
)nn$ %
.oo 
HasDefaultValueSqloo '
(oo' (
$stroo( 1
)oo1 2
.pp 
IsFixedLengthpp "
(pp" #
)pp# $
;pp$ %
entityrr 
.rr 
Propertyrr 
(rr  
err  !
=>rr" $
err% &
.rr& '
ItemIdrr' -
)rr- .
.ss 

IsRequiredss 
(ss  
)ss  !
.tt 
HasMaxLengthtt !
(tt! "
$numtt" #
)tt# $
.uu 
	IsUnicodeuu 
(uu 
falseuu $
)uu$ %
.vv 
IsFixedLengthvv "
(vv" #
)vv# $
;vv$ %
entityxx 
.xx 
Propertyxx 
(xx  
exx  !
=>xx" $
exx% &
.xx& '
	OrderDatexx' 0
)xx0 1
.yy 
HasColumnTypeyy "
(yy" #
$stryy# )
)yy) *
.zz 
HasDefaultValueSqlzz '
(zz' (
$strzz( 5
)zz5 6
;zz6 7
entity|| 
.|| 
Property|| 
(||  
e||  !
=>||" $
e||% &
.||& '

TotalPrice||' 1
)||1 2
.||2 3
HasColumnType||3 @
(||@ A
$str||A H
)||H I
;||I J
entity~~ 
.~~ 
HasOne~~ 
(~~ 
d~~ 
=>~~  "
d~~# $
.~~$ %
Customer~~% -
)~~- .
. 
WithMany 
( 
p 
=>  "
p# $
.$ %
Orders% +
)+ ,
.
ÄÄ 
HasForeignKey
ÄÄ "
(
ÄÄ" #
d
ÄÄ# $
=>
ÄÄ% '
d
ÄÄ( )
.
ÄÄ) *

CustomerId
ÄÄ* 4
)
ÄÄ4 5
.
ÅÅ 
OnDelete
ÅÅ 
(
ÅÅ 
DeleteBehavior
ÅÅ ,
.
ÅÅ, -
ClientSetNull
ÅÅ- :
)
ÅÅ: ;
.
ÇÇ 
HasConstraintName
ÇÇ &
(
ÇÇ& '
$str
ÇÇ' 6
)
ÇÇ6 7
;
ÇÇ7 8
entity
ÑÑ 
.
ÑÑ 
HasOne
ÑÑ 
(
ÑÑ 
d
ÑÑ 
=>
ÑÑ  "
d
ÑÑ# $
.
ÑÑ$ %
Item
ÑÑ% )
)
ÑÑ) *
.
ÖÖ 
WithMany
ÖÖ 
(
ÖÖ 
p
ÖÖ 
=>
ÖÖ  "
p
ÖÖ# $
.
ÖÖ$ %
Orders
ÖÖ% +
)
ÖÖ+ ,
.
ÜÜ 
HasForeignKey
ÜÜ "
(
ÜÜ" #
d
ÜÜ# $
=>
ÜÜ% '
d
ÜÜ( )
.
ÜÜ) *
ItemId
ÜÜ* 0
)
ÜÜ0 1
.
áá 
OnDelete
áá 
(
áá 
DeleteBehavior
áá ,
.
áá, -
ClientSetNull
áá- :
)
áá: ;
.
àà 
HasConstraintName
àà &
(
àà& '
$str
àà' 2
)
àà2 3
;
àà3 4
}
ââ 
)
ââ 
;
ââ $
OnModelCreatingPartial
ãã "
(
ãã" #
modelBuilder
ãã# /
)
ãã/ 0
;
ãã0 1
}
åå 	
partial
éé 
void
éé $
OnModelCreatingPartial
éé +
(
éé+ ,
ModelBuilder
éé, 8
modelBuilder
éé9 E
)
ééE F
;
ééF G
}
èè 
}êê “
ÉC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\Itemdetails.cs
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
} Ù
|C:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\Item.cs
	namespace 	*
OnlineFoodOrderDataAccessLayer
 (
.( )
Models) /
{ 
public 

partial 
class 
Item 
{ 
public 
Item 
( 
) 
{		 	
Orders

 
=

 
new

 
HashSet

  
<

  !
Order

! &
>

& '
(

' (
)

( )
;

) *
} 	
public 
string 
ItemId 
{ 
get "
;" #
set$ '
;' (
}) *
public 
string 
ItemName 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
int 

CategoryId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
decimal 
Price 
{ 
get "
;" #
set$ '
;' (
}) *
public 
virtual 
Category 
Category  (
{) *
get+ .
;. /
set0 3
;3 4
}5 6
public 
virtual 
ICollection "
<" #
Order# (
>( )
Orders* 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
} 
} Û
ÄC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\Customer.cs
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
Customer !
{ 
public 
Customer 
( 
) 
{		 	
Orders

 
=

 
new

 
HashSet

  
<

  !
Order

! &
>

& '
(

' (
)

( )
;

) *
} 	
public 
int 

CustomerId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
CustomerName "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
string 
Address 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
EmailId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
PhoneNumber !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
virtual 
ICollection "
<" #
Order# (
>( )
Orders* 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
} 
} ö	
ÄC:\Users\u435942\Downloads\OnlineFoodOrder (2)\OnlineFoodOrder\OnlineFoodOrder\OnlineFoodOrderDataAccessLayer\Models\Category.cs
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
} 