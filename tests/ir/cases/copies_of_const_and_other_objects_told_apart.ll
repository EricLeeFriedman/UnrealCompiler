target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?taken@@YAHUHoldsPlain@@UFromPlain@@UPlain@@@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v114 = alloca [4 x i8], align 4
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v114, align 4
  store i32 %a1, ptr %v115, align 4
  store i32 %a2, ptr %v116, align 4
  %t0 = load i32, ptr %v114, align 4
  %t1 = load i32, ptr %v115, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v116, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v119 = alloca i32, align 4
  %v120 = alloca [4 x i8], align 4
  %v121 = alloca [4 x i8], align 4
  %v122 = alloca [4 x i8], align 4
  store i32 0, ptr %v119, align 4
  %t0 = call i32 @"??$answers@UQuiet@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 134
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v119, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v119, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$answers@UPlain@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 182
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v119, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v119, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$answers@UHoldsQuiet@@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 135
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v119, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v119, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$answers@UHoldsPlain@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 255
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v119, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v119, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$answers@UFromPlain@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 255
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v119, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v119, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$answers@UFromOther@@@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v119, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v119, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$answers@U?$Refused@$0A@@@@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 0
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = load i32, ptr %v119, align 4
  %t27 = or i32 %t26, 64
  store i32 %t27, ptr %v119, align 4
  br label %L14
L14:
  %t28 = call i32 @"??$answers@UHoldsRefused@@@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 0
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v119, align 4
  %t31 = or i32 %t30, 128
  store i32 %t31, ptr %v119, align 4
  br label %L16
L16:
  %t32 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v120)
  %t33 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v121)
  %t34 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v122)
  %t35 = call ptr @"??0Plain@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v122)
  %t36 = load i32, ptr %m0, align 4
  %t37 = load i32, ptr %v121, align 4
  store i32 %t37, ptr %m1, align 4
  %t38 = load i32, ptr %m1, align 4
  %t39 = load i32, ptr %v120, align 4
  store i32 %t39, ptr %m2, align 4
  %t40 = load i32, ptr %m2, align 4
  %t41 = call i32 @"?taken@@YAHUHoldsPlain@@UFromPlain@@UPlain@@@Z"(i32 %t40, i32 %t38, i32 %t36)
  %t42 = icmp ne i32 %t41, 103
  br i1 %t42, label %L17, label %L18
L17:
  %t43 = load i32, ptr %v119, align 4
  %t44 = or i32 %t43, 256
  store i32 %t44, ptr %v119, align 4
  br label %L18
L18:
  %t45 = load i32, ptr %v122, align 4
  store i32 %t45, ptr %m3, align 4
  %t46 = load i32, ptr %m3, align 4
  %t47 = load i32, ptr %v121, align 4
  store i32 %t47, ptr %m4, align 4
  %t48 = load i32, ptr %m4, align 4
  %t49 = load i32, ptr %v120, align 4
  store i32 %t49, ptr %m5, align 4
  %t50 = load i32, ptr %m5, align 4
  %t51 = call i32 @"?taken@@YAHUHoldsPlain@@UFromPlain@@UPlain@@@Z"(i32 %t50, i32 %t48, i32 %t46)
  %t52 = icmp ne i32 %t51, 3
  br i1 %t52, label %L19, label %L20
L19:
  %t53 = load i32, ptr %v119, align 4
  %t54 = or i32 %t53, 512
  store i32 %t54, ptr %v119, align 4
  br label %L20
L20:
  %t55 = call i32 @"??$answers@UGreedy@@@@YAHXZ"()
  %t56 = icmp ne i32 %t55, 146
  br i1 %t56, label %L21, label %L22
L21:
  %t57 = load i32, ptr %v119, align 4
  %t58 = or i32 %t57, 1024
  store i32 %t58, ptr %v119, align 4
  br label %L22
L22:
  %t59 = call i32 @"??$answers@UHoldsGreedy@@@@YAHXZ"()
  %t60 = icmp ne i32 %t59, 155
  br i1 %t60, label %L23, label %L24
L23:
  %t61 = load i32, ptr %v119, align 4
  %t62 = or i32 %t61, 2048
  store i32 %t62, ptr %v119, align 4
  br label %L24
