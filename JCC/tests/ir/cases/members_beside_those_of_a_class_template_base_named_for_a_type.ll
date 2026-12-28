target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?td@@3U?$TD@H@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?nb@@3UNB@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?ci@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call i32 %t0(i32 0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?with3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?with4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?with5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  ret void
}

define internal i32 @"?with3@@YAHXZ"() {
L0:
  %v52 = alloca ptr, align 8
  store ptr @"?m@NB@@QEAAHD@Z", ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = trunc i32 0 to i8
  %t2 = call i32 %t0(ptr @"?nb@@3UNB@@A", i8 %t1)
  ret i32 %t2
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v60, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal i32 @"?with4@@YAHXZ"() {
L0:
  %v55 = alloca ptr, align 8
  store ptr @"?m@?$TD@H@@QEAAHPEAH@Z", ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call i32 %t0(ptr @"?td@@3U?$TD@H@@A", ptr null)
  ret i32 %t1
}

define internal i32 @"?with5@@YAHXZ"() {
L0:
  %v58 = alloca ptr, align 8
  store ptr @"?k@?$TB@H@@QEAAHH@Z", ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = call i32 %t0(ptr @"?td@@3U?$TD@H@@A", i32 0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?m@NB@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v35, align 1
  ret i32 24
}

$"?m@NB@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$TD@H@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 22
}

$"?m@?$TD@H@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@?$TB@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  ret i32 31
}

$"?k@?$TB@H@@QEAAHH@Z" = comdat any

