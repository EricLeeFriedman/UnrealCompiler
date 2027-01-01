target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  store ptr @.str.0, ptr %v19, align 8
  store i32 0, ptr %v20, align 4
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %v21, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v20, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = load ptr, ptr %v21, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v20, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %v21, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v21, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v20, align 4
  %t14 = mul nsw i32 %t13, 100
  call void @"??__K_text@@YA?AUText@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @.str.1, i64 8)
  %t15 = getelementptr inbounds i8, ptr %m0, i64 8
  %t16 = load i64, ptr %t15, align 8
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"??__K_text@@YA?AUText@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i64 %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca i64, align 8
  store ptr %a0, ptr %v15, align 8
  store i64 %a1, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load i64, ptr %v16, align 8
  store i64 %t2, ptr %t1, align 8
  ret void
}

$"??__K_text@@YA?AUText@@PEBD_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [11 x i8] c"R\22(a\0A\22b\22)\22\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"R\22(x\0Ay)\22\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