L24:
  %t63 = call i32 @"??$answers@UHalf@@@@YAHXZ"()
  %t64 = icmp ne i32 %t63, 0
  br i1 %t64, label %L25, label %L26
L25:
  %t65 = load i32, ptr %v119, align 4
  %t66 = or i32 %t65, 4096
  store i32 %t66, ptr %v119, align 4
  br label %L26
L26:
  %t67 = call i32 @"??$answers@UHoldsHalf@@@@YAHXZ"()
  %t68 = icmp ne i32 %t67, 64
  br i1 %t68, label %L27, label %L28
L27:
  %t69 = load i32, ptr %v119, align 4
  %t70 = or i32 %t69, 8192
  store i32 %t70, ptr %v119, align 4
  br label %L28
L28:
  %t71 = call i32 @"??$answers@UCached@@@@YAHXZ"()
  %t72 = icmp ne i32 %t71, 128
  br i1 %t72, label %L29, label %L30
L29:
  %t73 = load i32, ptr %v119, align 4
  %t74 = or i32 %t73, 16384
  store i32 %t74, ptr %v119, align 4
  br label %L30
L30:
  %t75 = call i32 @"??$given@UNoMove@@@@YAHXZ"()
  %t76 = icmp ne i32 %t75, 6
  br i1 %t76, label %L31, label %L32
L31:
  %t77 = load i32, ptr %v119, align 4
  %t78 = or i32 %t77, 32768
  store i32 %t78, ptr %v119, align 4
  br label %L32
L32:
  %t79 = load i32, ptr %v119, align 4
  ret i32 %t79
}

define linkonce_odr dso_local i32 @"??$answers@UQuiet@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 2
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 128
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  ret i32 %t6
}

$"??$answers@UQuiet@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UPlain@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 2
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 16
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = or i32 %t8, 128
  store i32 %t9, ptr %v54, align 4
  %t10 = load i32, ptr %v54, align 4
  ret i32 %t10
}

$"??$answers@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsQuiet@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = or i32 %t6, 128
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  ret i32 %t8
}

$"??$answers@UHoldsQuiet@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsPlain@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v54, align 4
  %t10 = load i32, ptr %v54, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v54, align 4
  %t12 = load i32, ptr %v54, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v54, align 4
  %t14 = load i32, ptr %v54, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v54, align 4
  %t16 = load i32, ptr %v54, align 4
  ret i32 %t16
}

$"??$answers@UHoldsPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UFromPlain@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v54, align 4
  %t10 = load i32, ptr %v54, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v54, align 4
  %t12 = load i32, ptr %v54, align 4
  %t13 = or i32 %t12, 64
  store i32 %t13, ptr %v54, align 4
  %t14 = load i32, ptr %v54, align 4
  %t15 = or i32 %t14, 128
  store i32 %t15, ptr %v54, align 4
  %t16 = load i32, ptr %v54, align 4
  ret i32 %t16
}

$"??$answers@UFromPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UFromOther@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  ret i32 %t0
}

$"??$answers@UFromOther@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Refused@$0A@@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  ret i32 %t0
}

$"??$answers@U?$Refused@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsRefused@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  ret i32 %t0
}

$"??$answers@UHoldsRefused@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Plain@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UGreedy@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 2
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 16
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 128
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  ret i32 %t6
}

$"??$answers@UGreedy@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsGreedy@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = or i32 %t4, 8
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = or i32 %t6, 16
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = or i32 %t8, 128
  store i32 %t9, ptr %v54, align 4
  %t10 = load i32, ptr %v54, align 4
  ret i32 %t10
}

$"??$answers@UHoldsGreedy@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHalf@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  ret i32 %t0
}

$"??$answers@UHalf@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsHalf@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 64
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  ret i32 %t2
}

$"??$answers@UHoldsHalf@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UCached@@@@YAHXZ"() comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = or i32 %t0, 128
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v54, align 4
  ret i32 %t2
}

$"??$answers@UCached@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@UNoMove@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  ret i32 %t6
}

$"??$given@UNoMove@@@@YAHXZ" = comdat any

