target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHPEAUobj@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call ptr @"??$wash@Uobj@@@@YAPEAUobj@@PEAU0@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = call ptr @"??$addr@H@@YAPEAHAEAH@Z"(ptr %v24)
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = call i32 @llvm.ctpop.i32(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?h@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call i64 @strlen(ptr %t0)
  %t2 = load ptr, ptr %v26, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp eq i32 %t6, 1
  %t8 = zext i1 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L1, label %L2, !prof !{!"branch_weights", i32 2000, i32 1}
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t11 = sext i32 %t10 to i64
  %t12 = add i64 %t1, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define dso_local void @"?t@@YAXPEAXPEBX@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = sext i32 8 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %t0, ptr %t1, i64 %t2, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i64, align 8
  %v35 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 4, ptr %v33, align 4
  %t0 = sext i32 77 to i64
  store i64 %t0, ptr %v34, align 8
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v35, align 8
  call void @"?t@@YAXPEAXPEBX@Z"(ptr %v35, ptr %v34)
  %t2 = call i32 @"?f@@YAHPEAUobj@@@Z"(ptr %v33)
  %t3 = call i32 @"?g@@YAHH@Z"(i32 7)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?h@@YAHPEBD@Z"(ptr @.str.0)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i64, ptr %v35, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$wash@Uobj@@@@YAPEAUobj@@PEAU0@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

$"??$wash@Uobj@@@@YAPEAUobj@@PEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$addr@H@@YAPEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$addr@H@@YAPEAHAEAH@Z" = comdat any

declare i32 @llvm.ctpop.i32(i32)

declare i64 @strlen(ptr)

@.str.0 = private unnamed_addr constant [4 x i8] c"\01ab\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

