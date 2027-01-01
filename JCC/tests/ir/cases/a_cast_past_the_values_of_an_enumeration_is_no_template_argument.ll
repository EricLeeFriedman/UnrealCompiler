target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$mask@W4two@@@@YAHXZ"()
  %t1 = call i32 @"??$mask@W4five@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$mask@W4below@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$mask@W4none@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 11
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$mask@W4typed@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 13
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$mask@W4scoped@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 17
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?names@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$length@$0A@$00$01$02$03$04$05$06$07$08$09$0L@$0M@$0N@$0O@$0P@$0BA@$0BB@$0BC@$0BD@$0BE@$0BF@$0BG@$0BH@$0BI@$0BJ@$0BK@$0BL@$0BM@$0BN@$0BO@$0BP@$0CA@$0CB@$0CC@$0CD@$0CE@$0CF@$0CG@$0CH@$0CI@$0CJ@$0CK@$0CL@$0CM@$0CN@$0CO@$0CP@$0DA@$0DB@$0DC@$0DD@$0DE@$0DF@$0DG@$0DH@$0DI@$0DJ@$0DK@$0DL@$0DM@$0DN@$0DO@$0DP@$0EA@$0EB@$0EC@$0ED@$0EE@$0EF@$0EG@$0EH@$0EI@$0EJ@$0EK@$0EL@$0EM@$0EN@$0EO@$0EP@$0FA@$0FB@$0FC@$0FD@$0FE@$0FF@$0FG@$0FH@$0FI@$0FJ@$0FK@$0FL@$0FM@$0FN@$0FO@$0FP@$0GA@$0GB@$0GC@$0GD@$0GE@$0GF@$0GG@$0GH@$0GI@$0GJ@$0GK@$0GL@$0GM@$0GN@$0GO@$0GP@$0HA@$0HB@$0HC@$0HD@$0HE@$0HF@$0HG@$0HH@$0HI@$0HJ@$0HK@$0HL@$0HM@$0HN@$0HO@$0HP@$0IA@$0IB@$0IC@$0ID@$0IE@$0IF@$0IG@$0IH@$0II@$0IJ@$0IK@$0IL@$0IM@$0IN@$0IO@$0IP@$0JA@$0JB@$0JC@$0JD@$0JE@$0JF@$0JG@$0JH@$0JI@$0JJ@$0JK@$0JL@$0JM@$0JN@$0JO@$0JP@$0KA@$0KB@$0KC@$0KD@$0KE@$0KF@$0KG@$0KH@$0KI@$0KJ@$0KK@$0KL@$0KM@$0KN@$0KO@$0KP@$0LA@$0LB@$0LC@$0LD@$0LE@$0LF@$0LG@$0LH@$0LI@$0LJ@$0LK@$0LL@$0LM@$0LN@$0LO@$0LP@$0MA@$0MB@$0MC@$0MD@$0ME@$0MF@$0MG@$0MH@$0MI@$0MJ@$0MK@$0ML@$0MM@$0MN@$0MO@$0MP@$0NA@$0NB@$0NC@$0ND@$0NE@$0NF@$0NG@$0NH@$0NI@$0NJ@$0NK@$0NL@$0NM@$0NN@$0NO@$0NP@$0OA@$0OB@$0OC@$0OD@$0OE@$0OF@$0OG@$0OH@$0OI@$0OJ@$0OK@$0OL@$0OM@$0ON@$0OO@$0OP@$0PA@$0PB@$0PC@$0PD@$0PE@$0PF@$0PG@$0PH@$0PI@$0PJ@$0PK@$0PL@$0PM@$0PN@$0PO@$0PP@@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$mask@W4two@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 false to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4two@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mask@W4five@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4five@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mask@W4below@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4below@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mask@W4none@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 false to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4none@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mask@W4typed@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 true to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4typed@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mask@W4scoped@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 true to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$mask@W4scoped@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$length@$0A@$00$01$02$03$04$05$06$07$08$09$0L@$0M@$0N@$0O@$0P@$0BA@$0BB@$0BC@$0BD@$0BE@$0BF@$0BG@$0BH@$0BI@$0BJ@$0BK@$0BL@$0BM@$0BN@$0BO@$0BP@$0CA@$0CB@$0CC@$0CD@$0CE@$0CF@$0CG@$0CH@$0CI@$0CJ@$0CK@$0CL@$0CM@$0CN@$0CO@$0CP@$0DA@$0DB@$0DC@$0DD@$0DE@$0DF@$0DG@$0DH@$0DI@$0DJ@$0DK@$0DL@$0DM@$0DN@$0DO@$0DP@$0EA@$0EB@$0EC@$0ED@$0EE@$0EF@$0EG@$0EH@$0EI@$0EJ@$0EK@$0EL@$0EM@$0EN@$0EO@$0EP@$0FA@$0FB@$0FC@$0FD@$0FE@$0FF@$0FG@$0FH@$0FI@$0FJ@$0FK@$0FL@$0FM@$0FN@$0FO@$0FP@$0GA@$0GB@$0GC@$0GD@$0GE@$0GF@$0GG@$0GH@$0GI@$0GJ@$0GK@$0GL@$0GM@$0GN@$0GO@$0GP@$0HA@$0HB@$0HC@$0HD@$0HE@$0HF@$0HG@$0HH@$0HI@$0HJ@$0HK@$0HL@$0HM@$0HN@$0HO@$0HP@$0IA@$0IB@$0IC@$0ID@$0IE@$0IF@$0IG@$0IH@$0II@$0IJ@$0IK@$0IL@$0IM@$0IN@$0IO@$0IP@$0JA@$0JB@$0JC@$0JD@$0JE@$0JF@$0JG@$0JH@$0JI@$0JJ@$0JK@$0JL@$0JM@$0JN@$0JO@$0JP@$0KA@$0KB@$0KC@$0KD@$0KE@$0KF@$0KG@$0KH@$0KI@$0KJ@$0KK@$0KL@$0KM@$0KN@$0KO@$0KP@$0LA@$0LB@$0LC@$0LD@$0LE@$0LF@$0LG@$0LH@$0LI@$0LJ@$0LK@$0LL@$0LM@$0LN@$0LO@$0LP@$0MA@$0MB@$0MC@$0MD@$0ME@$0MF@$0MG@$0MH@$0MI@$0MJ@$0MK@$0ML@$0MM@$0MN@$0MO@$0MP@$0NA@$0NB@$0NC@$0ND@$0NE@$0NF@$0NG@$0NH@$0NI@$0NJ@$0NK@$0NL@$0NM@$0NN@$0NO@$0NP@$0OA@$0OB@$0OC@$0OD@$0OE@$0OF@$0OG@$0OH@$0OI@$0OJ@$0OK@$0OL@$0OM@$0ON@$0OO@$0OP@$0PA@$0PB@$0PC@$0PD@$0PE@$0PF@$0PG@$0PH@$0PI@$0PJ@$0PK@$0PL@$0PM@$0PN@$0PO@$0PP@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 15530 to i32
  ret i32 %t0
}

