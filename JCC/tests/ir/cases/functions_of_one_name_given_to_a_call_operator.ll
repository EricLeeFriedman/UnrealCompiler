target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?connect@@YAXAEAUSignals@@P81@EAAXPEBD@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v38, align 8
  call void %t1(ptr %t0, ptr @.str.0)
  ret void
}

define dso_local void @"?connect@@YAXAEAUSignals@@P81@EAAXH@ZH@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v40 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v42, align 8
  store i32 %a2, ptr %v43, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load i32, ptr %v43, align 4
  call void %t1(ptr %t0, i32 %t2)
  ret void
}

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?number@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca ptr, align 8
  store i32 0, ptr %v60, align 4
  %t0 = call ptr @"??$?RXUSignals@@@?$Overloaded@PEBD@@QEBAP8Signals@@EAAXPEBD@ZP81@EAAX0@Z@Z"(ptr @"??$overloaded@PEBD@@3U?$Overloaded@PEBD@@B", ptr @"?activated@Signals@@QEAAXPEBD@Z")
  call void @"?connect@@YAXAEAUSignals@@P81@EAAXPEBD@Z@Z"(ptr %v60, ptr %t0)
  %t1 = call ptr @"??$?RXUSignals@@@?$Overloaded@H@@QEBAP8Signals@@EAAXH@ZP81@EAAXH@Z@Z"(ptr %v61, ptr @"?activated@Signals@@QEAAXH@Z")
  call void @"?connect@@YAXAEAUSignals@@P81@EAAXH@ZH@Z"(ptr %v60, ptr %t1, i32 3)
  store ptr null, ptr %v62, align 8
  %t2 = load i32, ptr %v60, align 4
  %t3 = call ptr @"??$?RH@?$Overloaded@H@@QEBAP6AHH@ZP6AHH@Z@Z"(ptr @"??$overloaded@H@@3U?$Overloaded@H@@B", ptr @"?number@@YAHH@Z")
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??$?RH@?$Overloaded@PEAD@@QEBAP6AHPEAD@ZP6AH0@Z@Z"(ptr @"??$overloaded@PEAD@@3U?$Overloaded@PEAD@@B", ptr @"?number@@YAHPEAD@Z")
  %t7 = call i32 %t6(ptr null)
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??RPlain@@QEBAHHP6AHH@Z@Z"(ptr %m0, i32 1, ptr @"?number@@YAHH@Z")
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v62, align 8
  %t12 = call i32 @"??RPlain@@QEBAHPEADP6AH0@Z@Z"(ptr %m1, ptr %t11, ptr @"?number@@YAHPEAD@Z")
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"?activated@Signals@@QEAAXPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i8 %t3 to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %t4, align 4
  ret void
}

$"?activated@Signals@@QEAAXPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RXUSignals@@@?$Overloaded@PEBD@@QEBAP8Signals@@EAAXPEBD@ZP81@EAAX0@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  ret ptr %t0
}

$"??$?RXUSignals@@@?$Overloaded@PEBD@@QEBAP8Signals@@EAAXPEBD@ZP81@EAAX0@Z@Z" = comdat any

define linkonce_odr dso_local void @"?activated@Signals@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?activated@Signals@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RXUSignals@@@?$Overloaded@H@@QEBAP8Signals@@EAAXH@ZP81@EAAXH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  ret ptr %t0
}

$"??$?RXUSignals@@@?$Overloaded@H@@QEBAP8Signals@@EAAXH@ZP81@EAAXH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RH@?$Overloaded@H@@QEBAP6AHH@ZP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$?RH@?$Overloaded@H@@QEBAP6AHH@ZP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RH@?$Overloaded@PEAD@@QEBAP6AHPEAD@ZP6AH0@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$?RH@?$Overloaded@PEAD@@QEBAP6AHPEAD@ZP6AH0@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??RPlain@@QEBAHHP6AHH@Z@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %v51, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??RPlain@@QEBAHHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??RPlain@@QEBAHPEADP6AH0@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %v55, align 8
  %t2 = call i32 %t0(ptr %t1)
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"??RPlain@@QEBAHPEADP6AH0@Z@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

$"??$overloaded@PEBD@@3U?$Overloaded@PEBD@@B" = comdat any

@"??$overloaded@PEBD@@3U?$Overloaded@PEBD@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"??$overloaded@H@@3U?$Overloaded@H@@B" = comdat any

@"??$overloaded@H@@3U?$Overloaded@H@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"??$overloaded@PEAD@@3U?$Overloaded@PEAD@@B" = comdat any

@"??$overloaded@PEAD@@3U?$Overloaded@PEAD@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

