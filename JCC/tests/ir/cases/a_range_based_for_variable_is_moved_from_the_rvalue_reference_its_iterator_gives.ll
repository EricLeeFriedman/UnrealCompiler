target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0V@@QEAA@H@Z"(ptr @"?store@@3UV@@A", i32 7)
  ret void
}

@"?store@@3UV@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0V@@QEAA@H@Z"(ptr @"?kept@@3UV@@A", i32 5)
  ret void
}

@"?kept@@3UV@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?plain@@3UPlain@@A" = dso_local global [4 x i8] c"\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  store i32 0, ptr %v60, align 4
  call void @"?begin@R@@QEAA?AUIt@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  call void @"?end@R@@QEAA?AUIt@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m2)
  br label %L1
L1:
  %t0 = call zeroext i1 @"??8It@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??DIt@@QEBA$$QEAUV@@XZ"(ptr %m1)
  %t3 = call ptr @"??0V@@QEAA@$$QEAU0@@Z"(ptr %v61, ptr %t2)
  %t4 = load i32, ptr %v61, align 4
  %t5 = load i32, ptr %v60, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v60, align 4
  br label %L3
L3:
  %t7 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  call void @"?begin@LR@@QEAA?AULIt@@XZ"(ptr %m3, ptr sret([4 x i8]) align 4 %m4)
  call void @"?end@LR@@QEAA?AULIt@@XZ"(ptr %m3, ptr sret([4 x i8]) align 4 %m5)
  br label %L5
L5:
  %t8 = call zeroext i1 @"??8LIt@@QEBA_NAEBU0@@Z"(ptr %m4, ptr %m5)
  %t9 = xor i1 %t8, true
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = call ptr @"??DLIt@@QEBAAEAUV@@XZ"(ptr %m4)
  %t11 = call ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %v62, ptr %t10)
  %t12 = load i32, ptr %v62, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v60, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v60, align 4
  br label %L7
L7:
  %t16 = call ptr @"??ELIt@@QEAAAEAU0@XZ"(ptr %m4)
  br label %L5
L8:
  call void @"?begin@PR@@QEAA?AUPIt@@XZ"(ptr %m6, ptr sret([4 x i8]) align 4 %m7)
  call void @"?end@PR@@QEAA?AUPIt@@XZ"(ptr %m6, ptr sret([4 x i8]) align 4 %m8)
  br label %L9
L9:
  %t17 = call zeroext i1 @"??8PIt@@QEBA_NAEBU0@@Z"(ptr %m7, ptr %m8)
  %t18 = xor i1 %t17, true
  br i1 %t18, label %L10, label %L12
L10:
  %t19 = call ptr @"??DPIt@@QEBA$$QEAUPlain@@XZ"(ptr %m7)
  %t20 = call ptr @"??0Plain@@QEAA@$$QEAU0@@Z"(ptr %v63, ptr %t19)
  %t21 = load i32, ptr %v63, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = load i32, ptr %v60, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v60, align 4
  br label %L11
L11:
  %t25 = call ptr @"??EPIt@@QEAAAEAU0@XZ"(ptr %m7)
  br label %L9
L12:
  %t26 = load i32, ptr %v60, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = load i32, ptr @"?store@@3UV@@A", align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = load i32, ptr @"?kept@@3UV@@A", align 4
  %t31 = mul nsw i32 %t30, 10000
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??0Plain@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?begin@R@@QEAA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?begin@R@@QEAA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@R@@QEAA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"?end@R@@QEAA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIt@@QEBA$$QEAUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?store@@3UV@@A"
}

$"??DIt@@QEBA$$QEAUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v18, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@LR@@QEAA?AULIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?begin@LR@@QEAA?AULIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@LR@@QEAA?AULIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  ret void
}

$"?end@LR@@QEAA?AULIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8LIt@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8LIt@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DLIt@@QEBAAEAUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?kept@@3UV@@A"
}

$"??DLIt@@QEBAAEAUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0V@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??ELIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??ELIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@PR@@QEAA?AUPIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?begin@PR@@QEAA?AUPIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@PR@@QEAA?AUPIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"?end@PR@@QEAA?AUPIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8PIt@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8PIt@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DPIt@@QEBA$$QEAUPlain@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?plain@@3UPlain@@A"
}

$"??DPIt@@QEBA$$QEAUPlain@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EPIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EPIt@@QEAAAEAU0@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

