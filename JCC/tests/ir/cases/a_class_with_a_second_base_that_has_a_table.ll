target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?ask@@YAHAEBUI@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [32 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %t0 = call ptr @"??0U@@QEAA@H@Z"(ptr %v31, i32 4)
  store ptr %v31, ptr %v32, align 8
  %t1 = icmp eq ptr %v31, null
  %t2 = getelementptr inbounds i8, ptr %v31, i64 16
  %t3 = select i1 %t1, ptr null, ptr %t2
  store ptr %t3, ptr %v33, align 8
  %t4 = getelementptr inbounds i8, ptr %v31, i64 16
  %t5 = call i32 @"?ask@@YAHAEBUI@@@Z"(ptr %t4)
  %t6 = load ptr, ptr %v32, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %v33, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 0
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  %t20 = getelementptr inbounds i8, ptr %v31, i64 16
  call void @"??1I@@UEAA@XZ"(ptr %t20)
  call void @"??1O@@UEAA@XZ"(ptr %v31)
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0U@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0O@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7I@@6B@", ptr %t2, align 8
  store ptr @"??_7U@@6BO@@@", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7U@@6BI@@@", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = load i32, ptr %v24, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0U@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1I@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7I@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1I@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1O@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7O@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1O@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0O@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7O@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0O@@QEAA@XZ" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_GI@@UEAAPEAXI@Z"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7U@@6BO@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GU@@UEAAPEAXI@Z", ptr @"?kind@U@@UEBAHXZ"], comdat, align 8

$"??_7U@@6BO@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EU@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GU@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EU@@WBA@EAAPEAXI@Z" = comdat any

@"??_7U@@6BI@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?id@U@@UEBAHXZ", ptr @"??_EU@@WBA@EAAPEAXI@Z"], comdat, align 8

$"??_7U@@6BI@@@" = comdat any

@"??_7O@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GO@@UEAAPEAXI@Z", ptr @"?kind@O@@UEBAHXZ"], comdat, align 8

$"??_7O@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GI@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1I@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GI@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GU@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1I@@UEAA@XZ"(ptr %t0)
  call void @"??1O@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GU@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GO@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1O@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GO@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@U@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?kind@U@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@U@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?id@U@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@O@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?kind@O@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

