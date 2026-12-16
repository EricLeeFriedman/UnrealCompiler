target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [4 x i8], align 2
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %v27 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"??$sizes@D$02$02@@YAHAEAY02$$CBDAEAY02$$CBI@Z"(ptr @.str.0, ptr %m0)
  store i32 %t2, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %m1, i8 0, i64 4, i1 false)
  %t3 = trunc i32 55295 to i16
  store i16 %t3, ptr %m1, align 2
  %t4 = getelementptr inbounds i8, ptr %m1, i64 2
  %t5 = trunc i32 55296 to i16
  store i16 %t5, ptr %t4, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 7, ptr %m2, align 4
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = call i32 @"??$sizes@_W$01$01@@YAHAEAY01$$CB_WAEAY01$$CBI@Z"(ptr %m1, ptr %m2)
  %t8 = load i32, ptr %v27, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  store i32 4, ptr %m3, align 4
  %t10 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 5, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 6, ptr %t11, align 4
  %t12 = call i32 @"??$sum@I$02@@YAHAEAY02$$CBI@Z"(ptr %m3)
  %t13 = load i32, ptr %v27, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v27, align 4
  %t15 = load i32, ptr %v27, align 4
  %t16 = srem i32 %t15, 250
  %t17 = add nsw i32 %t16, 1
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$sizes@D$02$02@@YAHAEAY02$$CBDAEAY02$$CBI@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = mul i32 3, 100
  %t1 = add i32 %t0, 3
  ret i32 %t1
}

$"??$sizes@D$02$02@@YAHAEAY02$$CBDAEAY02$$CBI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sizes@_W$01$01@@YAHAEAY01$$CB_WAEAY01$$CBI@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = mul i32 2, 100
  %t1 = add i32 %t0, 2
  ret i32 %t1
}

$"??$sizes@_W$01$01@@YAHAEAY01$$CB_WAEAY01$$CBI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@I$02@@YAHAEAY02$$CBI@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp ult i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %v25, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v24, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v24, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v25, align 4
  %t11 = add i32 %t10, 1
  store i32 %t11, ptr %v25, align 4
  br label %L1
L4:
  %t12 = load i32, ptr %v24, align 4
  ret i32 %t12
}

$"??$sum@I$02@@YAHAEAY02$$CBI@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

