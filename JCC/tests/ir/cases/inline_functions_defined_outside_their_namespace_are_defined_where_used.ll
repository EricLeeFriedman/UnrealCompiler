target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?H1@NS@@YAIH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 3, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 3, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 4, ptr %v51, align 4
  %t0 = call zeroext i1 @"??8Core@UE@@YA_NAEBVFVersePath@01@0@Z"(ptr %v49, ptr %v50)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call zeroext i1 @"??9Core@UE@@YA_NAEBVFVersePath@01@0@Z"(ptr %v49, ptr %v51)
  br label %L2
L2:
  %t2 = phi i1 [ false, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = call i32 @"?GetTypeHash@Core@UE@@YAIAEBVFVersePath@12@@Z"(ptr %v51)
  %t4 = icmp eq i32 %t3, 28
  br label %L4
L4:
  %t5 = phi i1 [ false, %L2 ], [ %t4, %L3 ]
  br i1 %t5, label %L5, label %L6
L5:
  %t6 = call i32 @"?H1@NS@@YAIH@Z"(i32 1)
  %t7 = call i32 @"?H2@NS@@YAIH@Z"(i32 2)
  %t8 = add i32 %t6, %t7
  %t9 = call i32 @"?H3@NS@@YAIH@Z"(i32 3)
  %t10 = add i32 %t8, %t9
  %t11 = icmp eq i32 %t10, 14
  br label %L6
L6:
  %t12 = phi i1 [ false, %L4 ], [ %t11, %L5 ]
  %t13 = zext i1 %t12 to i8
  store i8 %t13, ptr %v52, align 1
  %t14 = load i8, ptr %v52, align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t16 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t16
}

define linkonce_odr dso_local zeroext i1 @"??8Core@UE@@YA_NAEBVFVersePath@01@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Core@UE@@YA_NAEBVFVersePath@01@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Core@UE@@YA_NAEBVFVersePath@01@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call zeroext i1 @"??8Core@UE@@YA_NAEBVFVersePath@01@0@Z"(ptr %t1, ptr %t0)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9Core@UE@@YA_NAEBVFVersePath@01@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetTypeHash@Core@UE@@YAIAEBVFVersePath@12@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul i32 %t1, 7
  ret i32 %t2
}

$"?GetTypeHash@Core@UE@@YAIAEBVFVersePath@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?H2@NS@@YAIH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?H2@NS@@YAIH@Z" = comdat any

define linkonce_odr dso_local i32 @"?H3@NS@@YAIH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?H3@NS@@YAIH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

