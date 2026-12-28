target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gl@@3PAP6AHH@ZA" = dso_local global [5 x ptr] [ptr @"?g@v1@A@@YAHH@Z", ptr @"?g@v1@A@@YAHH@Z", ptr @"?g@v1@A@@YAHH@Z", ptr @"?g@v1@A@@YAHH@Z", ptr @"?k@v@D@@YAHH@Z"], align 16

@"?gc@@3PAP6AHD@ZA" = dso_local global [2 x ptr] [ptr @"?g@v2@v1@A@@YAHD@Z", ptr @"?g@v2@v1@A@@YAHD@Z"], align 16

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?g@v1@A@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 5
}

define dso_local i32 @"?g@v2@v1@A@@YAHD@Z"(i8 %a0) {
L0:
  %v16 = alloca i8, align 1
  store i8 %a0, ptr %v16, align 1
  ret i32 1
}

define dso_local i32 @"?g@A@@YAHJ@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret i32 6
}

define dso_local i32 @"?k@v@D@@YAHH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 7
}

define dso_local i32 @"?k@e@D@@YAHJ@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 8
}

define dso_local i32 @"?ci@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 %t0(i32 0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?gl@@3PAP6AHH@ZA", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"?gl@@3PAP6AHH@ZA", i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr @"?gl@@3PAP6AHH@ZA", i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = sext i32 3 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr @"?gl@@3PAP6AHH@ZA", i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = sext i32 4 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr @"?gl@@3PAP6AHH@ZA", i64 %t21
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call i32 %t23(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr @"?gc@@3PAP6AHD@ZA", i64 %t26
  %t28 = load ptr, ptr %t27, align 8
  %t29 = trunc i32 0 to i8
  %t30 = call i32 %t28(i8 %t29)
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr @"?gc@@3PAP6AHD@ZA", i64 %t32
  %t34 = load ptr, ptr %t33, align 8
  %t35 = trunc i32 0 to i8
  %t36 = call i32 %t34(i8 %t35)
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = call i32 @"?ci@@YAHP6AHH@Z@Z"(ptr @"?g@v1@A@@YAHH@Z")
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = call i32 @"?ci@@YAHP6AHH@Z@Z"(ptr @"?g@v1@A@@YAHH@Z")
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call i32 @"?ci@@YAHP6AHH@Z@Z"(ptr @"?g@v1@A@@YAHH@Z")
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = call i32 @"?ci@@YAHP6AHH@Z@Z"(ptr @"?k@v@D@@YAHH@Z")
  call void @"?told@@YAXH@Z"(i32 %t40)
  %t41 = call i32 @"?with1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t41)
  %t42 = call i32 @"?with2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t42)
  %t43 = call i32 @"?with3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t43)
  %t44 = call i32 @"?g@v1@A@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t44)
  %t45 = call i32 @"?g@v2@v1@A@@YAHD@Z"(i8 97)
  call void @"?told@@YAXH@Z"(i32 %t45)
  %t46 = call i32 @"?g@v1@A@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t46)
  %t47 = call i32 @"?k@v@D@@YAHH@Z"(i32 2)
  call void @"?told@@YAXH@Z"(i32 %t47)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v52, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal i32 @"?with1@@YAHXZ"() {
L0:
  %v44 = alloca ptr, align 8
  store ptr @"?g@v1@A@@YAHH@Z", ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 %t0(i32 0)
  ret i32 %t1
}

define internal i32 @"?with2@@YAHXZ"() {
L0:
  %v47 = alloca ptr, align 8
  store ptr @"?g@v2@v1@A@@YAHD@Z", ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = trunc i32 0 to i8
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

define internal i32 @"?with3@@YAHXZ"() {
L0:
  %v50 = alloca ptr, align 8
  store ptr @"?g@A@@YAHJ@Z", ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 %t0(i32 0)
  ret i32 %t1
}

