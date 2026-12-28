target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?ref@?$Holder@H@@2AEAHEA", align 8
  store i32 7, ptr %t0, align 4
  %t1 = load ptr, ptr @"?ref@?$Holder@H@@2AEAHEA", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr @"?g@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"?make@?$Holder@H@@SAAEAHXZ"() comdat {
L0:
  ret ptr @"?g@@3HA"
}

$"?make@?$Holder@H@@SAAEAHXZ" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?ref@?$Holder@H@@2AEAHEA@@YAXXZ", ptr @"?ref@?$Holder@H@@2AEAHEA" }]

@llvm.used = appending global [1 x ptr] [ptr @"?ref@?$Holder@H@@2AEAHEA"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?ref@?$Holder@H@@2AEAHEA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?make@?$Holder@H@@SAAEAHXZ"()
  store ptr %t0, ptr @"?ref@?$Holder@H@@2AEAHEA", align 8
  ret void
}

$"??__E?ref@?$Holder@H@@2AEAHEA@@YAXXZ" = comdat any

$"?ref@?$Holder@H@@2AEAHEA" = comdat any

@"?ref@?$Holder@H@@2AEAHEA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

