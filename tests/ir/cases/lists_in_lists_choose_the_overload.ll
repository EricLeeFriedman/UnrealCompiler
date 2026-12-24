target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHU?$Ref@U?$Pair@IUStr@@@@@@@Z"(i64 %a0) {
L0:
  %v67 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v67, align 8
  %t0 = load i64, ptr %v67, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 10, %t1
  ret i32 %t2
}

define dso_local i32 @"?f@@YAHU?$Ref@U?$Pair@IUTag@@@@@@@Z"(i64 %a0) {
L0:
  %v69 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v69, align 8
  %t0 = load i64, ptr %v69, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 20, %t1
  ret i32 %t2
}

define dso_local i32 @"?h@@YAHU?$Arr@UAttr@@@@@Z"(i64 %a0) {
L0:
  %v75 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v75, align 8
  %t0 = load i64, ptr %v75, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 50, %t1
  ret i32 %t2
}

define dso_local i32 @"?h@@YAHUBoth@@@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 60, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [24 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [8 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %v80, ptr @.str.0)
  %t1 = call ptr @"??0Tag@@QEAA@H@Z"(ptr %v81, i32 3)
  store i32 1, ptr %m3, align 4
  %t2 = call ptr @"??0?$Pair@IUStr@@@@QEAA@AEBIAEBUStr@@@Z"(ptr %m2, ptr %m3, ptr %v80)
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??0?$Ref@U?$Pair@IUStr@@@@@@QEAA@U?$initializer_list@U?$Pair@IUStr@@@@@std@@@Z"(ptr %m0, ptr %m4)
  %t6 = load i64, ptr %m0, align 8
  %t7 = call i32 @"?f@@YAHU?$Ref@U?$Pair@IUStr@@@@@@@Z"(i64 %t6)
  store i32 1, ptr %m8, align 4
  %t8 = call ptr @"??0?$Pair@IUTag@@@@QEAA@AEBIAEBUTag@@@Z"(ptr %m7, ptr %m8, ptr %v81)
  %t9 = getelementptr inbounds i8, ptr %m7, i64 8
  store i32 2, ptr %m9, align 4
  %t10 = call ptr @"??0?$Pair@IUTag@@@@QEAA@AEBIAEBUTag@@@Z"(ptr %t9, ptr %m9, ptr %v81)
  %t11 = getelementptr inbounds i8, ptr %m7, i64 16
  store i32 3, ptr %m10, align 4
  %t12 = call ptr @"??0?$Pair@IUTag@@@@QEAA@AEBIAEBUTag@@@Z"(ptr %t11, ptr %m10, ptr %v81)
  store ptr %m7, ptr %m6, align 8
  %t13 = getelementptr inbounds i8, ptr %m6, i64 8
  %t14 = getelementptr inbounds i8, ptr %m7, i64 24
  store ptr %t14, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m6, i64 16, i1 false)
  %t15 = call ptr @"??0?$Ref@U?$Pair@IUTag@@@@@@QEAA@U?$initializer_list@U?$Pair@IUTag@@@@@std@@@Z"(ptr %m5, ptr %m11)
  %t16 = load i64, ptr %m5, align 8
  %t17 = call i32 @"?f@@YAHU?$Ref@U?$Pair@IUTag@@@@@@@Z"(i64 %t16)
  %t18 = add nsw i32 %t7, %t17
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 8, i1 false)
  store i32 5, ptr %m12, align 4
  %t19 = getelementptr inbounds i8, ptr %m12, i64 4
  %t20 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %t19, ptr %v80)
  %t21 = call i32 @"?h@@YAHUBoth@@@Z"(ptr %m12)
  %t22 = mul nsw i32 100, %t21
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Tag@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Tag@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@IUStr@@@@QEAA@AEBIAEBUStr@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v49, align 8
  %t6 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Pair@IUStr@@@@QEAA@AEBIAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@U?$Pair@IUStr@@@@@@QEAA@U?$initializer_list@U?$Pair@IUStr@@@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"?end@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ"(ptr %t2)
  %t4 = load ptr, ptr %v56, align 8
  %t5 = call ptr @"?begin@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ"(ptr %t4)
  %t6 = ptrtoint ptr %t3 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 8
  store i64 %t9, ptr %t1, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$Ref@U?$Pair@IUStr@@@@@@QEAA@U?$initializer_list@U?$Pair@IUStr@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@IUTag@@@@QEAA@AEBIAEBUTag@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v49, align 8
  %t6 = call ptr @"??0Tag@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Pair@IUTag@@@@QEAA@AEBIAEBUTag@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@U?$Pair@IUTag@@@@@@QEAA@U?$initializer_list@U?$Pair@IUTag@@@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"?end@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ"(ptr %t2)
  %t4 = load ptr, ptr %v56, align 8
  %t5 = call ptr @"?begin@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ"(ptr %t4)
  %t6 = ptrtoint ptr %t3 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 8
  store i64 %t9, ptr %t1, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$Ref@U?$Pair@IUTag@@@@@@QEAA@U?$initializer_list@U?$Pair@IUTag@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@IUStr@@@@@std@@QEBAPEBU?$Pair@IUStr@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Tag@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Tag@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Pair@IUTag@@@@@std@@QEBAPEBU?$Pair@IUTag@@@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

