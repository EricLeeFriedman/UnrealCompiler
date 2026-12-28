target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_value@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?log_value@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_value@@3HA", align 4
  ret void
}

define dso_local i32 @"?through@@YAHAEBUAnimal@@@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v54, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?animals@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca [16 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca [24 x i8], align 8
  %v61 = alloca [24 x i8], align 8
  store i32 0, ptr @"?log_value@@3HA", align 4
  store i32 0, ptr %v57, align 4
  %t0 = call ptr @"??0Animal@@QEAA@H@Z"(ptr %v58, i32 1)
  %t1 = call ptr @"??0Dog@@QEAA@XZ"(ptr %v59)
  %t2 = call ptr @"??0Dog@@QEAA@XZ"(ptr %v60)
  store ptr @"??_7Puppy@@6B@", ptr %v60, align 8
  %t3 = call ptr @"??0Robot@@QEAA@XZ"(ptr %v61)
  %t4 = call i32 @"?through@@YAHAEBUAnimal@@@Z"(ptr %v58)
  %t5 = call i32 @"?through@@YAHAEBUAnimal@@@Z"(ptr %v59)
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?through@@YAHAEBUAnimal@@@Z"(ptr %v60)
  %t9 = mul nsw i32 %t8, 5
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?through@@YAHAEBUAnimal@@@Z"(ptr %v61)
  %t12 = mul nsw i32 %t11, 7
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v57, align 4
  %t14 = getelementptr inbounds i8, ptr %v61, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t14)
  call void @"??1Animal@@UEAA@XZ"(ptr %v61)
  call void @"??1Dog@@UEAA@XZ"(ptr %v60)
  call void @"??1Dog@@UEAA@XZ"(ptr %v59)
  call void @"??1Animal@@UEAA@XZ"(ptr %v58)
  %t15 = load i32, ptr %v57, align 4
  %t16 = load i32, ptr @"?log_value@@3HA", align 4
  %t17 = srem i32 %t16, 100000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?references@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [16 x i8], align 8
  %v66 = alloca [16 x i8], align 8
  %v67 = alloca i32, align 4
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [16 x i8], align 8
  store i32 5, ptr %v63, align 4
  store i32 3, ptr %v64, align 4
  %t0 = call ptr @"??0Counter@@QEAA@AEAHAEBH@Z"(ptr %v65, ptr %v63, ptr %v64)
  call void @"?bump@Counter@@QEAAXXZ"(ptr %v65)
  store i32 4, ptr %v64, align 4
  call void @"?bump@Counter@@QEAAXXZ"(ptr %v65)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %v65, i64 16, i1 false)
  call void @"?bump@Counter@@QEAAXXZ"(ptr %v66)
  store i32 100, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  store ptr %v67, ptr %v68, align 8
  %t1 = getelementptr inbounds i8, ptr %v68, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v68, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v68, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v69, ptr align 8 %v68, i64 16, i1 false)
  %t7 = load ptr, ptr %v69, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = call i32 @"?read@Counter@@QEBAHXZ"(ptr %v65)
  %t11 = load i32, ptr %v63, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v67, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?animals@@YAHXZ"()
  %t1 = call i32 @"?references@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Animal@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Animal@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v17, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Animal@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Dog@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Animal@@QEAA@H@Z"(ptr %t0, i32 4)
  store ptr @"??_7Dog@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Dog@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Robot@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Animal@@QEAA@H@Z"(ptr %t0, i32 2)
  store ptr @"??_7Robot@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t3, i32 7)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Robot@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Animal@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Animal@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  call void @"?note@@YAXH@Z"(i32 %t5)
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Animal@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Dog@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Dog@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  call void @"?note@@YAXH@Z"(i32 %t5)
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  call void @"??1Animal@@UEAA@XZ"(ptr %t6)
  ret void
}

$"??1Dog@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@AEAHAEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v46, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counter@@QEAA@AEAHAEBH@Z" = comdat any

define linkonce_odr dso_local void @"?bump@Counter@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t3
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"?bump@Counter@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?read@Counter@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"?read@Counter@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@H@Z" = comdat any

@"??_7Puppy@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GPuppy@@UEAAPEAXI@Z", ptr @"?sound@Puppy@@UEBAHXZ"], comdat, align 8

$"??_7Puppy@@6B@" = comdat any

@"??_7Animal@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GAnimal@@UEAAPEAXI@Z", ptr @"?sound@Animal@@UEBAHXZ"], comdat, align 8

$"??_7Animal@@6B@" = comdat any

@"??_7Dog@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GDog@@UEAAPEAXI@Z", ptr @"?sound@Dog@@UEBAHXZ"], comdat, align 8

$"??_7Dog@@6B@" = comdat any

@"??_7Robot@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GRobot@@UEAAPEAXI@Z", ptr @"?sound@Robot@@UEBAHXZ"], comdat, align 8

$"??_7Robot@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GPuppy@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Dog@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GPuppy@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GAnimal@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Animal@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GAnimal@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDog@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Dog@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDog@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GRobot@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  call void @"??1Animal@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GRobot@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?sound@Puppy@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?sound@Puppy@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sound@Animal@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?sound@Animal@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sound@Dog@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?sound@Dog@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sound@Robot@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?sound@Robot@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

