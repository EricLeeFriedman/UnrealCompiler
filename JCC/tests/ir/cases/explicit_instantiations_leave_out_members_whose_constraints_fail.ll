target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 2, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 0, ptr %v41, align 4
  call void @"?Go@Inner@?$Context@$0A@@@SAXAEAUDesc@@@Z"(ptr %v41)
  call void @"?Init@?$Link@$0A@@?$Context@$00@@SAXAEAUDesc@@@Z"(ptr %v41)
  %t0 = call i32 @"?Change@?$Context@$00@@QEAAHH@Z"(ptr %v39, i32 5)
  %t1 = icmp eq i32 %t0, 5
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?Read@?$Context@$00@@QEBAHXZ"(ptr %v39)
  %t3 = icmp eq i32 %t2, 5
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"?Read@?$Context@$0A@@@QEBAHXZ"(ptr %v40)
  %t6 = icmp eq i32 %t5, 2
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = load i32, ptr %v41, align 4
  %t9 = icmp eq i32 %t8, 12
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t11
}

define weak_odr dso_local void @"?Go@Inner@?$Context@$0A@@@SAXAEAUDesc@@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Go@Inner@?$Context@$0A@@@SAXAEAUDesc@@@Z" = comdat any

define linkonce_odr dso_local void @"?Init@?$Link@$0A@@?$Context@$00@@SAXAEAUDesc@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Init@?$Link@$0A@@?$Context@$00@@SAXAEAUDesc@@@Z" = comdat any

define weak_odr dso_local i32 @"?Change@?$Context@$00@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load i32, ptr %v34, align 4
  ret i32 %t2
}

$"?Change@?$Context@$00@@QEAAHH@Z" = comdat any

define weak_odr dso_local i32 @"?Read@?$Context@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Read@?$Context@$00@@QEBAHXZ" = comdat any

define weak_odr dso_local i32 @"?Read@?$Context@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Read@?$Context@$0A@@@QEBAHXZ" = comdat any

define weak_odr dso_local void @"?Go@Inner@?$Context@$00@@SAXAEAUDesc@@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Go@Inner@?$Context@$00@@SAXAEAUDesc@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

