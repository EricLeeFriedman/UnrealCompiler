target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?number@N@U@@3HA" = dso_local global i32 30, align 4

define dso_local i32 @"?first@N@V@U@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?member@S@N@V@U@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

define dso_local i32 @"?declared@N@U@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = call i32 @"?first@N@V@U@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?second@N@U@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call i32 @"?member@S@N@V@U@@QEAAHXZ"(ptr %v25)
  %t1 = call i32 @"?declared@N@U@@YAHH@Z"(i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?number@N@U@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?second@N@U@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?second@N@U@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

