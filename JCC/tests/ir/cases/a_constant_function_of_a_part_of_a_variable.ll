target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_cfg@@3Ucfg@@A" = dso_local global [16 x i8] zeroinitializer, align 8

@"?g_arr@@3U?$arr@H$04@@A" = dso_local global [20 x i8] zeroinitializer, align 4

@"?gh@@3Uhold@@A" = dso_local global [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4

define dso_local i32 @"?f@@YAHAEAUmem@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHAEAUmem2@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?z@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@$01@@YAHXZ"()
  %t1 = call i32 @"??$tt@$04@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?zz@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@$0M@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca [8 x i8], align 4
  %v63 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v62, i8 0, i64 2, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v62, i64 4
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v63, i8 0, i64 5, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v63, i64 8
  store i32 4, ptr %t1, align 4
  %t2 = call i32 @"?f@@YAHAEAUmem@@@Z"(ptr %v62)
  %t3 = call i32 @"?g@@YAHAEAUmem2@@@Z"(ptr %v63)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?z@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?h@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?zz@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  %t15 = add i64 8, 12
  %t16 = trunc i64 %t15 to i32
  %t17 = mul nsw i32 %t16, 10000000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$tt@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$tt@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tt@$04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$tt@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tt@$0M@@@YAHXZ"() comdat {
L0:
  ret i32 12
}

$"??$tt@$0M@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

