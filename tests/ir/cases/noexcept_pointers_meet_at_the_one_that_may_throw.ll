target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c@@3_NA" = dso_local global i8 0, align 1

define dso_local void @"?plain@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?quiet@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?takes@@YAXP6AXXZ@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret void
}

define dso_local void @"?takes_member@@YAXP8S@@EAAXXZ@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i8, ptr @"?c@@3_NA", align 1
  %t1 = trunc i8 %t0 to i1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"?plain@@YAXXZ", %L1 ], [ @"?quiet@@YAXXZ", %L2 ]
  call void @"?takes@@YAXP6AXXZ@Z"(ptr %t2)
  %t3 = load i8, ptr @"?c@@3_NA", align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi ptr [ @"?quiet@@YAXXZ", %L4 ], [ @"?plain@@YAXXZ", %L5 ]
  call void @"?takes@@YAXP6AXXZ@Z"(ptr %t5)
  %t6 = load i8, ptr @"?c@@3_NA", align 1
  %t7 = trunc i8 %t6 to i1
  br i1 %t7, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t8 = phi ptr [ @"?m@S@@QEAAXXZ", %L7 ], [ @"?n@S@@QEAAXXZ", %L8 ]
  call void @"?takes_member@@YAXP8S@@EAAXXZ@Z"(ptr %t8)
  %t9 = zext i1 true to i32
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = zext i1 false to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local void @"?m@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?m@S@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?n@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?n@S@@QEAAXXZ" = comdat any

