target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kTold@@3QBHB" = dso_local constant [9 x i32] [i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 8, i32 16], align 16

define dso_local i32 @"?f@D@@UEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local void @"?g@D@@UEAAXH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  ret void
}

define dso_local i32 @"?h@D@@UEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

define dso_local i32 @"?use@@YAHPEAUI@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0, i32 4)
  %t4 = load ptr, ptr %v36, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  %t9 = load ptr, ptr %v36, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 2
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %t9)
  %t14 = add nsw i32 %t8, %t13
  ret i32 %t14
}

define dso_local i32 @"?ask@@YAHPEAUOf@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v48 = alloca [16 x i8], align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store ptr @"??_7Base@@6B@", ptr %v48, align 8
  store ptr @"??_7I@@6B@", ptr %v48, align 8
  store ptr @"??_7C@@6B@", ptr %v48, align 8
  store ptr @"??_7Base@@6B@", ptr %v49, align 8
  store ptr @"??_7I@@6B@", ptr %v49, align 8
  store ptr @"??_7D@@6B@", ptr %v49, align 8
  store ptr @"??_7Of@@6B@", ptr %v50, align 8
  store ptr @"??_7G@@6B@", ptr %v50, align 8
  %t0 = call i32 @"?use@@YAHPEAUI@@@Z"(ptr %v48)
  %t1 = call i32 @"?use@@YAHPEAUI@@@Z"(ptr %v49)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?ask@@YAHPEAUOf@@@Z"(ptr %v50)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v51, align 4
  store ptr @"?kTold@@3QBHB", ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr @"?kTold@@3QBHB", i64 36
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v52, align 4
  %t13 = load i32, ptr %v51, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load i32, ptr %v52, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v51, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v51, align 4
  ret i32 %t19
}

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"_purecall", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7C@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?f@C@@UEAAHXZ", ptr @"?g@C@@UEAAXH@Z", ptr @"?h@C@@UEBAHXZ"], comdat, align 8

$"??_7C@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?f@D@@UEAAHXZ", ptr @"?g@D@@UEAAXH@Z", ptr @"?h@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7Of@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Of@@6B@" = comdat any

@"??_7G@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@G@@UEAAHXZ"], comdat, align 8

$"??_7G@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@C@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@C@@UEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?g@C@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"?g@C@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@C@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?h@C@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@G@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"?get@G@@UEAAHXZ" = comdat any

declare dso_local void @_purecall()

