target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?G@@YAHAEBUMap@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v55, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?G@@YAHAEBU?$Arr@UValue@@@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [32 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 7, ptr %m3, align 4
  %t1 = call ptr @"??0Value@@QEAA@AEBUText@@@Z"(ptr %t0, ptr %m3)
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %m0, ptr %m4)
  %t4 = call i32 @"?G@@YAHAEBUMap@@@Z"(ptr %m0)
  %t5 = mul nsw i32 %t4, 1000
  call void @llvm.memset.p0.i64(ptr align 8 %m7, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %m7, align 8
  %t6 = getelementptr inbounds i8, ptr %m7, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  store i32 7, ptr %m8, align 4
  %t7 = call ptr @"??0Value@@QEAA@AEBUText@@@Z"(ptr %t6, ptr %m8)
  %t8 = getelementptr inbounds i8, ptr %m7, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t8, i8 0, i64 16, i1 false)
  store ptr @.str.2, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 5, ptr %m9, align 4
  %t10 = call ptr @"??0Value@@QEAA@AEBUText@@@Z"(ptr %t9, ptr %m9)
  store ptr %m7, ptr %m6, align 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 2, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m6, i64 16, i1 false)
  %t12 = call ptr @"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %m5, ptr %m10)
  %t13 = call i32 @"?G@@YAHAEBUMap@@@Z"(ptr %m5)
  %t14 = add nsw i32 %t5, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Value@@QEAA@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Value@@QEAA@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %v39, align 8
  %t7 = call ptr @"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t6)
  store ptr %t7, ptr %m0, align 8
  %t8 = call ptr @"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t6)
  store ptr %t8, ptr %m1, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load ptr, ptr %m1, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m0, align 8
  store ptr %t12, ptr %v41, align 8
  %t13 = load ptr, ptr %v41, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, %t15
  store i32 %t19, ptr %t17, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 16
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ" = comdat any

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
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"B\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

