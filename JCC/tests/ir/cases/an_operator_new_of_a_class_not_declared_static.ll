target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?f1@@YAPEAUObject@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??2Object@@SAPEAX_KW4EInternal@@PEAU0@UName@@H@Z"(i64 8, i32 0, ptr null, i32 %t1, i32 2)
  %t3 = call ptr @"??0Object@@QEAA@H@Z"(ptr %t2, i32 5)
  ret ptr %t2
}

define dso_local ptr @"?f2@@YAPEAUDerived@@PEAUObject@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call ptr @"??2Object@@SAPEAX_KW4EInternal@@PEAU0@UName@@H@Z"(i64 12, i32 0, ptr %t2, i32 %t1, i32 0)
  %t4 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %t3, i32 6)
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %t0 = call ptr @"?f1@@YAPEAUObject@@XZ"()
  store ptr %t0, ptr %v45, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v46, align 4
  %t4 = load ptr, ptr %v45, align 8
  %t5 = call ptr @"?f2@@YAPEAUDerived@@PEAUObject@@@Z"(ptr %t4)
  store ptr %t5, ptr %v47, align 8
  %t6 = call ptr @"?made@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v46, align 4
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v47, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Object@@SAPEAX_KW4EInternal@@PEAU0@UName@@H@Z"(i64 %a0, i32 %a1, ptr %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v26 = alloca i64, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i64 %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  store ptr %a2, ptr %v28, align 8
  store i32 %a3, ptr %v29, align 4
  store i32 %a4, ptr %v30, align 4
  %t0 = load i64, ptr %v26, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i32, ptr %v29, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v30, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v28, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 10000, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?made@@YAAEAHXZ"()
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, %t11
  store i32 %t14, ptr %t12, align 4
  %t15 = call ptr @"?pool@@YAPEADXZ"()
  ret ptr %t15
}

$"??2Object@@SAPEAX_KW4EInternal@@PEAU0@UName@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Object@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v34, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Object@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = call ptr @"??0Object@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %v39, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?made@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??made@@YAAEAHXZ@4HA"
}

$"?made@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?pool@@YAPEADXZ"() comdat {
L0:
  ret ptr @"?p@?1??pool@@YAPEADXZ@4PADA"
}

$"?pool@@YAPEADXZ" = comdat any

$"?n@?1??made@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??made@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?p@?1??pool@@YAPEADXZ@4PADA" = comdat any

@"?p@?1??pool@@YAPEADXZ@4PADA" = linkonce_odr dso_local global [64 x i8] zeroinitializer, comdat, align 16

