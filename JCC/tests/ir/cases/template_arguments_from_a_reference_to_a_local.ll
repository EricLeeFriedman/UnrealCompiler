target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?sizer@@3USizer@@B" = comdat any

@"?sizer@@3USizer@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

@"?hall@@3URoom@@A" = dso_local global [16 x i8] zeroinitializer, align 4

define dso_local i32 @"?of_parameters@@YAHURoom@@DPEAN@Z"(ptr %a0, i8 %a1, ptr %a2) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca i8, align 1
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store ptr %a2, ptr %v51, align 8
  %t0 = call i32 @"?value@?$Told@$0M@@@SAHXZ"()
  %t1 = call i32 @"?value@?$Told@$00@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?value@?$Told@$07@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v56, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v56, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [16 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [16 x i8], align 8
  %v61 = alloca i32, align 4
  store i32 1, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr @"?hall@@3URoom@@A", i64 12
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  %t2 = load i32, ptr %v54, align 4
  %t3 = getelementptr inbounds i8, ptr %v56, i64 12
  store i32 %t2, ptr %t3, align 4
  %t4 = load i32, ptr %v54, align 4
  store i32 %t4, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m0, i64 4, i1 false)
  store ptr %v54, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v56, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m1, i64 16, i1 false)
  %t6 = call i32 @"?five@@YAHAEBH@Z"(ptr %v54)
  %t7 = sext i32 %t6 to i64
  %t8 = call ptr @llvm.stacksave.p0()
  store ptr %t8, ptr %m2, align 8
  %v60 = alloca i32, i64 %t7, align 16
  %t9 = call i32 @"?value@?$Told@$04@@SAHXZ"()
  %t10 = call i32 @"?value@?$Told@$0BA@@@SAHXZ"()
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$twice@$0M@@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?value@?$Told@$04@@SAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?value@?$Told@$0BA@@@SAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v61, align 4
  %t19 = call i32 @"?value@?$Told@$03@@SAHXZ"()
  %t20 = mul nsw i32 %t19, 7
  %t21 = call i32 @"?value@?$Told@$0BA@@@SAHXZ"()
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t20, %t22
  %t24 = call i32 @"?value@?$Told@$0BE@@@SAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  %t26 = call i32 @"?value@?$Told@$0M@@@SAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v61, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v61, align 4
  %t30 = load i32, ptr %v54, align 4
  %t31 = mul nsw i32 %t30, 5
  switch i32 %t31, label %L3 [
    i32 5, label %L2
  ]
L2:
  %t32 = load i32, ptr %v61, align 4
  %t33 = add nsw i32 %t32, 1000
  store i32 %t33, ptr %v61, align 4
  br label %L1
L3:
  %t34 = load i32, ptr %v61, align 4
  %t35 = add nsw i32 %t34, 1
  store i32 %t35, ptr %v61, align 4
  br label %L1
L1:
  %t36 = load i32, ptr %v61, align 4
  %t37 = add nsw i32 %t36, 10000
  store i32 %t37, ptr %v61, align 4
  %t38 = load i32, ptr %v61, align 4
  %t39 = mul i64 %t7, 4
  %t40 = sext i32 %t38 to i64
  %t41 = add i64 %t40, %t39
  %t42 = call i32 @"??$generic@D@@YAHD@Z"(i8 99)
  %t43 = sext i32 %t42 to i64
  %t44 = add i64 %t41, %t43
  %t45 = call i32 @"??$generic@N@@YAHN@Z"(double 0x4000000000000000)
  %t46 = mul nsw i32 %t45, 13
  %t47 = sext i32 %t46 to i64
  %t48 = add i64 %t44, %t47
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v56, i64 16, i1 false)
  %t49 = call i32 @"?of_parameters@@YAHURoom@@DPEAN@Z"(ptr %m3, i8 99, ptr null)
  %t50 = mul nsw i32 %t49, 17
  %t51 = sext i32 %t50 to i64
  %t52 = add i64 %t48, %t51
  %t53 = call i32 @"lambda.0"(ptr %v58)
  %t54 = sext i32 %t53 to i64
  %t55 = add i64 %t52, %t54
  %t56 = call i32 @"lambda.1"(ptr %v59)
  %t57 = sext i32 %t56 to i64
  %t58 = add i64 %t55, %t57
  %t59 = trunc i64 %t58 to i32
  %t60 = load ptr, ptr %m2, align 8
  call void @llvm.stackrestore.p0(ptr %t60)
  ret i32 %t59
}

define linkonce_odr dso_local i32 @"?value@?$Told@$0M@@@SAHXZ"() comdat {
L0:
  ret i32 12
}

$"?value@?$Told@$0M@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$00@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?value@?$Told@$00@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$07@@SAHXZ"() comdat {
L0:
  ret i32 8
}

$"?value@?$Told@$07@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?five@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 5
}

$"?five@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$04@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?value@?$Told@$04@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$0BA@@@SAHXZ"() comdat {
L0:
  ret i32 16
}

$"?value@?$Told@$0BA@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$twice@$0M@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 12, 2
  ret i32 %t0
}

$"??$twice@$0M@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$03@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?value@?$Told@$03@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$0BE@@@SAHXZ"() comdat {
L0:
  ret i32 20
}

$"?value@?$Told@$0BE@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$generic@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v45 = alloca i8, align 1
  %v48 = alloca i8, align 1
  store i8 %a0, ptr %v45, align 1
  %t0 = load i8, ptr %v45, align 1
  store i8 %t0, ptr %v48, align 1
  %t1 = call i32 @"?value@?$Told@$00@@SAHXZ"()
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
L1:
  %t3 = call i32 @"?value@?$Told@$01@@SAHXZ"()
  ret i32 %t3
}

$"??$generic@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$generic@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v45 = alloca double, align 8
  %v48 = alloca double, align 8
  store double %a0, ptr %v45, align 8
  %t0 = load double, ptr %v45, align 8
  store double %t0, ptr %v48, align 8
  %t1 = call i32 @"?value@?$Told@$08@@SAHXZ"()
  ret i32 %t1
}

$"??$generic@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$01@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?value@?$Told@$01@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$08@@SAHXZ"() comdat {
L0:
  ret i32 9
}

$"?value@?$Told@$08@@SAHXZ" = comdat any

@"static.57.0" = internal global [16 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

