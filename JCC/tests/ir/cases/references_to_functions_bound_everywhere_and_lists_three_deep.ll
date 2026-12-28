target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plus_one@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?plus_two@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?plus_two@@YAHD@Z"(i8 %a0) {
L0:
  %v27 = alloca i8, align 1
  store i8 %a0, ptr %v27, align 1
  ret i32 100
}

define dso_local i32 @"?plus_three@@YAHH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local ptr @"?by_name@@YAA6AHH@ZXZ"() {
L0:
  ret ptr @"??$identity@H@@YAHH@Z"
}

define dso_local ptr @"?throwing@@YAA6AHH@ZXZ"() {
L0:
  ret ptr @"?plus_three@@YAHH@Z"
}

define dso_local i32 @"?use@@YAHA6AHH@Z@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call i32 %t0(i32 3)
  ret i32 %t1
}

define dso_local i32 @"?use_default@@YAHA6AHH@Z0@Z"(ptr %a0, ptr %a1) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [32 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [8 x i8], align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca [16 x i8], align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [8 x i8], align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 8, i1 false)
  store ptr @"?plus_three@@YAHH@Z", ptr %v58, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  store ptr @"??$identity@H@@YAHH@Z", ptr %v59, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store ptr @"?plus_three@@YAHH@Z", ptr %t0, align 8
  store ptr %t0, ptr %v60, align 8
  store ptr @"?plus_three@@YAHH@Z", ptr %v61, align 8
  %t1 = getelementptr inbounds i8, ptr %v61, i64 8
  store ptr @"??$identity@H@@YAHH@Z", ptr %t1, align 8
  %t2 = call ptr @"??0Made@@QEAA@XZ"(ptr %v62)
  store ptr @"?plus_three@@YAHH@Z", ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v63, ptr align 8 %m0, i64 8, i1 false)
  store ptr @"?plus_two@@YAHH@Z", ptr %v66, align 8
  %t3 = load ptr, ptr %v58, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = load ptr, ptr %v59, align 8
  %t6 = call i32 %t5(i32 2)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v60, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(i32 3)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v61, align 8
  %t15 = call i32 %t14(i32 4)
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v61, i64 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(i32 5)
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t16, %t20
  %t22 = load ptr, ptr %v62, align 8
  %t23 = call i32 %t22(i32 6)
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t21, %t24
  store i32 %t25, ptr %v67, align 4
  %t26 = call ptr @"?by_name@@YAA6AHH@ZXZ"()
  %t27 = call i32 %t26(i32 7)
  %t28 = call ptr @"?throwing@@YAA6AHH@ZXZ"()
  %t29 = call i32 %t28(i32 8)
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t27, %t30
  %t32 = call i32 @"?use@@YAHA6AHH@Z@Z"(ptr @"?plus_three@@YAHH@Z")
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?use@@YAHA6AHH@Z@Z"(ptr @"??$identity@H@@YAHH@Z")
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"?use_default@@YAHA6AHH@Z0@Z"(ptr @"?plus_three@@YAHH@Z", ptr @"??$identity@H@@YAHH@Z")
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr %v67, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v67, align 4
  %t42 = call i32 @"lambda.0"(ptr %v63)
  %t43 = load ptr, ptr %v66, align 8
  %t44 = call i32 %t43(i32 9)
  %t45 = mul nsw i32 %t44, 10000
  %t46 = add nsw i32 %t42, %t45
  store i32 1, ptr %m4, align 4
  %t47 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t47, align 4
  store ptr %m4, ptr %m3, align 8
  %t48 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t48, align 8
  %t49 = getelementptr inbounds i8, ptr %m3, i64 16
  store i32 3, ptr %m5, align 4
  store ptr %m5, ptr %t49, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  store i64 1, ptr %t50, align 8
  store ptr %m3, ptr %m2, align 8
  %t51 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t51, align 8
  %t52 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 4, ptr %m7, align 4
  store ptr %m7, ptr %m6, align 8
  %t53 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t53, align 8
  store ptr %m6, ptr %t52, align 8
  %t54 = getelementptr inbounds i8, ptr %t52, i64 8
  store i64 1, ptr %t54, align 8
  store ptr %m2, ptr %m1, align 8
  %t55 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t55, align 8
  %t56 = call i32 @"??$deep@H@@YAHU?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@@Z"(ptr %m1)
  %t57 = mul nsw i32 %t56, 100000
  %t58 = add nsw i32 %t46, %t57
  %t59 = load i32, ptr %v67, align 4
  %t60 = add nsw i32 %t59, %t58
  store i32 %t60, ptr %v67, align 4
  %t61 = load ptr, ptr %v60, align 8
  %t62 = icmp ne ptr %t61, null
  br i1 %t62, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t61, i64 8)
  br label %L2
L2:
  %t63 = load i32, ptr %v67, align 4
  ret i32 %t63
}

define linkonce_odr dso_local i32 @"??$identity@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

$"??$identity@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?plus_three@@YAHH@Z", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$deep@H@@YAHU?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call i64 @"?size@?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@QEBA_KXZ"(ptr %t0)
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = add i64 %t3, 4
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$deep@H@@YAHU?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@QEBA_KXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

