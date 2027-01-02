target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$reg@$$BY09D@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 10
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@@3HA", align 4
  ret i32 1
}

$"??$reg@$$BY09D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$reg@$$BY0GE@D@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 100
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@@3HA", align 4
  ret i32 1
}

$"??$reg@$$BY0GE@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$reg@$$BY0DOI@D@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1000
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr @"?n@@3HA", align 4
  ret i32 1
}

$"??$reg@$$BY0DOI@D@@YAHXZ" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$registered@$$BY09D@@3HA@@YAXXZ", ptr @"??$registered@$$BY09D@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$registered@$$BY0GE@D@@3HA@@YAXXZ", ptr @"??$registered@$$BY0GE@D@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$registered@$$BY0DOI@D@@3HA@@YAXXZ", ptr @"??$registered@$$BY0DOI@D@@3HA" }]

@llvm.used = appending global [3 x ptr] [ptr @"??$registered@$$BY09D@@3HA", ptr @"??$registered@$$BY0GE@D@@3HA", ptr @"??$registered@$$BY0DOI@D@@3HA"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?$registered@$$BY09D@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$reg@$$BY09D@@YAHXZ"()
  store i32 %t0, ptr @"??$registered@$$BY09D@@3HA", align 4
  ret void
}

$"??__E?$registered@$$BY09D@@3HA@@YAXXZ" = comdat any

$"??$registered@$$BY09D@@3HA" = comdat any

@"??$registered@$$BY09D@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$registered@$$BY0GE@D@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$reg@$$BY0GE@D@@YAHXZ"()
  store i32 %t0, ptr @"??$registered@$$BY0GE@D@@3HA", align 4
  ret void
}

$"??__E?$registered@$$BY0GE@D@@3HA@@YAXXZ" = comdat any

$"??$registered@$$BY0GE@D@@3HA" = comdat any

@"??$registered@$$BY0GE@D@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$registered@$$BY0DOI@D@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$reg@$$BY0DOI@D@@YAHXZ"()
  store i32 %t0, ptr @"??$registered@$$BY0DOI@D@@3HA", align 4
  ret void
}

$"??__E?$registered@$$BY0DOI@D@@3HA@@YAXXZ" = comdat any

$"??$registered@$$BY0DOI@D@@3HA" = comdat any

@"??$registered@$$BY0DOI@D@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

