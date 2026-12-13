target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %t0 = call ptr @"??0C4@@QEAA@XZ"(ptr @"static.52.0", i32 1)
  store ptr @"static.52.0", ptr %v53, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = select i1 %t2, ptr null, ptr %t3
  store ptr %t4, ptr %v54, align 8
  %t5 = load ptr, ptr %v54, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  call void @"?put@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %v54, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds ptr, ptr %t17, i64 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call ptr %t19(ptr %t16, i32 0)
  %t21 = call ptr @"??0E@@QEAA@XZ"(ptr @"static.55.0", i32 1)
  store ptr @"static.55.0", ptr %v56, align 8
  %t22 = load ptr, ptr %v56, align 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %t22, i64 %t26
  %t28 = load ptr, ptr %t27, align 8
  %t29 = getelementptr inbounds ptr, ptr %t28, i64 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call ptr %t30(ptr %t27, i32 0)
  %t32 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0C4@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_8C4@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 48
  %t4 = call ptr @"??0C0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 64
  %t6 = call ptr @"??0C1@@QEAA@XZ"(ptr %t5)
  br label %L2
L2:
  %t7 = call ptr @"??0C0@@QEAA@XZ"(ptr %t0)
  %t8 = getelementptr inbounds i8, ptr %t0, i64 16
  %t9 = call ptr @"??0C2@@QEAA@XZ"(ptr %t8, i32 0)
  store ptr @"??_7C4@@6BC0@@@", ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7C4@@6BC2@@@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t0, i64 24
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  store ptr @"??_7C4@@6BC0@@C2@@@", ptr %t16, align 8
  %t17 = getelementptr inbounds i8, ptr %t0, i64 24
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t21
  store ptr @"??_7C4@@6BC1@@@", ptr %t22, align 8
  %t23 = load ptr, ptr %this.addr, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 40
  store i32 40, ptr %t24, align 4
  call void @"?put@@YAXH@Z"(i32 5)
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??0C4@@QEAA@XZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8E@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = call ptr @"??0C0@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = call ptr @"??0D@@QEAA@XZ"(ptr %t0, i32 0)
  %t5 = load ptr, ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t0, i64 %t8
  store ptr @"??_7E@@6B@", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  call void @"?put@@YAXH@Z"(i32 7)
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0E@@QEAA@XZ" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0C0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  call void @"?put@@YAXH@Z"(i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7C1@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 10, ptr %t3, align 4
  call void @"?put@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8C2@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0C0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  store ptr @"??_7C2@@6B0@@", ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7C2@@6BC0@@@", ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  store i32 20, ptr %t12, align 4
  call void @"?put@@YAXH@Z"(i32 3)
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0C2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = call ptr @"??0C0@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7D@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  call void @"?put@@YAXH@Z"(i32 6)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0D@@QEAA@XZ" = comdat any

@"??_7C4@@6BC0@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GC4@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C4@@6BC0@@@" = comdat any

@"??_7C4@@6BC2@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@C2@@UEAAHXZ"], comdat, align 8

$"??_7C4@@6BC2@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EC4@@WDA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -48
  %t1 = tail call ptr @"??_GC4@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EC4@@WDA@EAAPEAXI@Z" = comdat any

@"??_7C4@@6BC0@@C2@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EC4@@WDA@EAAPEAXI@Z"], comdat, align 8

$"??_7C4@@6BC0@@C2@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EC4@@WEA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -64
  %t1 = tail call ptr @"??_GC4@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EC4@@WEA@EAAPEAXI@Z" = comdat any

@"??_7C4@@6BC1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_EC4@@WEA@EAAPEAXI@Z", ptr @"?f@C1@@UEAAHXZ"], comdat, align 8

$"??_7C4@@6BC1@@@" = comdat any

@"??_7E@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GE@@UEAAPEAXI@Z"], comdat, align 8

$"??_7E@@6B@" = comdat any

@"??_7C0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GC0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C0@@6B@" = comdat any

@"??_7C1@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GC1@@UEAAPEAXI@Z", ptr @"?f@C1@@UEAAHXZ"], comdat, align 8

$"??_7C1@@6B@" = comdat any

@"??_7C2@@6B0@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@C2@@UEAAHXZ"], comdat, align 8

$"??_7C2@@6B0@@" = comdat any

@"??_7C2@@6BC0@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GC2@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C2@@6BC0@@@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GC4@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C4@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 64
  call void @"??1C1@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  call void @"??1C0@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 88)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC4@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GE@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -8
  %t0 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1E@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1C0@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 24)
  br label %L2
L2:
  ret ptr %start
}

$"??_GE@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C0@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC1@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C1@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC1@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC2@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1C2@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1C0@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GC2@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -8
  %t0 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1C0@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 24)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@C2@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?g@C2@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@C1@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@C1@@UEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1C4@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C4@@6BC0@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7C4@@6BC2@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr @"??_7C4@@6BC0@@C2@@@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 24
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr @"??_7C4@@6BC1@@@", ptr %t13, align 8
  %t14 = sub nsw i32 0, 5
  call void @"?put@@YAXH@Z"(i32 %t14)
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = getelementptr inbounds i8, ptr %t16, i64 24
  call void @"??1C2@@UEAA@XZ"(ptr %t17)
  call void @"??1C0@@UEAA@XZ"(ptr %t15)
  ret void
}

$"??1C4@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C1@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C1@@6B@", ptr %t0, align 8
  %t1 = sub nsw i32 0, 2
  call void @"?put@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"??1C0@@UEAA@XZ"(ptr %t2)
  ret void
}

$"??1C1@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C0@@6B@", ptr %t0, align 8
  %t1 = sub nsw i32 0, 1
  call void @"?put@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1E@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7E@@6B@", ptr %t5, align 8
  %t6 = sub nsw i32 0, 7
  call void @"?put@@YAXH@Z"(i32 %t6)
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t8)
  ret void
}

$"??1E@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C2@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C2@@6B0@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr @"??_7C2@@6BC0@@@", ptr %t6, align 8
  %t7 = sub nsw i32 0, 3
  call void @"?put@@YAXH@Z"(i32 %t7)
  br label %L1
L1:
  %t8 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C2@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7D@@6B@", ptr %t5, align 8
  %t6 = sub nsw i32 0, 6
  call void @"?put@@YAXH@Z"(i32 %t6)
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"static.52.0" = internal global [88 x i8] zeroinitializer, align 16

@"static.55.0" = internal global [24 x i8] zeroinitializer, align 16

$"??_8C4@@7B@" = comdat any

@"??_8C4@@7B@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 -24, i32 24, i32 40], comdat, align 4

$"??_8E@@7B@" = comdat any

@"??_8E@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8C2@@7B@" = comdat any

@"??_8C2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

