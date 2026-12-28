target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v129 = alloca i32, align 4
  store i32 0, ptr %v129, align 4
  %t0 = call i32 @"??$answers@U?$Refuses@$0A@@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 1023
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v129, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v129, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$answers@U?$Refuses@$00@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 195
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v129, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v129, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$answers@U?$Refuses@$02@@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 1020
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v129, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v129, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$answers@U?$Holds@$00@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 195
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v129, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v129, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$answers@U?$Holds@$02@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 1020
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v129, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v129, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$answers@U?$Defaults@$00@@@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 131
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v129, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v129, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$answers@U?$Defaults@$02@@@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 956
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = load i32, ptr %v129, align 4
  %t27 = or i32 %t26, 64
  store i32 %t27, ptr %v129, align 4
  br label %L14
L14:
  %t28 = call i32 @"??$answers@UNeverEnds@@@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 803
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v129, align 4
  %t31 = or i32 %t30, 128
  store i32 %t31, ptr %v129, align 4
  br label %L16
L16:
  %t32 = call i32 @"??$answers@UHoldsNeverEnds@@@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 3
  br i1 %t33, label %L17, label %L18
L17:
  %t34 = load i32, ptr %v129, align 4
  %t35 = or i32 %t34, 256
  store i32 %t35, ptr %v129, align 4
  br label %L18
L18:
  %t36 = call i32 @"??$answers@UExplicit@@@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 412
  br i1 %t37, label %L19, label %L20
L19:
  %t38 = load i32, ptr %v129, align 4
  %t39 = or i32 %t38, 512
  store i32 %t39, ptr %v129, align 4
  br label %L20
L20:
  %t40 = xor i1 true, true
  br i1 %t40, label %L21, label %L22
L21:
  %t41 = load i32, ptr %v129, align 4
  %t42 = or i32 %t41, 1024
  store i32 %t42, ptr %v129, align 4
  br label %L22
L22:
  %t43 = call i32 @"??$answers@U?$FromNumbers@$0A@@@@@YAHXZ"()
  %t44 = icmp ne i32 %t43, 1023
  br i1 %t44, label %L23, label %L24
L23:
  %t45 = load i32, ptr %v129, align 4
  %t46 = or i32 %t45, 2048
  store i32 %t46, ptr %v129, align 4
  br label %L24
L24:
  %t47 = load i32, ptr %v129, align 4
  ret i32 %t47
}

define linkonce_odr dso_local i32 @"??$answers@U?$Refuses@$0A@@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v127, align 4
  %t14 = load i32, ptr %v127, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v127, align 4
  %t16 = load i32, ptr %v127, align 4
  %t17 = or i32 %t16, 256
  store i32 %t17, ptr %v127, align 4
  %t18 = load i32, ptr %v127, align 4
  %t19 = or i32 %t18, 512
  store i32 %t19, ptr %v127, align 4
  %t20 = load i32, ptr %v127, align 4
  ret i32 %t20
}

$"??$answers@U?$Refuses@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Refuses@$00@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 64
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 128
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  ret i32 %t8
}

$"??$answers@U?$Refuses@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Refuses@$02@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 8
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 64
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  %t11 = or i32 %t10, 128
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = or i32 %t12, 256
  store i32 %t13, ptr %v127, align 4
  %t14 = load i32, ptr %v127, align 4
  %t15 = or i32 %t14, 512
  store i32 %t15, ptr %v127, align 4
  %t16 = load i32, ptr %v127, align 4
  ret i32 %t16
}

$"??$answers@U?$Refuses@$02@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Holds@$00@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 64
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 128
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  ret i32 %t8
}

$"??$answers@U?$Holds@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Holds@$02@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 8
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 64
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  %t11 = or i32 %t10, 128
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = or i32 %t12, 256
  store i32 %t13, ptr %v127, align 4
  %t14 = load i32, ptr %v127, align 4
  %t15 = or i32 %t14, 512
  store i32 %t15, ptr %v127, align 4
  %t16 = load i32, ptr %v127, align 4
  ret i32 %t16
}

$"??$answers@U?$Holds@$02@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Defaults@$00@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 128
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  ret i32 %t6
}

$"??$answers@U?$Defaults@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Defaults@$02@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 8
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 128
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  %t11 = or i32 %t10, 256
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = or i32 %t12, 512
  store i32 %t13, ptr %v127, align 4
  %t14 = load i32, ptr %v127, align 4
  ret i32 %t14
}

$"??$answers@U?$Defaults@$02@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UNeverEnds@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 32
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 256
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 512
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  ret i32 %t10
}

$"??$answers@UNeverEnds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsNeverEnds@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  ret i32 %t4
}

$"??$answers@UHoldsNeverEnds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UExplicit@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 8
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 128
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 256
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  ret i32 %t10
}

$"??$answers@UExplicit@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$FromNumbers@$0A@@@@@YAHXZ"() comdat {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v127, align 4
  %t2 = load i32, ptr %v127, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v127, align 4
  %t6 = load i32, ptr %v127, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v127, align 4
  %t10 = load i32, ptr %v127, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v127, align 4
  %t14 = load i32, ptr %v127, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v127, align 4
  %t16 = load i32, ptr %v127, align 4
  %t17 = or i32 %t16, 256
  store i32 %t17, ptr %v127, align 4
  %t18 = load i32, ptr %v127, align 4
  %t19 = or i32 %t18, 512
  store i32 %t19, ptr %v127, align 4
  %t20 = load i32, ptr %v127, align 4
  ret i32 %t20
}

$"??$answers@U?$FromNumbers@$0A@@@@@YAHXZ" = comdat any

