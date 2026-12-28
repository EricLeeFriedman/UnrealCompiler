target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [12 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0View@@QEAA@H@Z"(ptr %v39, i32 3)
  store i32 4294967295, ptr %v40, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = getelementptr inbounds i8, ptr %v39, i64 4
  %t3 = call zeroext i1 @"?valid@?$Handle@UV@@G@@QEBA_NXZ"(ptr %t2)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v39, i64 8
  %t7 = call i32 @"?raw@?$Handle@UP@@I@@QEBAIXZ"(ptr %t6)
  %t8 = lshr i32 %t7, 28
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  %t11 = call zeroext i1 @"?valid@?$Handle@UP@@I@@QEBA_NXZ"(ptr %v40)
  br i1 %t11, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t12 = phi i32 [ 1000, %L4 ], [ 2000, %L5 ]
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v39, i64 4
  %t15 = call i16 @"?raw@?$Handle@UV@@G@@QEBAGXZ"(ptr %t14)
  %t16 = zext i16 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i16 65535, ptr %t3, align 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 4294967295, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0View@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?valid@?$Handle@UV@@G@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  %t3 = zext i16 65535 to i32
  %t4 = icmp ne i32 %t2, %t3
  ret i1 %t4
}

$"?valid@?$Handle@UV@@G@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?raw@?$Handle@UP@@I@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?raw@?$Handle@UP@@I@@QEBAIXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?valid@?$Handle@UP@@I@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 4294967295
  ret i1 %t2
}

$"?valid@?$Handle@UP@@I@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i16 @"?raw@?$Handle@UV@@G@@QEBAGXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

$"?raw@?$Handle@UV@@G@@QEBAGXZ" = comdat any

