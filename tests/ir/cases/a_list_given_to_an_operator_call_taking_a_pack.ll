target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHAEBUArr@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %a0, ptr %v31, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v32, align 1
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v31, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i8, ptr %v32, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?take_pt@@YAHUPt@@H@Z"(i64 %a0, i32 %a1) {
L0:
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca i32, align 4
  store i64 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = getelementptr inbounds i8, ptr %v34, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load i32, ptr %v35, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr @"?take@@YAHAEBUArr@@_N@Z", ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  store ptr @"?take_pt@@YAHUPt@@H@Z", ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = call i32 @"??R?$Fn@HAEBUArr@@$$CB_N@@QEBAHAEBUArr@@_N@Z"(ptr %v38, ptr %m0, i1 zeroext true)
  %t2 = call ptr @"??0Pt@@QEAA@HH@Z"(ptr %m1, i32 3, i32 4)
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"??R?$Fn@HUPt@@H@@QEBAHUPt@@H@Z"(ptr %v39, i64 %t3, i32 5)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??R?$Fn@HAEBUArr@@$$CB_N@@QEBAHAEBUArr@@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v42, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i8, ptr %v42, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = call i32 %t2(ptr %t3, i1 zeroext %t5)
  ret i32 %t6
}

$"??R?$Fn@HAEBUArr@@$$CB_N@@QEBAHAEBUArr@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pt@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v20, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pt@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Fn@HUPt@@H@@QEBAHUPt@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v41, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 4
  %t3 = load i32, ptr %v42, align 4
  %t4 = call i32 %t1(i64 %t2, i32 %t3)
  ret i32 %t4
}

$"??R?$Fn@HUPt@@H@@QEBAHUPt@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

