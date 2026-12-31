target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [2 x i8], align 1
  %v41 = alloca i32, align 4
  store i32 3, ptr %v41, align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = call i32 @"??$f@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %m0)
  %t3 = call i32 @"??$f@AEAH@@YAHAEAH@Z"(ptr %v41)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  store i32 1, ptr %m3, align 4
  %t6 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t7, align 4
  store ptr %m3, ptr %m2, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 3, ptr %t8, align 8
  %t9 = call i32 @"??$sum@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %m2)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t5, %t10
  %t12 = sext i32 4 to i64
  store i64 %t12, ptr %m5, align 8
  %t13 = getelementptr inbounds i8, ptr %m5, i64 8
  %t14 = sext i32 5 to i64
  store i64 %t14, ptr %t13, align 8
  store ptr %m5, ptr %m4, align 8
  %t15 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t15, align 8
  %t16 = call i64 @"??$sum@_J@@YA_J$$QEAU?$initializer_list@_J@std@@@Z"(ptr %m4)
  %t17 = trunc i64 %t16 to i32
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t11, %t18
  store i8 97, ptr %m8, align 1
  %t20 = getelementptr inbounds i8, ptr %m8, i64 1
  store i8 98, ptr %t20, align 1
  store ptr %m8, ptr %m7, align 8
  %t21 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 2, ptr %t21, align 8
  %t22 = call i32 @"??$?RD@S@@QEBAH$$QEAU?$initializer_list@D@std@@@Z"(ptr %m6, ptr %m7)
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$f@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 3, %t3
  ret i32 %t4
}

$"??$f@H@@YAH$$QEAU?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 1
}

$"??$f@AEAH@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 0, ptr %v32, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v33, align 4
  %t8 = load i32, ptr %v33, align 4
  %t9 = load i32, ptr %v32, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v32, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v32, align 4
  ret i32 %t13
}

$"??$sum@H@@YAH$$QEAU?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$sum@_J@@YA_J$$QEAU?$initializer_list@_J@std@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  %v33 = alloca i64, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v32, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %t1)
  store ptr %t2, ptr %m0, align 8
  %t3 = call ptr @"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %t1)
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load i64, ptr %t7, align 8
  store i64 %t8, ptr %v33, align 8
  %t9 = load i64, ptr %v33, align 8
  %t10 = load i64, ptr %v32, align 8
  %t11 = add nsw i64 %t10, %t9
  store i64 %t11, ptr %v32, align 8
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i64, ptr %v32, align 8
  ret i64 %t14
}

$"??$sum@_J@@YA_J$$QEAU?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RD@S@@QEBAH$$QEAU?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = mul i64 1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$?RD@S@@QEBAH$$QEAU?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ" = comdat any

