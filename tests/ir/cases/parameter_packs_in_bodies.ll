target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  store i32 %a2, ptr %v30, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v30, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?mix@@YAHHNPEBD@Z"(i32 %a0, double %a1, ptr %a2) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca double, align 8
  %v34 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store double %a1, ptr %v33, align 8
  store ptr %a2, ptr %v34, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = load double, ptr %v33, align 8
  %t2 = sitofp i32 2 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  %t6 = load ptr, ptr %v34, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?take@@YAHAEBUP@@AEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v43, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v87 = alloca [32 x i8], align 1
  %v88 = alloca i32, align 4
  %v89 = alloca [8 x i8], align 4
  %v90 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store i32 0, ptr %v88, align 4
  %t0 = call ptr @"??0P@@QEAA@HH@Z"(ptr %v89, i32 3, i32 4)
  store ptr @.str.0, ptr %v90, align 8
  %t1 = call i32 @"??$printed@HPEBDH@@YAHPEADPEBDH1H@Z"(ptr %v87, ptr @.str.1, i32 12, ptr @.str.2, i32 345)
  store i32 %t1, ptr %v91, align 4
  %t2 = call i32 @"??$pass@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  store i32 5, ptr %m0, align 4
  store double 0x4004000000000000, ptr %m1, align 8
  %t3 = call i32 @"??$pass_ref@HNPEBD@@YAHAEBHAEBNAEBQEBD@Z"(ptr %m0, ptr %m1, ptr %v90)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$forwarded@AEAUP@@AEAH@@YAHAEAUP@@AEAH@Z"(ptr %v89, ptr %v88)
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v88, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$converted@NDJ@@YAHNDJ@Z"(double 0x3FFE666666666666, i8 97, i32 3)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$count@$$V@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$count@HND@@YAHHND@Z"(i32 1, double 0x4000000000000000, i8 99)
  %t16 = mul nsw i32 %t15, 11
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"??$with_fixed@HHH@@YAHHHHH@Z"(i32 2, i32 4, i32 5, i32 6)
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"??$doubled@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t21 = add nsw i32 %t19, %t20
  %t22 = load i32, ptr %v91, align 4
  %t23 = mul nsw i32 %t22, 13
  %t24 = add nsw i32 %t21, %t23
  %t25 = sext i32 0 to i64
  %t26 = getelementptr inbounds i8, ptr %v87, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = add nsw i32 %t24, %t28
  %t30 = sext i32 3 to i64
  %t31 = getelementptr inbounds i8, ptr %v87, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t29, %t33
  %t35 = sext i32 7 to i64
  %t36 = getelementptr inbounds i8, ptr %v87, i64 %t35
  %t37 = load i8, ptr %t36, align 1
  %t38 = sext i8 %t37 to i32
  %t39 = add nsw i32 %t34, %t38
  %t40 = call i32 @"??$combine@$$V@@YAHI@Z"(i32 7)
  %t41 = add nsw i32 %t39, %t40
  %t42 = call i32 @"??$combine@HHH@@YAHIHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  %t43 = add nsw i32 %t41, %t42
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v41, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printed@HPEBDH@@YAHPEADPEBDH1H@Z"(ptr %a0, ptr %a1, i32 %a2, ptr %a3, i32 %a4) comdat {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v93 = alloca i32, align 4
  %v94 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %a0, ptr %v76, align 8
  store ptr %a1, ptr %v77, align 8
  store i32 %a2, ptr %v93, align 4
  store ptr %a3, ptr %v94, align 8
  store i32 %a4, ptr %v95, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = sext i32 32 to i64
  %t2 = load ptr, ptr %v77, align 8
  %t3 = load i32, ptr %v93, align 4
  %t4 = load ptr, ptr %v94, align 8
  %t5 = load i32, ptr %v95, align 4
  %t6 = call i32 (ptr, i64, ptr, ...) @"snprintf"(ptr %t0, i64 %t1, ptr %t2, i32 %t3, ptr %t4, i32 %t5)
  ret i32 %t6
}

