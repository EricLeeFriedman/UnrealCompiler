target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@Result@?$Proxy@HJ@@2HA" = dso_local global [4 x i8] c"\04\00\00\00", align 4

define linkonce_odr dso_local void @"??__E?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$Q@H@@QEAA@H@Z"(ptr @"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A", i32 5)
  ret void
}

$"??__E?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A@@YAXXZ" = comdat any

$"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A" = comdat any

@"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i32 6 to i8
  %t1 = call ptr @"??0?$Q@D@@QEAA@D@Z"(ptr @"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A", i8 %t0)
  ret void
}

$"??__E?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A@@YAXXZ" = comdat any

$"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A" = comdat any

@"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A" = weak_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define dso_local i32 @"?use@@YAHAEAVResult@?$Proxy@HJ@@H@Z"(ptr %a0, i32 %a1) noinline {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v45, align 8
  store i32 %a1, ptr %v46, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %v46, align 4
  %t2 = call i32 @"?inv@Result@?$Proxy@HJ@@QEAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?inv@Result@?$Proxy@HJ@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?inv@Result@?$Proxy@DF@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local ptr @"??0Result@?$Proxy@DF@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local void @"??1Result@?$Proxy@DF@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v102 = alloca [4 x i8], align 4
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca i32, align 4
  store i32 2, ptr %v102, align 4
  %t0 = call ptr @"??0Result@?$Proxy@DF@@QEAA@H@Z"(ptr %v103, i32 7)
  store i32 1, ptr %v104, align 4
  %t1 = call i32 @"?use@@YAHAEAVResult@?$Proxy@HJ@@H@Z"(ptr %v102, i32 2)
  %t2 = call i32 @"?inv@Result@?$Proxy@DF@@QEAAHH@Z"(ptr %v103, i32 20)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?inv@Result@?$Proxy@HH@@QEAAHH@Z"(ptr %v104, i32 1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?count@Result@?$Proxy@HH@@2HA", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr @"?count@Result@?$Proxy@HJ@@2HA", align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v105, align 4
  %t13 = load i32, ptr %v105, align 4
  %t14 = call i32 @"?go@?$PM@H@@QEAAHXZ"(ptr %m0)
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  %t17 = call ptr @"?get@?$Info@PEAU?$Q@H@@X@@SAPEAU?$Q@H@@XZ"()
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t16, %t19
  %t21 = call ptr @"?get@?$Info@PEAU?$Q@D@@X@@SAPEAU?$Q@D@@XZ"()
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i32, ptr @"?other@?$Info@PEAU?$Q@F@@X@@2HA", align 4
  %t26 = add nsw i32 %t24, %t25
  call void @"??1Result@?$Proxy@DF@@QEAA@XZ"(ptr %v103)
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0?$Q@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v85, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Q@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v85, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v85, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Q@D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local i32 @"?inv@Result@?$Proxy@HH@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

$"?inv@Result@?$Proxy@HH@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$PM@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr %v71, align 4
  store i32 3, ptr %v72, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$one@HJ@?$PM@H@@QEAAHAEAHAEAJ@Z"(ptr %t0, ptr %v71, ptr %v72)
  ret i32 %t1
}

$"?go@?$PM@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Info@PEAU?$Q@H@@X@@SAPEAU?$Q@H@@XZ"() comdat {
L0:
  ret ptr @"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A"
}

$"?get@?$Info@PEAU?$Q@H@@X@@SAPEAU?$Q@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Info@PEAU?$Q@D@@X@@SAPEAU?$Q@D@@XZ"() comdat {
L0:
  ret ptr @"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A"
}

$"?get@?$Info@PEAU?$Q@D@@X@@SAPEAU?$Q@D@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$one@HJ@?$PM@H@@QEAAHAEAHAEAJ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  store ptr %a1, ptr %v77, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v77, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$one@HJ@?$PM@H@@QEAAHAEAHAEAJ@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A@@YAXXZ", ptr @"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A@@YAXXZ", ptr @"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A" }]

@llvm.used = appending global [2 x ptr] [ptr @"?Empty@?$Info@PEAU?$Q@H@@X@@2U?$Q@H@@A", ptr @"?Empty@?$Info@PEAU?$Q@D@@X@@2U?$Q@D@@A"], section "llvm.metadata"

$"?count@Result@?$Proxy@HH@@2HA" = comdat any

@"?count@Result@?$Proxy@HH@@2HA" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

$"?other@?$Info@PEAU?$Q@F@@X@@2HA" = comdat any

@"?other@?$Info@PEAU?$Q@F@@X@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

