target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

@"?G@@3UNoneDec@@B" = internal constant <{ ptr }> <{ ptr @"??_7NoneDec@@6B@" }>, align 8

define dso_local ptr @"?get@@YAPEBUDec@@H@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v34, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi ptr [ @"static.37.1", %L4 ], [ @"static.38.2", %L5 ]
  br label %L3
L3:
  %t5 = phi ptr [ @"static.36.0", %L1 ], [ %t4, %L6 ]
  ret ptr %t5
}

define dso_local i32 @"?ext@@YAHXZ"() {
L0:
  ret i32 42
}

define dso_local ptr @"?get2@@YAPEBUDec@@H@Z"(i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load atomic i32, ptr @"static.52.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.52.3.guard")
  %t4 = load atomic i32, ptr @"static.52.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v52 = getelementptr inbounds i8, ptr @"static.52.3", i64 0
  store ptr @"??_7Dec@@6B@", ptr %v52, align 8
  store ptr @"??_7Rt@@6B@", ptr %v52, align 8
  %t6 = getelementptr inbounds i8, ptr %v52, i64 8
  %t7 = call i32 @"?ext@@YAHXZ"()
  store i32 %t7, ptr %t6, align 4
  call void @_Init_thread_footer(ptr @"static.52.3.guard")
  br label %L3
L3:
  %t8 = load i32, ptr %v50, align 4
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t10 = phi ptr [ @"static.52.3", %L4 ], [ @"static.53.4", %L5 ]
  ret ptr %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca i32, align 4
  store i32 0, ptr %v55, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v55, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v55, align 4
  %t3 = call ptr @"?get@@YAPEBUDec@@H@Z"(i32 %t2)
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  call void @"?put@@YAXH@Z"(i32 %t7)
  br label %L3
L3:
  %t8 = load i32, ptr %v55, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v55, align 4
  br label %L1
L4:
  %t10 = load ptr, ptr @"?G@@3UNoneDec@@B", align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr @"?G@@3UNoneDec@@B")
  call void @"?put@@YAXH@Z"(i32 %t13)
  %t14 = call ptr @"?get2@@YAPEBUDec@@H@Z"(i32 0)
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 0
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(ptr %t14)
  call void @"?put@@YAXH@Z"(i32 %t18)
  %t19 = call ptr @"?get2@@YAPEBUDec@@H@Z"(i32 1)
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 0
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19)
  call void @"?put@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t24
}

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

@"??_7NoneDec@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@NoneDec@@UEBAHXZ"], comdat, align 8

$"??_7NoneDec@@6B@" = comdat any

@"??_7BlockDec@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@BlockDec@@UEBAHXZ"], comdat, align 8

$"??_7BlockDec@@6B@" = comdat any

@"??_7Multi@@6BDec@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@Multi@@UEBAHXZ"], comdat, align 8

$"??_7Multi@@6BDec@@@" = comdat any

@"??_7Multi@@6BTwo@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?a@Two@@UEBAHXZ"], comdat, align 8

$"??_7Multi@@6BTwo@@@" = comdat any

@"??_7Rt@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@Rt@@UEBAHXZ"], comdat, align 8

$"??_7Rt@@6B@" = comdat any

@"??_7Dec@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@Dec@@UEBAHXZ"], comdat, align 8

$"??_7Dec@@6B@" = comdat any

@"??_7Named@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?run@Named@@UEBAHXZ"], comdat, align 8

$"??_7Named@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?run@NoneDec@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?run@NoneDec@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@BlockDec@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?run@BlockDec@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@Multi@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?run@Multi@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?a@Two@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?a@Two@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@Rt@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?run@Rt@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@Dec@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?run@Dec@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@Named@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  ret i32 %t6
}

$"?run@Named@@UEBAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"nm\00", align 1

@"static.36.0" = internal constant <{ ptr }> <{ ptr @"??_7NoneDec@@6B@" }>, align 8

@"static.37.1" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"??_7BlockDec@@6B@", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@"static.38.2" = internal constant <{ ptr, ptr }> <{ ptr @"??_7Multi@@6BDec@@@", ptr @"??_7Multi@@6BTwo@@@" }>, align 8

@"static.52.3" = internal global [16 x i8] zeroinitializer, align 8

@"static.52.3.guard" = internal global i32 0, align 4

@"static.53.4" = internal constant <{ ptr, ptr }> <{ ptr @"??_7Named@@6B@", ptr @.str.0 }>, align 8

