target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?Static@?$SLayout@$0A@@@SAAEAUDesc@@XZ"() {
L0:
  ret ptr @"static.25.2"
}

define dso_local ptr @"?Get@?$SLayout@$0A@@@UEBAAEBUDesc@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?Static@?$SLayout@$0A@@@SAAEAUDesc@@XZ"()
  ret ptr %t0
}

define dso_local ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"() {
L0:
  ret ptr @"static.28.10"
}

define dso_local ptr @"?Get@?$SLayout@$00@@UEBAAEBUDesc@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"()
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

@"static.25.2" = internal global [4 x i8] c"\01\00\00\00", align 4

@"static.28.10" = internal global [4 x i8] c"\02\00\00\00", align 4

