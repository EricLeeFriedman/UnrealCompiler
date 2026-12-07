target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain_list@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 5, ptr %t1, align 4
  store ptr %m0, ptr %v29, align 8
  %t2 = getelementptr inbounds i8, ptr %v29, i64 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 12
  store ptr %t3, ptr %t2, align 8
  store i32 0, ptr %v30, align 4
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %v29)
  store ptr %t4, ptr %m1, align 8
  %t5 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %v29)
  store ptr %t5, ptr %m2, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m1, align 8
  %t7 = load ptr, ptr %m2, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m1, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v31, align 4
  %t11 = load i32, ptr %v31, align 4
  %t12 = load i32, ptr %v30, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v30, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m1, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m1, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v30, align 4
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sum_all@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = call i32 @"?plain_list@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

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
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum_all@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  store i32 %a2, ptr %v36, align 4
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v36, align 4
  store i32 %t4, ptr %t3, align 4
  store ptr %m0, ptr %v25, align 8
  %t5 = getelementptr inbounds i8, ptr %v25, i64 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 12
  store ptr %t6, ptr %t5, align 8
  store i32 0, ptr %v26, align 4
  %t7 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %v25)
  store ptr %t7, ptr %v27, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v27, align 8
  %t9 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %v25)
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v27, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v26, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v26, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %v27, align 8
  %t16 = mul i64 1, 4
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  store ptr %t17, ptr %v27, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v26, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %v25)
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

$"??$sum_all@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