$"??$length@$0A@$00$01$02$03$04$05$06$07$08$09$0L@$0M@$0N@$0O@$0P@$0BA@$0BB@$0BC@$0BD@$0BE@$0BF@$0BG@$0BH@$0BI@$0BJ@$0BK@$0BL@$0BM@$0BN@$0BO@$0BP@$0CA@$0CB@$0CC@$0CD@$0CE@$0CF@$0CG@$0CH@$0CI@$0CJ@$0CK@$0CL@$0CM@$0CN@$0CO@$0CP@$0DA@$0DB@$0DC@$0DD@$0DE@$0DF@$0DG@$0DH@$0DI@$0DJ@$0DK@$0DL@$0DM@$0DN@$0DO@$0DP@$0EA@$0EB@$0EC@$0ED@$0EE@$0EF@$0EG@$0EH@$0EI@$0EJ@$0EK@$0EL@$0EM@$0EN@$0EO@$0EP@$0FA@$0FB@$0FC@$0FD@$0FE@$0FF@$0FG@$0FH@$0FI@$0FJ@$0FK@$0FL@$0FM@$0FN@$0FO@$0FP@$0GA@$0GB@$0GC@$0GD@$0GE@$0GF@$0GG@$0GH@$0GI@$0GJ@$0GK@$0GL@$0GM@$0GN@$0GO@$0GP@$0HA@$0HB@$0HC@$0HD@$0HE@$0HF@$0HG@$0HH@$0HI@$0HJ@$0HK@$0HL@$0HM@$0HN@$0HO@$0HP@$0IA@$0IB@$0IC@$0ID@$0IE@$0IF@$0IG@$0IH@$0II@$0IJ@$0IK@$0IL@$0IM@$0IN@$0IO@$0IP@$0JA@$0JB@$0JC@$0JD@$0JE@$0JF@$0JG@$0JH@$0JI@$0JJ@$0JK@$0JL@$0JM@$0JN@$0JO@$0JP@$0KA@$0KB@$0KC@$0KD@$0KE@$0KF@$0KG@$0KH@$0KI@$0KJ@$0KK@$0KL@$0KM@$0KN@$0KO@$0KP@$0LA@$0LB@$0LC@$0LD@$0LE@$0LF@$0LG@$0LH@$0LI@$0LJ@$0LK@$0LL@$0LM@$0LN@$0LO@$0LP@$0MA@$0MB@$0MC@$0MD@$0ME@$0MF@$0MG@$0MH@$0MI@$0MJ@$0MK@$0ML@$0MM@$0MN@$0MO@$0MP@$0NA@$0NB@$0NC@$0ND@$0NE@$0NF@$0NG@$0NH@$0NI@$0NJ@$0NK@$0NL@$0NM@$0NN@$0NO@$0NP@$0OA@$0OB@$0OC@$0OD@$0OE@$0OF@$0OG@$0OH@$0OI@$0OJ@$0OK@$0OL@$0OM@$0ON@$0OO@$0OP@$0PA@$0PB@$0PC@$0PD@$0PE@$0PF@$0PG@$0PH@$0PI@$0PJ@$0PK@$0PL@$0PM@$0PN@$0PO@$0PP@@@YAHXZ" = comdat any

