target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 7
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?C@?$S@$0A@@@2HB@@YAXXZ", ptr @"?C@?$S@$0A@@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?C@?$S@$00@@2HB@@YAXXZ", ptr @"?C@?$S@$00@@2HB" }]

@llvm.used = appending global [2 x ptr] [ptr @"?C@?$S@$0A@@@2HB", ptr @"?C@?$S@$00@@2HB"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?C@?$S@$0A@@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?C@?$S@$00@@2HB", align 4
  store i32 %t0, ptr @"?C@?$S@$0A@@@2HB", align 4
  ret void
}

$"??__E?C@?$S@$0A@@@2HB@@YAXXZ" = comdat any

$"?C@?$S@$0A@@@2HB" = comdat any

@"?C@?$S@$0A@@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?C@?$S@$00@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?C@?$S@$0A@@@2HB", align 4
  store i32 %t0, ptr @"?C@?$S@$00@@2HB", align 4
  ret void
}

$"??__E?C@?$S@$00@@2HB@@YAXXZ" = comdat any

$"?C@?$S@$00@@2HB" = comdat any

@"?C@?$S@$00@@2HB" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

