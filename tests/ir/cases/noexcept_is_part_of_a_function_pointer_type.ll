target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?plain@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?quiet@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?old_quiet@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local void @"?takes_quiet@@YAXP6AXX_E@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret void
}

define dso_local void @"?takes_plain@@YAXP6AXXZ@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret void
}

define dso_local void @"?takes_ref@@YAXA6AXX_E@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret void
}

define dso_local i32 @"?takes_binary@@YAHP6AHHH@_E@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 0
}

define dso_local void @"?takes_member@@YAXP8S@@EAAXX_E@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret void
}

define dso_local void @"?takes_member_plain@@YAXP8S@@EAAXXZ@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?takes_quiet@@YAXP6AXX_E@Z"(ptr @"?quiet@@YAXXZ")
  call void @"?takes_quiet@@YAXP6AXX_E@Z"(ptr @"?old_quiet@@YAXXZ")
  call void @"?takes_plain@@YAXP6AXXZ@Z"(ptr @"?plain@@YAXXZ")
  call void @"?takes_plain@@YAXP6AXXZ@Z"(ptr @"?quiet@@YAXXZ")
  call void @"?takes_ref@@YAXA6AXX_E@Z"(ptr @"?quiet@@YAXXZ")
  call void @"?takes_member@@YAXP8S@@EAAXX_E@Z"(ptr @"?m@S@@QEAAXXZ")
  call void @"?takes_member_plain@@YAXP8S@@EAAXXZ@Z"(ptr @"?m@S@@QEAAXXZ")
  call void @"?takes_member_plain@@YAXP8S@@EAAXXZ@Z"(ptr @"?n@S@@QEAAXXZ")
  %t0 = call i32 @"?takes_binary@@YAHP6AHHH@_E@Z"(ptr @"?add@@YAHHH@Z")
  ret i32 %t0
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

