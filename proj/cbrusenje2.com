
//M(brusenje2/$89075)
;FB290 februar 2020

DEF NACBRUS = (I/* 0=$89152, 100=$89079, 200=$89081, 204=$89153, 214=$89202, 300=$89516, 304=$89518, 320=$89520 ,400=$89460/0/,$89000,,////235,5,120/375,5,150//"pomoc.html","9008")

DEF SMER = (I/* 0=$89191,1=$89192/0/,$89198,,/wr2///235,,120/375,,150)

DEF PREC0 = (R4/-1000,1000/50/$89100,$89101,"D1",/LI3,///235,,160/375,,60//"pomoc.html","9010"),
PREC1 = (R4/-1000,1000/50/$89100,,"D2",$89068/LI3,///465,,20/465,,110//"pomoc.html","9011")

DEF POZZ1 = (R4/,/0/$89102,$89103,"Z1",/Wr2///235,,160/375,,60//"pomoc.html","9012"),
POZZ2 = (R4/,/0/$89104,,"Z2",$89068/Wr2,///465,,20/465,,110//"pomoc.html","9013")

DEF DefKonus = (IDD/* 0=$89235,32=$89236,64=$89237,96=$89238,128=$89239,160=$89240/0/,$89241,""/WR2///235,,120/375,,150)

DEF KonDuz = (R4/0,900/0/,$89237,"H",/wr2///235,,165/375,,60),
KonUgao = (R4/0,90/0/,,"α",$89067/wr2///465,,25/465,,110)

DEF Konusnost = (R4/0,90/0/,$89243,"1:",/wr2///235,,165/375,,60),
RazlikaPrec = (R4/0,900/0/,,"Δ",$89067/wr2///465,,25/465,,110)

DEF Izlaz1 = (R1/-99,99/0/,$89244,"S1",/wr2///235,,165/375,,60),
Izlaz2 = (R1/-99,99/0/,,"S2",$89068/wr2///465,,25/465,,110)

DEF VAR15 = (R4/,/0/$89065,$89065,,/Wr2,///235,,165/375,,60),
VAR25 = (R4/,//,,,$89068/wr4///465,,18/465,,110)

DEF VAR16 = (R4/,/0/$89066,$89066,,/wr2///235,,165/375,,60),
VAR26 = (R4/,//,,,$89068/wr4///465,,25/465,,110)


DEF OBLIK = (IDD/* 0=$89401, 1=$89402/0/,$89400,,/wr2///235,,145/375,,100//"pomoc.html","9005")

DEF BRZINA = (R3/5,100/10/,$89063,"V",$89074/Wr2///235,,165/375,,110//"pomoc.html","9044")

DEF HLADJENJE = (IDD/10,15/12/,$89452,,$89067/WR2,ac2///235,,145/375,,110//"pomoc.html","9009")

DEF ODSKOK = (I/*0=$89526,1=$89527,2=$89528,-1=$89320,-2=$89321, -3=$89322/0/,$89529,,/WR2///235,,145/375,,110//"pomoc.html","9015")

DEF PRECODSKOK = (R1/0,1000/0/,$89530,"",$89068/LI3,WR2///235,,145/375,,110//"pomoc.html","9016")

DEF KOMENT = (S///,$89569,////235,320,100/235,340,305//"pomoc.html","9017")

DEF BRTOC = (S//"krug1"/,$89190/wr4/////"pomoc.html","9007"),
DEF Izlazi = (IDD/1,9/1/,,"D"/wr4///500,5,20/500,5,40)

DEF Slika = (I///,,,/wr1///0,0,250,360/0,320,25,2) 


VS8=("OK",,se1)
VS7=($89842,,se1)

OUTPUT(NCCODE2)
  "_GRINDING(""" BRTOC """," Izlazi "," NACBRUS "," SMER "," PREC0 "," PREC1 "," POZZ1 "," POZZ2 "," KONDUZ "," KONUGAO "," VAR15 "," VAR16 "," DefKonus "," OBLIK "," BRZINA "," HLADJENJE ", "ODSKOK", "PRECODSKOK",""" KOMENT  """)"
END_OUTPUT

PRESS(VS8)
  BRTOC=""
  Izlazi=(((10*Izlaz1))+1000) + (((10*Izlaz2))+1000)*10000
  GC("NCCODE2")
  EXIT
END_PRESS

PRESS(VS7)
  EXIT
END_PRESS

LOAD
        DefKonus = DefKonus BAND 224
        Izlaz1 = ((Izlazi mod 10000)-1000) / 10
        Izlaz2 = ((calc_floor(Izlazi / 10000)-1000))/10
        lb("Funkcije","cbrusenje2.com")
        call("Vidljivost")

END_LOAD

CHANGE(SMER)
        call("Vidljivost")
END_CHANGE

CHANGE(NACBRUS)
        call("Vidljivost")
END_CHANGE

CHANGE(OBLIK)
        call("Vidljivost")
END_CHANGE

CHANGE(DefKonus)
        call("Vidljivost")
END_CHANGE

CHANGE(Prec0)
        call("Vidljivost")
END_CHANGE

CHANGE(PozZ1)
        call("Vidljivost")
END_CHANGE

CHANGE(Prec1)
     If (Prec1.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(PozZ2)
     If (PozZ2.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(KonDuz)
     If (KonDuz.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(KonUgao)
     If (KonUgao.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(Konusnost)
     If (Konusnost.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(RazlikaPrec)
     If (RazlikaPrec.wr==2)
        call("Vidljivost")
     endif
END_CHANGE


//END

//B(Funkcije)

 SUB(VIDLJIVOST)
   if (((NACBRUS==214) OR (NACBRUS==300) OR (NACBRUS==304) OR (NACBRUS==320)) AND (OBLIK==0))
      SMER.WR=2
   else
      SMER=0
      SMER.WR=1
   endif
   if ( (NacBrus==400) and (DefKonus<>0))
      slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< "a.png"
   else
      slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< ".png"
   endif
   if (NacBrus==400)
      DefKonus.wr=2
      if (DefKonus==0)
         KonDuz.wr=1
         KonUgao.wr=1
         Konusnost.wr=1
         RazlikaPrec.wr=1
         Izlaz1.wr=1
         Izlaz2.wr=1
         PREC1.wr=2
         POZZ2.wr=2
         KonDuz = POZZ1-POZZ2
         RazlikaPrec=(Prec0-Prec1)
         KonUgao = sdeg(atan(0.5*RazlikaPrec,KonDuz))
         Konusnost = KonDUZ/RazlikaPrec
      endif
      if (DefKonus==32)
         KonDuz.wr=1
         KonUgao.wr=1
         Konusnost.wr=1
         RazlikaPrec.wr=1
         Izlaz1.wr=2
         Izlaz2.wr=2
         PREC1.wr=2
         POZZ2.wr=2
         KonDuz = POZZ1-POZZ2
         RazlikaPrec=(Prec0-Prec1)
         KonUgao = sdeg(atan(0.5*RazlikaPrec,KonDuz))
         Konusnost = KonDUZ/RazlikaPrec
      endif
      if (defkonus==64)
         KonDuz.wr=2
         KonUgao.wr=2
         Konusnost.wr=1
         RazlikaPrec.wr=1
         Izlaz1.wr=2
         Izlaz2.wr=2
         PREC1.wr=1
         POZZ2.wr=1
         POZZ2 = POZZ1-KonDuz
         RazlikaPrec=2*KonDuz*Tan(srad(KonUgao))
         Prec1=Prec0-RazlikaPrec
         Konusnost = KonDUZ/RazlikaPrec
      endif
      if (defkonus==96)
         KonDuz.wr=2
         KonUgao.wr=1
         Konusnost.wr=1
         RazlikaPrec.wr=1
         Izlaz1.wr=2
         Izlaz2.wr=2
         PREC1.wr=2
         POZZ2.wr=1
         RazlikaPrec=(Prec0-Prec1)
         POZZ2 = POZZ1-KonDuz
         KonUgao = sdeg(atan(0.5*RazlikaPrec,KonDuz))
         Konusnost = KonDUZ/RazlikaPrec
      endif
      if (defkonus==128)
         KonDuz.wr=2
         KonUgao.wr=1
         Izlaz1.wr=2
         Izlaz2.wr=2
         PREC1.wr=1
         POZZ2.wr=1
         Konusnost.wr=1
         RazlikaPrec.wr=2
         POZZ2 = POZZ1-KonDuz
         Prec1=Prec0-RazlikaPrec
         KonUgao = sdeg(atan(0.5*RazlikaPrec,KonDuz))
         Konusnost = KonDUZ/RazlikaPrec
      endif
      if (defkonus==160)
         KonDuz.wr=2
         KonUgao.wr=1
         Izlaz1.wr=2
         Izlaz2.wr=2
         PREC1.wr=1
         POZZ2.wr=1
         Konusnost.wr=2
         RazlikaPrec.wr=1
         POZZ2 = POZZ1-KonDuz
         RazlikaPrec = KonDUZ/Konusnost
         Prec1=Prec0-RazlikaPrec
         KonUgao = sdeg(atan(0.5*RazlikaPrec,KonDuz))
      endif
   else
      DefKonus.wr=4
      KonDuz.WR=4
      KonUgao.WR=4
      Izlaz1.wr=4
      Izlaz2.wr=4
      PREC1.wr=2
      POZZ2.wr=2
   endif
 END_SUB

//END

//M(brusenjeMG/$89780)
;FB290 februar 2020

DEF BRTOC = (S//"krug1"/,$89190////235,,190/375,,95//"pomoc.html","9007"),
DEF DBROJTOC = (I/1,9/1/,,"D"////500,25,20/500,25,40)

DEF NACBRUS = (I/* 0=$89152, 100=$89079, 304=$89518, 400=$89081/0/,$89000,,////235,,120/375,,150//"pomoc.html","9008")

DEF SMER = (I/* 0=$89191,1=$89192/0/,$89198,,/wr2///235,,120/375,,150)

DEF PREC0 = (R4/0,/50/$89100,$89101,"D1",/LI3,///235,,160/375,,60//"pomoc.html","9010"),
PREC1 = (R4/0,/50/$89100,,"D2",$89068/LI3,///465,,20/465,,110//"pomoc.html","9011")

DEF POZZ1 = (R4/,/0/$89102,$89103,"Z1",/LI3,///235,,160/375,,60//"pomoc.html","9012"),
POZZ2 = (R4/,/0/$89104,,"Z2",$89068/LI3,///465,,20/465,,110//"pomoc.html","9013")

DEF BROJMER = (I/* 24="MG1", 26="MG2",27="MG3", 28="MG4",29="MG5"/24/,$89247,,////235,,165/375,,60)
DEF BROJMERZ = (I/0,90/0/,,"z",$89067/wr4///465,,25/465,,110)

DEF VAR15 = (R4/,/0/$89065,$89065,,/LI3,///235,,165/375,,60),
VAR25 = (R4/,//,,,$89068/LI3,///465,,18/465,,110)

DEF VAR16 = (R4/,/0/$89066,$89066,,/LI3,///235,,165/375,,60),
VAR26 = (R4/,//,,,$89068/LI3,///465,,25/465,,110)

DEF XSAFE = (R4//0/,$89436,"X",////235,,165/375,,60),
ZSAFE = (R4//0/,,"Z",$89068/WR2///465,,25/465,,110)

DEF KORDSYS = (IDD/* 2="G54",3="G55",4="G56",5="G57",6="G505",7="G506",8="G507",9="G508",10="G509",11="G510",12="G511",13="G512",14="G513",15="G514",16="G515",17="G516"/2/,$89454,""/WR2///235,,145/375,,60)
DEF OBLIK = (IDD/* 0=$89401, 1=$89402/0/,$89400,,/wr2///235,,145/375,,100//"pomoc.html","9005")

DEF BRZINA = (R3/10,100/10/,$89063,"V",$89074/LI3,///235,,165/375,,110//"pomoc.html","9044")

DEF HLADJENJE = (IDD/10,15/12/,$89452,,$89067/WR2,ac2///235,,145/375,,110//"pomoc.html","9009")

DEF ODSKOK = (I/*0=$89526,1=$89527,2=$89528,-1=$89320,-2=$89321, -3=$89322/0/,$89529,,/WR2///235,,145/375,,110//"pomoc.html","9015")

DEF PRECODSKOK = (R1/0,1000/0/,$89530,"",$89068/LI3,WR2///235,,145/375,,110//"pomoc.html","9016")

DEF KOMENT = (S///,$89569,////235,,100/305,,235//"pomoc.html","9017")

DEF Slika = (I///,,,/wr1///0,0,250,330/0,320,25,2) 


VS8=("OK",,se1)
VS7=($89842,,se1)

OUTPUT(NCCODE2)
  "_GRINDING_WITH_MEASURING(""" BRTOC """," DBROJTOC "," NACBRUS "," SMER "," PREC0 "," PREC1 "," POZZ1 "," POZZ2 "," BROJMER "," BROJMERZ "," VAR15 "," VAR16 "," XSAFE "," ZSAFE "," KORDSYS "," OBLIK "," BRZINA "," HLADJENJE ", "ODSKOK", "PRECODSKOK",""" KOMENT  """)"
END_OUTPUT

PRESS(VS8)
  GC("NCCODE2")
  EXIT
END_PRESS

PRESS(VS7)
  EXIT
END_PRESS

LOAD
   slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< ".png"
END_LOAD

CHANGE(SMER)
   slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< ".png"
END_CHANGE

CHANGE(NACBRUS)
   slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< ".png"
END_CHANGE

CHANGE(OBLIK)
   slika.st = "\\sm" << NACBRUS+2*OBLIK+SMER<< ".png"
END_CHANGE

//END


//M(brusenjeAbriht/$89272)
;FB290 februar 2020




DEF NACBRUS = (I/* 0=$89152, 100=$89079, 200=$89081, 204=$89153, 214=$89202, 300=$89516, 304=$89518, 320=$89520,400=$89460/0/,$89000,,////235,,120/375,,150//"pomoc.html","9008");,810=$89522,820=$89523 ,900=$89631

DEF SMER = (I/* 0=$89191,1=$89192/0/,$89198,,/wr2///235,,120/375,,150)

DEF PREC0 = (R4/0,1000/50/$89100,$89101,"D1",/LI3,///235,,160/375,,60//"pomoc.html","9010"),
PREC1 = (R4/0,1000/50/$89100,,"D2",$89068/LI3,///465,,20/465,,110//"pomoc.html","9011")

DEF POZZ1 = (R4/-3000,3000/0/$89102,$89103,"Z1",/LI3,///235,,160/375,,60//"pomoc.html","9012"),
POZZ2 = (R4/-3000,3000/0/$89104,,"Z2",$89068/LI3,///465,,20/465,,110//"pomoc.html","9013")

DEF DefKonus = (IDD/* 0=$89235,32=$89236,64=$89237,96=$89238,128=$89239,160=$89240/0/,$89241,""/WR2///235,,120/375,,150)

DEF KonDuz = (R4/0,900/0/,$89237,"H",/wr2///235,,165/375,,60),
KonUgao = (R4/0,90/0/,,"α",$89067/wr2///465,,25/465,,110)

DEF Konusnost = (R4/0,90/0/,$89243,"1:",/wr2///235,,165/375,,60),
RazlikaPrec = (R4/0,900/0/,,"Δ",$89067/wr2///465,,25/465,,110)

DEF Izlaz1 = (R1/-99,99/0/,$89244,"S1",/wr2///235,,165/375,,60),
Izlaz2 = (R1/-99,99/0/,,"S2",$89068/wr2///465,,25/465,,110)


DEF VAR15 = (R4/-10,10/0/$89065,$89065,,/LI3,///235,,165/375,,60),
VAR25 = (R4/-10,10/0/,,,$89068/LI3,wr4///465,,18/465,,110)

DEF VAR16 = (R4/-10,10/0/$89066,$89066,,/LI3,///235,,165/375,,60),
VAR26 = (R4/-10,10/0/,,,$89068/LI3,wr4///465,,25/465,,110)

DEF XSAFE = (R4//0/,$89436,"X",////235,,165/375,,60),
ZSAFE = (R4//0/,,"Z",$89068/WR2///465,,25/465,,110)


DEF OBLIK = (IDD/* 0=$89401, 1=$89402/0/,$89400,,/wr2///235,,145/375,,100//"pomoc.html","9005")

DEF BRZINA = (R3/10,100/10/,$89063,"V",$89074/LI3,///235,,165/375,,110//"pomoc.html","9044")

DEF HLADJENJE = (IDD/10,15/12/,$89452,,$89067/WR2,ac2///235,,145/375,,110//"pomoc.html","9009")

DEF PRIPROG = (S///,$89848,////235,,110/375,,110//"pomoc.html","9017")

DEF KOMENT = (S///,$89569,////235,,100/305,,235//"pomoc.html","9017")

DEF BRTOC = (S//"krug1"/,$89779/wr4///235,,190/375,,95//"pomoc.html","9007")
DEF Izlazi = (IDD/1,9/1/,,"D"/wr4///500,5,20/500,5,40)

DEF Slika = (I///,,,/wr1///0,0,250,330/0,320,25,2) 


VS8=("OK",,se1)
VS7=($89842,,se1)

OUTPUT(NCCODE2)
  "_GRINDING_DRESSING(""" BRTOC """," IZLAZI "," NACBRUS "," SMER "," PREC0 "," PREC1 "," POZZ1 "," POZZ2 "," KONDUZ "," KONUGAO "," VAR15 "," VAR16 "," XSAFE "," ZSAFE "," DEFKONUS "," OBLIK "," BRZINA "," HLADJENJE ",""" PRIPROG  """,""" KOMENT  """)"
END_OUTPUT

PRESS(VS8)
  BRTOC=""
  Izlazi=(((10*Izlaz1))+1000) + (((10*Izlaz2))+1000)*10000
  GC("NCCODE2")
  EXIT
END_PRESS

PRESS(VS7)
  EXIT
END_PRESS

LOAD
   DefKonus = DefKonus BAND 224
   Izlaz1 = ((Izlazi mod 10000)-1000) / 10
   Izlaz2 = ((calc_floor(Izlazi / 10000)-1000))/10
   lb("Funkcije","cbrusenje2.com")
        call("Vidljivost")
END_LOAD

CHANGE(SMER)
        call("Vidljivost")
END_CHANGE

CHANGE(NACBRUS)
        call("Vidljivost")
END_CHANGE

CHANGE(OBLIK)
        call("Vidljivost")
END_CHANGE

CHANGE(DefKonus)
        call("Vidljivost")
END_CHANGE

CHANGE(Prec0)
        call("Vidljivost")
END_CHANGE

CHANGE(PozZ1)
        call("Vidljivost")
END_CHANGE

CHANGE(Prec1)
     If (Prec1.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(PozZ2)
     If (PozZ2.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(KonDuz)
     If (KonDuz.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(KonUgao)
     If (KonUgao.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(Konusnost)
     If (Konusnost.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

CHANGE(RazlikaPrec)
     If (RazlikaPrec.wr==2)
        call("Vidljivost")
     endif
END_CHANGE

//END
