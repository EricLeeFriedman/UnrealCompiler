target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?f1@@YAPEBDPEBUData@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?f2@@YAPEB_WPEBUData@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ"(ptr %t1)
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [3 x i8], align 1
  %v59 = alloca [3 x i16], align 2
  %v60 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v58, i8 0, i64 3, i1 false)
  store i8 97, ptr %v58, align 1
  %t0 = getelementptr inbounds i8, ptr %v58, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v58, i64 2
  %t2 = trunc i32 0 to i8
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memset.p0.i64(ptr align 2 %v59, i8 0, i64 6, i1 false)
  store i16 120, ptr %v59, align 2
  %t3 = getelementptr inbounds i8, ptr %v59, i64 2
  store i16 121, ptr %t3, align 2
  %t4 = getelementptr inbounds i8, ptr %v59, i64 4
  %t5 = trunc i32 0 to i16
  store i16 %t5, ptr %t4, align 2
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %v60, align 8
  %t6 = getelementptr inbounds i8, ptr %v60, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 8, i1 false)
  store ptr %v59, ptr %t6, align 8
  %t7 = call ptr @"?f1@@YAPEBDPEBUData@@@Z"(ptr %v60)
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = call ptr @"?f2@@YAPEB_WPEBUData@@@Z"(ptr %v60)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 2
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = sext i8 %t10 to i32
  %t17 = zext i16 %t15 to i32
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ"(ptr %v60)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?pick@@YA?AW4E@@HH@Z"(i32 1, i32 1)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?pick2@@YAHHH@Z"(i32 1, i32 2)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?pick2@@YAHHH@Z"(i32 1, i32 2)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?pick3@@YAHHHH@Z"(i32 1, i32 0, i32 1)
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ" = comdat any

define linkonce_odr dso_local i32 @"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z"(ptr %m0, ptr %t1)
  ret i32 %t2
}

$"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@@YA?AW4E@@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v47 = getelementptr inbounds i8, ptr @"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 12, i1 false)
  store i32 0, ptr %v47, align 4
  %t6 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 1, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 0, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v47, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 12, i1 false)
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 1, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 0, ptr %t10, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA")
  br label %L3
L3:
  %t11 = load i32, ptr %v44, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 12
  %t14 = getelementptr inbounds i8, ptr @"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A", i64 %t13
  %t15 = load i32, ptr %v45, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  ret i32 %t19
}

$"?pick@@YA?AW4E@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick2@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??pick2@@YAHHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??pick2@@YAHHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??pick2@@YAHHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v51 = getelementptr inbounds i8, ptr @"?t@?1??pick2@@YAHHH@Z@4PAY02HA", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 12, i1 false)
  store i32 1, ptr %v51, align 4
  %t6 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v51, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 12, i1 false)
  store i32 4, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 5, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 6, ptr %t10, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??pick2@@YAHHH@Z@4HA")
  br label %L3
L3:
  %t11 = load i32, ptr %v48, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 12
  %t14 = getelementptr inbounds i8, ptr @"?t@?1??pick2@@YAHHH@Z@4PAY02HA", i64 %t13
  %t15 = load i32, ptr %v49, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %t18, align 4
  ret i32 %t19
}

$"?pick2@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  store i32 %a2, ptr %v54, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??pick3@@YAHHHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??pick3@@YAHHHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??pick3@@YAHHHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v56 = getelementptr inbounds i8, ptr @"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  store i32 1, ptr %v56, align 4
  %t6 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 4, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v56, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 5, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 6, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t9, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  store i32 7, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 8, ptr %t12, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??pick3@@YAHHHH@Z@4HA")
  br label %L3
L3:
  %t13 = load i32, ptr %v52, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr @"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA", i64 %t15
  %t17 = load i32, ptr %v53, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  %t21 = load i32, ptr %v54, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t20, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  ret i32 %t25
}

$"?pick3@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A" = comdat any

@"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA" = comdat any

@"?$TSS0@?1??pick@@YA?AW4E@@HH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?1??pick2@@YAHHH@Z@4PAY02HA" = comdat any

@"?t@?1??pick2@@YAHHH@Z@4PAY02HA" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??pick2@@YAHHH@Z@4HA" = comdat any

@"?$TSS0@?1??pick2@@YAHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA" = comdat any

@"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??pick3@@YAHHHH@Z@4HA" = comdat any

@"?$TSS0@?1??pick3@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

