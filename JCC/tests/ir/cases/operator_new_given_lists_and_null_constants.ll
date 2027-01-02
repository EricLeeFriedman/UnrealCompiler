target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gm@@3PA_JA" = internal global [4 x i64] zeroinitializer, align 16

define dso_local ptr @"??2@YAPEAX_KAEBUAr@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v67 = alloca i64, align 8
  %v68 = alloca ptr, align 8
  store i64 %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v68, align 8
  %t4 = load ptr, ptr %t3, align 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %v68, align 8
  %t6 = load ptr, ptr %t5, align 8
  ret ptr %t6
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = call ptr (i64, ptr, ...) @"??2F1@@SAPEAX_KAEBQEBXZZ"(i64 4, ptr %m0)
  %t1 = call ptr @"??0F1@@QEAA@XZ"(ptr %t0)
  %t2 = load i32, ptr %t0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  store i32 4, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 6, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t2, align 8
  %t3 = call ptr @"??2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z"(i64 4, ptr %m0)
  %t4 = call ptr @"??0F2@@QEAA@XZ"(ptr %t3)
  %t5 = load i32, ptr %t3, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??2F3@@SAPEAX_KAEBUP@@H@Z"(i64 4, ptr %m0, i32 3)
  %t2 = call ptr @"??0F3@@QEAA@XZ"(ptr %t1)
  %t3 = load i32, ptr %t1, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call ptr @"??2F4@@SAPEAX_KH@Z"(i64 4, i32 7)
  %t1 = call ptr @"??0F4@@QEAA@XZ"(ptr %t0)
  %t2 = load i32, ptr %t0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??2F3@@SAPEAX_KAEBUP@@H@Z"(i64 4, ptr %m0, i32 2)
  %t1 = call ptr @"??0F3@@QEAA@XZ"(ptr %t0)
  %t2 = load i32, ptr %t0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"?gm@@3PA_JA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 9, ptr %t0, align 4
  %t1 = call ptr @"??2@YAPEAX_KAEBUAr@@@Z"(i64 4, ptr %m0)
  %t2 = call ptr @"??0F5@@QEAA@XZ"(ptr %t1)
  %t3 = load i32, ptr %t1, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"?gm@@3PA_JA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 8, ptr %t0, align 4
  %t1 = call ptr @"??2@YAPEAX_KAEBUAr@@@Z"(i64 4, ptr %m0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@H@@YAHH@Z"(i32 5)
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v99 = alloca i32, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v99, align 4
  %t4 = load i32, ptr %v99, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v99, align 4
  %t8 = load i32, ptr %v99, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v99, align 4
  %t12 = load i32, ptr %v99, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v99, align 4
  %t16 = load i32, ptr %v99, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v99, align 4
  %t20 = load i32, ptr %v99, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v99, align 4
  %t24 = load i32, ptr %v99, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v99, align 4
  %t28 = load i32, ptr %v99, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v99, align 4
  %t32 = load i32, ptr %v99, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v99, align 4
  %t36 = load i32, ptr %v99, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v99, align 4
  %t40 = load i32, ptr %v99, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local ptr @"??2F1@@SAPEAX_KAEBQEBXZZ"(i64 %a0, ptr %a1, ...) comdat {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca ptr, align 8
  store i64 %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr @"?m@?1???2F1@@SAPEAX_KAEBQEBXZZ@4PA_JA", i64 %t4
  %t6 = zext i1 %t2 to i64
  store i64 %t6, ptr %t5, align 8
  ret ptr @"?m@?1???2F1@@SAPEAX_KAEBQEBXZZ@4PA_JA"
}

$"??2F1@@SAPEAX_KAEBQEBXZZ" = comdat any

define linkonce_odr dso_local ptr @"??0F1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v37 = alloca i64, align 8
  %v38 = alloca ptr, align 8
  store i64 %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v38, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t2, %t8
  store i32 %t9, ptr @"?m@?1???2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z@4PA_JA", align 4
  ret ptr @"?m@?1???2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z@4PA_JA"
}

$"??2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2F3@@SAPEAX_KAEBUP@@H@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v45 = alloca i64, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store i64 %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  store i32 %a2, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v46, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr %v47, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr @"?m@?1???2F3@@SAPEAX_KAEBUP@@H@Z@4PA_JA", align 4
  ret ptr @"?m@?1???2F3@@SAPEAX_KAEBUP@@H@Z@4PA_JA"
}

$"??2F3@@SAPEAX_KAEBUP@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2F4@@SAPEAX_KH@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v54 = alloca i64, align 8
  %v55 = alloca i32, align 4
  store i64 %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?m@?1???2F4@@SAPEAX_KH@Z@4PA_JA", align 4
  ret ptr @"?m@?1???2F4@@SAPEAX_KH@Z@4PA_JA"
}

$"??2F4@@SAPEAX_KH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F4@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F4@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F5@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F5@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$tt@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v82, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = call ptr @"??2F3@@SAPEAX_KAEBUP@@H@Z"(i64 4, ptr %m0, i32 %t0)
  %t4 = call ptr @"??0F3@@QEAA@XZ"(ptr %t3)
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %v82, align 4
  %t7 = call ptr @"??2F4@@SAPEAX_KH@Z"(i64 4, i32 %t6)
  %t8 = call ptr @"??0F4@@QEAA@XZ"(ptr %t7)
  %t9 = load i32, ptr %t7, align 4
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$tt@H@@YAHH@Z" = comdat any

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

$"?m@?1???2F1@@SAPEAX_KAEBQEBXZZ@4PA_JA" = comdat any

@"?m@?1???2F1@@SAPEAX_KAEBQEBXZZ@4PA_JA" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?m@?1???2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z@4PA_JA" = comdat any

@"?m@?1???2F2@@SAPEAX_KV?$initializer_list@H@std@@@Z@4PA_JA" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?m@?1???2F3@@SAPEAX_KAEBUP@@H@Z@4PA_JA" = comdat any

@"?m@?1???2F3@@SAPEAX_KAEBUP@@H@Z@4PA_JA" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?m@?1???2F4@@SAPEAX_KH@Z@4PA_JA" = comdat any

@"?m@?1???2F4@@SAPEAX_KH@Z@4PA_JA" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

