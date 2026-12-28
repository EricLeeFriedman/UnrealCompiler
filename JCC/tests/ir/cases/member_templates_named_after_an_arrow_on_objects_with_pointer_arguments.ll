target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 1, i1 false)
  %t0 = call zeroext i1 @"?IsSet@?$TOptional@U?$TTuple@PEBHH@@@@QEBA_NXZ"(ptr %v28)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call ptr @"??C?$TOptional@U?$TTuple@PEBHH@@@@QEAAPEAU?$TTuple@PEBHH@@XZ"(ptr %v28)
  %t2 = call i32 @"??$Get@$0A@@?$TTuple@PEBHH@@QEBAHXZ"(ptr %t1)
  %t3 = icmp eq i32 %t2, 5
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"?Get@?$TOptional@U?$TTuple@PEBHH@@@@QEBAHH@Z"(ptr %v28, i32 3)
  %t6 = icmp eq i32 %t5, 3
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t8 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t8
}

define linkonce_odr dso_local zeroext i1 @"?IsSet@?$TOptional@U?$TTuple@PEBHH@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?IsSet@?$TOptional@U?$TTuple@PEBHH@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$TOptional@U?$TTuple@PEBHH@@@@QEAAPEAU?$TTuple@PEBHH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??C?$TOptional@U?$TTuple@PEBHH@@@@QEAAPEAU?$TTuple@PEBHH@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$Get@$0A@@?$TTuple@PEBHH@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add nsw i32 0, 5
  ret i32 %t0
}

$"??$Get@$0A@@?$TTuple@PEBHH@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$TOptional@U?$TTuple@PEBHH@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

$"?Get@?$TOptional@U?$TTuple@PEBHH@@@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

