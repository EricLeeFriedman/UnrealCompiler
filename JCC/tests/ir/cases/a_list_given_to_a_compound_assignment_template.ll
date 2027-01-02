target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [2 x i8], align 1
  %v34 = alloca [4 x i8], align 4
  store i32 0, ptr %v34, align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t2, align 8
  %t3 = call ptr @"??$?YH@Sum@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %v34, ptr %m0)
  store double 0x3FF8000000000000, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  store double 0x4004000000000000, ptr %t4, align 8
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call ptr @"??$?YN@Sum@@QEAAAEAU0@V?$initializer_list@N@std@@@Z"(ptr %v34, ptr %m2)
  %t7 = load i32, ptr %v34, align 4
  store i8 97, ptr %m5, align 1
  %t8 = getelementptr inbounds i8, ptr %m5, i64 1
  store i8 98, ptr %t8, align 1
  store ptr %m5, ptr %m4, align 8
  %t9 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t9, align 8
  %t10 = call i32 @"??$?ZD@Sum@@QEBAHV?$initializer_list@D@std@@@Z"(ptr %v34, ptr %m4)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$added@H@@YAHHH@Z"(i32 2, i32 3)
  %t1 = trunc i32 5 to i16
  %t2 = trunc i32 4 to i16
  %t3 = call i32 @"??$added@F@@YAHFF@Z"(i16 %t2, i16 %t1)
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  store i32 0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v43, align 4
  %t4 = load i32, ptr %v43, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v43, align 4
  %t8 = load i32, ptr %v43, align 4
  %t9 = and i32 %t8, 2147483647
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?YH@Sum@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v32, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v32, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = icmp ult i64 %t1, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v25, align 8
  %t6 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t5)
  %t7 = load i64, ptr %v32, align 8
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = trunc i64 4 to i32
  %t12 = mul nsw i32 %t10, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, %t12
  store i32 %t15, ptr %t13, align 4
  br label %L3
L3:
  %t16 = load i64, ptr %v32, align 8
  %t17 = add i64 %t16, 1
  store i64 %t17, ptr %v32, align 8
  br label %L1
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??$?YH@Sum@@QEAAAEAU0@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?YN@Sum@@QEAAAEAU0@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v32, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v32, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t2)
  %t4 = icmp ult i64 %t1, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v25, align 8
  %t6 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t5)
  %t7 = load i64, ptr %v32, align 8
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load double, ptr %t9, align 8
  %t11 = fptosi double %t10 to i32
  %t12 = trunc i64 8 to i32
  %t13 = mul nsw i32 %t11, %t12
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  br label %L3
L3:
  %t17 = load i64, ptr %v32, align 8
  %t18 = add i64 %t17, 1
  store i64 %t18, ptr %v32, align 8
  br label %L1
L4:
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??$?YN@Sum@@QEAAAEAU0@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?ZD@Sum@@QEBAHV?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$?ZD@Sum@@QEBAHV?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$added@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  store i32 0, ptr %v40, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %m3, align 4
  %t3 = getelementptr inbounds i8, ptr %m3, i64 4
  %t4 = load i32, ptr %v37, align 4
  store i32 %t4, ptr %t3, align 4
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call ptr @"??$?YH@Sum@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %v40, ptr %m2)
  %t7 = call ptr @"??$?YH@Sum@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %t6, ptr %m0)
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

$"??$added@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$added@F@@YAHFF@Z"(i16 %a0, i16 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [2 x i8], align 2
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 2
  %v36 = alloca i16, align 2
  %v37 = alloca i16, align 2
  %v40 = alloca [4 x i8], align 4
  store i16 %a0, ptr %v36, align 2
  store i16 %a1, ptr %v37, align 2
  store i32 0, ptr %v40, align 4
  %t0 = load i16, ptr %v36, align 2
  store i16 %t0, ptr %m1, align 2
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = load i16, ptr %v36, align 2
  store i16 %t2, ptr %m3, align 2
  %t3 = getelementptr inbounds i8, ptr %m3, i64 2
  %t4 = load i16, ptr %v37, align 2
  store i16 %t4, ptr %t3, align 2
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call ptr @"??$?YF@Sum@@QEAAAEAU0@V?$initializer_list@F@std@@@Z"(ptr %v40, ptr %m2)
  %t7 = call ptr @"??$?YF@Sum@@QEAAAEAU0@V?$initializer_list@F@std@@@Z"(ptr %t6, ptr %m0)
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

$"??$added@F@@YAHFF@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?YF@Sum@@QEAAAEAU0@V?$initializer_list@F@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v32, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v32, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@F@std@@QEBA_KXZ"(ptr %t2)
  %t4 = icmp ult i64 %t1, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v25, align 8
  %t6 = call ptr @"?begin@?$initializer_list@F@std@@QEBAPEBFXZ"(ptr %t5)
  %t7 = load i64, ptr %v32, align 8
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = sext i16 %t10 to i32
  %t12 = trunc i64 2 to i32
  %t13 = mul nsw i32 %t11, %t12
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  br label %L3
L3:
  %t17 = load i64, ptr %v32, align 8
  %t18 = add i64 %t17, 1
  store i64 %t18, ptr %v32, align 8
  br label %L1
L4:
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??$?YF@Sum@@QEAAAEAU0@V?$initializer_list@F@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@F@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@F@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@F@std@@QEBAPEBFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@F@std@@QEBAPEBFXZ" = comdat any

