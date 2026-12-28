target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca i32, align 4
  store i32 0, ptr %v62, align 4
  %t0 = call i32 @"??$answers@UExplicit@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 68
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v62, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v62, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$answers@UExplicitButMoves@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 85
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v62, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v62, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$answers@UMoves@@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 85
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v62, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v62, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$answers@U?$Refused@$0A@@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 68
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v62, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v62, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$answers@U?$Refused@$00@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 1023
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v62, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v62, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$answers@H@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 1023
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v62, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v62, align 4
  br label %L12
L12:
  %t24 = load i32, ptr %v62, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$answers@UExplicit@@@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 64
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  ret i32 %t4
}

$"??$answers@UExplicit@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UExplicitButMoves@@@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v44, align 4
  %t6 = load i32, ptr %v44, align 4
  %t7 = or i32 %t6, 64
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  ret i32 %t8
}

$"??$answers@UExplicitButMoves@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UMoves@@@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v44, align 4
  %t6 = load i32, ptr %v44, align 4
  %t7 = or i32 %t6, 64
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  ret i32 %t8
}

$"??$answers@UMoves@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Refused@$0A@@@@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 64
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  ret i32 %t4
}

$"??$answers@U?$Refused@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Refused@$00@@@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v44, align 4
  %t6 = load i32, ptr %v44, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v44, align 4
  %t10 = load i32, ptr %v44, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v44, align 4
  %t12 = load i32, ptr %v44, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v44, align 4
  %t14 = load i32, ptr %v44, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v44, align 4
  %t16 = load i32, ptr %v44, align 4
  %t17 = or i32 %t16, 256
  store i32 %t17, ptr %v44, align 4
  %t18 = load i32, ptr %v44, align 4
  %t19 = or i32 %t18, 512
  store i32 %t19, ptr %v44, align 4
  %t20 = load i32, ptr %v44, align 4
  ret i32 %t20
}

$"??$answers@U?$Refused@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@H@@YAHXZ"() comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v44, align 4
  %t4 = load i32, ptr %v44, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v44, align 4
  %t6 = load i32, ptr %v44, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v44, align 4
  %t10 = load i32, ptr %v44, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v44, align 4
  %t12 = load i32, ptr %v44, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v44, align 4
  %t14 = load i32, ptr %v44, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v44, align 4
  %t16 = load i32, ptr %v44, align 4
  %t17 = or i32 %t16, 256
  store i32 %t17, ptr %v44, align 4
  %t18 = load i32, ptr %v44, align 4
  %t19 = or i32 %t18, 512
  store i32 %t19, ptr %v44, align 4
  %t20 = load i32, ptr %v44, align 4
  ret i32 %t20
}

$"??$answers@H@@YAHXZ" = comdat any

