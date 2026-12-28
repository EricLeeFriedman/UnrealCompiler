target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [16 x i8], align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m0, ptr %v30, align 8
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  store i64 3, ptr %t2, align 8
  %t3 = call ptr @"??0V@@QEAA@H@Z"(ptr %m1, i32 4)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  %t5 = call ptr @"??0V@@QEAA@H@Z"(ptr %t4, i32 5)
  store ptr %m1, ptr %v31, align 8
  %t6 = getelementptr inbounds i8, ptr %v31, i64 8
  store i64 2, ptr %t6, align 8
  %t7 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %v30)
  %t8 = trunc i64 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = call i64 @"?size@?$initializer_list@UV@@@std@@QEBA_KXZ"(ptr %v31)
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t9, %t11
  %t13 = call ptr @"?begin@?$initializer_list@UV@@@std@@QEBAPEBUV@@XZ"(ptr %v31)
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UV@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UV@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UV@@@std@@QEBAPEBUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UV@@@std@@QEBAPEBUV@@XZ" = comdat any

