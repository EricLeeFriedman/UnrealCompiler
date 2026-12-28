target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %v38 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t4, ptr %t3, align 8
  %t5 = call i32 @"??$sum@UCont@@@@YAHAEBUCont@@U?$initializer_list@UPair@@@std@@@Z"(ptr %v38, ptr %m0)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$sum@UCont@@@@YAHAEBUCont@@U?$initializer_list@UPair@@@std@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  store i32 0, ptr %v35, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call ptr @"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t0)
  store ptr %t1, ptr %v36, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load ptr, ptr %v32, align 8
  %t4 = call ptr @"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t3)
  %t5 = icmp ne ptr %t2, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v36, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v36, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr %v35, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v35, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %v36, align 8
  %t16 = mul i64 1, 8
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  store ptr %t17, ptr %v36, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v35, align 4
  ret i32 %t18
}

$"??$sum@UCont@@@@YAHAEBUCont@@U?$initializer_list@UPair@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

