target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 8, i1 false)
  store ptr @.str.0, ptr %v21, align 8
  %t0 = call ptr @"?what@Text@@QEBAPEBDXZ"(ptr %v21)
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = call i32 @"?length@Text@@QEBAHXZ"(ptr %v21)
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"?what@Text@@QEBAPEBDXZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?c_str@Text@@QEBAPEBDXZ"(ptr %t0)
  ret ptr %t1
L2:
  %cs2 = catchswitch within none [label %L4] unwind label %L1
L4:
  %cp4 = catchpad within %cs2 [ptr null, i32 64, ptr null]
  catchret from %cp4 to label %L3
L3:
  ret ptr null
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"?what@Text@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"?length@Text@@QEBAHXZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?c_str@Text@@QEBAPEBDXZ"(ptr %t0)
  store ptr %t1, ptr %v18, align 8
  br label %L4
L4:
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = icmp ne i8 %t3, 0
  br i1 %t4, label %L5, label %L7
L5:
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v17, align 4
  br label %L6
L6:
  %t7 = load ptr, ptr %v18, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store ptr %t8, ptr %v18, align 8
  br label %L4
L7:
  br label %L3
L2:
  %cs2 = catchswitch within none [label %L8, label %L9] unwind label %L1
L8:
  %cp8 = catchpad within %cs2 [ptr @"??_R0H@8", i32 8, ptr %v19]
  %t9 = load ptr, ptr %v19, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v17, align 4
  catchret from %cp8 to label %L3
L9:
  %cp9 = catchpad within %cs2 [ptr null, i32 64, ptr null]
  %t11 = sub nsw i32 0, 1
  store i32 %t11, ptr %v17, align 4
  catchret from %cp9 to label %L3
L3:
  %t12 = load i32, ptr %v17, align 4
  ret i32 %t12
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"?length@Text@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?c_str@Text@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?c_str@Text@@QEBAPEBDXZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @__std_terminate()

@.str.0 = private unnamed_addr constant [6 x i8] c"seven\00", align 1

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

