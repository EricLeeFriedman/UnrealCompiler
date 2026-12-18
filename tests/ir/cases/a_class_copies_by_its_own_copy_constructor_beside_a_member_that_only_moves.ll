target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca [32 x i8], align 8
  %v52 = alloca [32 x i8], align 8
  store i32 0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v50, align 4
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v50, align 4
  %t4 = load i32, ptr %v50, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v50, align 4
  %t6 = load i32, ptr %v50, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v50, align 4
  %t8 = call ptr @"??0Stats@@QEAA@H@Z"(ptr %v51, i32 3)
  store ptr @"??_7Base@@6B@", ptr %v52, align 8
  %t9 = getelementptr inbounds i8, ptr %v52, i64 8
  %t10 = getelementptr inbounds i8, ptr %v51, i64 8
  %t11 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10)
  store ptr @"??_7Stats@@6B@", ptr %v52, align 8
  %t12 = getelementptr inbounds i8, ptr %v52, i64 24
  %t13 = getelementptr inbounds i8, ptr %v51, i64 24
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  %t15 = load i32, ptr %v50, align 4
  %t16 = load ptr, ptr %v52, align 8
  %t17 = getelementptr inbounds ptr, ptr %t16, i64 1
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(ptr %v52)
  %t20 = add nsw i32 %t15, %t19
  call void @"??1Base@@UEAA@XZ"(ptr %v52)
  call void @"??1Base@@UEAA@XZ"(ptr %v51)
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Stats@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@IEAA@XZ"(ptr %t0)
  store ptr @"??_7Stats@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = load i32, ptr %v44, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Stats@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Alloc@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v22, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Arr@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"??0Arr@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Base@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Alloc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Alloc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Alloc@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Arr@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Stats@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GStats@@UEAAPEAXI@Z", ptr @"?Path@Stats@@UEBAHXZ"], comdat, align 8

$"??_7Stats@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GStats@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GStats@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Path@Stats@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Path@Stats@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