$"??$printed@HPEBDH@@YAHPEADPEBDH1H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pass@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  store i32 %a1, ptr %v94, align 4
  store i32 %a2, ptr %v95, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = load i32, ptr %v94, align 4
  %t2 = load i32, ptr %v95, align 4
  %t3 = call i32 @"?sum3@@YAHHHH@Z"(i32 %t0, i32 %t1, i32 %t2)
  ret i32 %t3
}

$"??$pass@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pass_ref@HNPEBD@@YAHAEBHAEBNAEBQEBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  store ptr %a2, ptr %v95, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v94, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %v95, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 @"?mix@@YAHHNPEBD@Z"(i32 %t1, double %t3, ptr %t5)
  ret i32 %t6
}

$"??$pass_ref@HNPEBD@@YAHAEBHAEBNAEBQEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$forwarded@AEAUP@@AEAH@@YAHAEAUP@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = call ptr @"??$fwd@AEAUP@@@@YAAEAUP@@AEAU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v94, align 8
  %t3 = call ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %t2)
  %t4 = call i32 @"?take@@YAHAEBUP@@AEAH@Z"(ptr %t1, ptr %t3)
  ret i32 %t4
}

$"??$forwarded@AEAUP@@AEAH@@YAHAEAUP@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$converted@NDJ@@YAHNDJ@Z"(double %a0, i8 %a1, i32 %a2) comdat {
L0:
  %v93 = alloca double, align 8
  %v94 = alloca i8, align 1
  %v95 = alloca i32, align 4
  store double %a0, ptr %v93, align 8
  store i8 %a1, ptr %v94, align 1
  store i32 %a2, ptr %v95, align 4
  %t0 = load double, ptr %v93, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = load i8, ptr %v94, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = load i32, ptr %v95, align 4
  %t5 = call i32 @"?sum3@@YAHHHH@Z"(i32 %t1, i32 %t3, i32 %t4)
  ret i32 %t5
}

$"??$converted@NDJ@@YAHNDJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@$$V@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = trunc i64 0 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$count@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@HND@@YAHHND@Z"(i32 %a0, double %a1, i8 %a2) comdat {
L0:
  %v93 = alloca i32, align 4
  %v94 = alloca double, align 8
  %v95 = alloca i8, align 1
  store i32 %a0, ptr %v93, align 4
  store double %a1, ptr %v94, align 8
  store i8 %a2, ptr %v95, align 1
  %t0 = trunc i64 3 to i32
  %t1 = trunc i64 3 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$count@HND@@YAHHND@Z" = comdat any

define linkonce_odr dso_local i32 @"??$with_fixed@HHH@@YAHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v67 = alloca i32, align 4
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v93, align 4
  store i32 %a2, ptr %v94, align 4
  store i32 %a3, ptr %v95, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v93, align 4
  %t3 = load i32, ptr %v94, align 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = call i32 @"?sum3@@YAHHHH@Z"(i32 %t2, i32 %t3, i32 %t4)
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$with_fixed@HHH@@YAHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$doubled@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  store i32 %a1, ptr %v94, align 4
  store i32 %a2, ptr %v95, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load i32, ptr %v94, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load i32, ptr %v95, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = call i32 @"?sum3@@YAHHHH@Z"(i32 %t1, i32 %t3, i32 %t5)
  ret i32 %t6
}

$"??$doubled@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$combine@$$V@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  ret i32 %t0
}

$"??$combine@$$V@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$combine@HHH@@YAHIHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v82 = alloca i32, align 4
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v93, align 4
  store i32 %a2, ptr %v94, align 4
  store i32 %a3, ptr %v95, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v93, align 4
  %t3 = load i32, ptr %v94, align 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = call i32 @"?sum3@@YAHHHH@Z"(i32 %t2, i32 %t3, i32 %t4)
  %t6 = add i32 %t1, %t5
  store i32 %t6, ptr %v82, align 4
  %t7 = load i32, ptr %v82, align 4
  ret i32 %t7
}

$"??$combine@HHH@@YAHIHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUP@@@@YAAEAUP@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

$"??$fwd@AEAUP@@@@YAAEAUP@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@@YAAEAHAEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"%d-%s-%d\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare dso_local i32 @"snprintf"(ptr, i64, ptr, ...)

