target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3HA" = internal global i32 1, align 4

@"?r@@3HA" = internal global i32 2, align 4

$"?in@S@@2HA" = comdat any

@"?in@S@@2HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?iv@@3HA" = comdat any

@"?iv@@3HA" = linkonce_odr dso_local global i32 3, comdat, align 4

define internal void @"?sf@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 1
}

@llvm.used = appending global [5 x ptr] [ptr @"?a@@3HA", ptr @"?r@@3HA", ptr @"?in@S@@2HA", ptr @"?iv@@3HA", ptr @"?sf@@YAXXZ"], section "llvm.metadata"

