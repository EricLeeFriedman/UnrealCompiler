target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$Add@U?$H@$00@@U?$H@$0?0@@@@QEAAHXZ"(ptr %v31)
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?f@?$Add@U?$H@$00@@U?$H@$0?1@@@@QEAAHXZ"(ptr %v32)
  %t3 = icmp eq i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t5 = phi i32 [ 7, %L3 ], [ 0, %L4 ]
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?f@?$Add@U?$H@$00@@U?$H@$0?0@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?f@?$Add@U?$H@$00@@U?$H@$0?0@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Add@U?$H@$00@@U?$H@$0?1@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$Add@U?$H@$00@@U?$H@$0?1@@@@QEAAHXZ" = comdat any

