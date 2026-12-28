target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of_char@@YAHD@Z"(i8 %a0) {
L0:
  %v72 = alloca i8, align 1
  store i8 %a0, ptr %v72, align 1
  %t0 = load i8, ptr %v72, align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?of_int@@YAHH@Z"(i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca [8 x i8], align 4
  %v79 = alloca i32, align 4
  store i32 0, ptr %v77, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$pointers@HD@@YAHPEAHPEAD@Z"(ptr null, ptr null)
  %t1 = call i32 @"??$pointers@HD@@YAHPEAHPEAD@Z"(ptr %v77, ptr null)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$pointers@HHUD@@@@YAHPEAH0PEAUD@@@Z"(ptr null, ptr %v77, ptr %v78)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$pointers@UB@@$$CBUD@@@@YAHPEAUB@@PEBUD@@@Z"(ptr %v78, ptr %v78)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v79, align 4
  %t7 = load i32, ptr %v79, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = call i32 @"??$after_first@DHF@@YAHPEADPEAHPEAF@Z"(ptr null, ptr null, ptr null)
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v79, align 4
  %t11 = load i32, ptr %v79, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = call i32 @"??$pairs@HD@@YAHPEAU?$Pair@HH@@PEAU?$Pair@DH@@@Z"(ptr null, ptr null)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$numbers@$04$06@@YAHPEAU?$Number@$04@@PEAU?$Number@$06@@@Z"(ptr null, ptr null)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v79, align 4
  %t17 = load i32, ptr %v79, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = call i32 @"??$functions@HD@@YAHP6AHH@ZP6AHD@Z@Z"(ptr @"?of_int@@YAHH@Z", ptr @"?of_char@@YAHD@Z")
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$functions@HD@@YAHP6AHH@ZP6AHD@Z@Z"(ptr null, ptr @"?of_char@@YAHD@Z")
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v79, align 4
  %t23 = load i32, ptr %v79, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = call ptr @"??$?0PEAH@?$Any@D@@QEAA@PEAH@Z"(ptr %m0, ptr %v77)
  %t26 = load i32, ptr %m0, align 4
  %t27 = call ptr @"??$?0N@?$Any@H@@QEAA@N@Z"(ptr %m1, double 0x3FF8000000000000)
  %t28 = load i32, ptr %m1, align 4
  %t29 = call i32 @"??$converted@HD@@YAHU?$Any@H@@U?$Any@D@@@Z"(i32 %t28, i32 %t26)
  %t30 = add nsw i32 %t24, %t29
  store i32 %t30, ptr %v79, align 4
  %t31 = load i32, ptr %v79, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = call i32 @"??$members@UB@@@@YAHPEQB@@H@Z"(i32 0)
  %t34 = add nsw i32 %t32, %t33
  %t35 = call i32 @"??$members@UD@@@@YAHPEQD@@H@Z"(i32 0)
  %t36 = add nsw i32 %t34, %t35
  %t37 = call i32 @"??$members@UD@@UB@@@@YAHPEQD@@HPEQB@@H@Z"(i32 4, i32 -1)
  %t38 = add nsw i32 %t36, %t37
  ret i32 %t38
}

define linkonce_odr dso_local i32 @"??$pointers@HD@@YAHPEAHPEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$pointers@HD@@YAHPEAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pointers@HHUD@@@@YAHPEAH0PEAUD@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  store ptr %a2, ptr %v83, align 8
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$pointers@HHUD@@@@YAHPEAH0PEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pointers@UB@@$$CBUD@@@@YAHPEAUB@@PEBUD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$pointers@UB@@$$CBUD@@@@YAHPEAUB@@PEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$after_first@DHF@@YAHPEADPEAHPEAF@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v81, align 8
  store ptr %a2, ptr %v82, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = trunc i64 2 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$after_first@DHF@@YAHPEADPEAHPEAF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pairs@HD@@YAHPEAU?$Pair@HH@@PEAU?$Pair@DH@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$pairs@HD@@YAHPEAU?$Pair@HH@@PEAU?$Pair@DH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$numbers@$04$06@@YAHPEAU?$Number@$04@@PEAU?$Number@$06@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = add nsw i32 0, 5
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

$"??$numbers@$04$06@@YAHPEAU?$Number@$04@@PEAU?$Number@$06@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$functions@HD@@YAHP6AHH@ZP6AHD@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$functions@HD@@YAHP6AHH@ZP6AHD@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@?$Any@D@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0PEAH@?$Any@D@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@?$Any@H@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0N@?$Any@H@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$converted@HD@@YAHU?$Any@H@@U?$Any@D@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v81, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v82, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$converted@HD@@YAHU?$Any@H@@U?$Any@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$members@UB@@@@YAHPEQB@@H@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = mul nsw i32 %t3, 10
  %t5 = trunc i64 4 to i32
  %t6 = add nsw i32 0, %t5
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$members@UB@@@@YAHPEQB@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$members@UD@@@@YAHPEQD@@H@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = mul nsw i32 %t3, 10
  %t5 = trunc i64 8 to i32
  %t6 = add nsw i32 0, %t5
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$members@UD@@@@YAHPEQD@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$members@UD@@UB@@@@YAHPEQD@@HPEQB@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v81 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = load i32, ptr %v82, align 4
  %t5 = icmp ne i32 %t4, -1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = mul nsw i32 %t7, 10
  %t9 = trunc i64 8 to i32
  %t10 = add nsw i32 0, %t9
  %t11 = trunc i64 4 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"??$members@UD@@UB@@@@YAHPEQD@@HPEQB@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

