target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [3 x i8], align 1
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [12 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [2 x i8], align 1
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = call ptr @"??0?$Kept@H@@QEAA@$$QEAU?$initializer_list@H@std@@@Z"(ptr %v48, ptr %m0)
  store i8 97, ptr %m3, align 1
  %t3 = getelementptr inbounds i8, ptr %m3, i64 1
  store i8 98, ptr %t3, align 1
  %t4 = getelementptr inbounds i8, ptr %m3, i64 2
  store i8 99, ptr %t4, align 1
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 3, ptr %t5, align 8
  %t6 = call ptr @"??0?$Kept@D@@QEAA@$$QEAU?$initializer_list@D@std@@@Z"(ptr %v49, ptr %m2)
  store i32 3, ptr %v50, align 4
  store i32 1, ptr %m5, align 4
  %t7 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t7, align 4
  store ptr %m5, ptr %m4, align 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t8, align 8
  %t9 = call i32 @"??$f@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %m4)
  %t10 = call i32 @"??$f@AEAH@@YAHAEAH@Z"(ptr %v50)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  store i32 1, ptr %m7, align 4
  %t13 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %m7, i64 8
  store i32 3, ptr %t14, align 4
  store ptr %m7, ptr %m6, align 8
  %t15 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 3, ptr %t15, align 8
  %t16 = call i32 @"??$sum@H@@YAH$$QEAU?$initializer_list@H@std@@@Z"(ptr %m6)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t12, %t17
  %t19 = sext i32 4 to i64
  store i64 %t19, ptr %m9, align 8
  %t20 = getelementptr inbounds i8, ptr %m9, i64 8
  %t21 = sext i32 5 to i64
  store i64 %t21, ptr %t20, align 8
  store ptr %m9, ptr %m8, align 8
  %t22 = getelementptr inbounds i8, ptr %m8, i64 8
  store i64 2, ptr %t22, align 8
  %t23 = call i64 @"??$sum@_J@@YA_J$$QEAU?$initializer_list@_J@std@@@Z"(ptr %m8)
  %t24 = trunc i64 %t23 to i32
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t18, %t25
  store i8 97, ptr %m12, align 1
  %t27 = getelementptr inbounds i8, ptr %m12, i64 1
  store i8 98, ptr %t27, align 1
  store ptr %m12, ptr %m11, align 8
  %t28 = getelementptr inbounds i8, ptr %m11, i64 8
  store i64 2, ptr %t28, align 8
  %t29 = call i32 @"??$?RD@S@@QEBAH$$QEAU?$initializer_list@D@std@@@Z"(ptr %m10, ptr %m11)
  %t30 = mul nsw i32 %t29, 100000
  %t31 = add nsw i32 %t26, %t30
  %t32 = load i32, ptr %v48, align 4
  %t33 = mul nsw i32 %t32, 1000000
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v49, align 4
  %t36 = mul nsw i32 %t35, 10000000
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0?$Kept@H@@QEAA@$$QEAU?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 4, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Kept@H@@QEAA@$$QEAU?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Kept@D@@QEAA@$$QEAU?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 1, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Kept@D@@QEAA@$$QEAU?$initializer_list@D@std@@@Z" = comdat any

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

