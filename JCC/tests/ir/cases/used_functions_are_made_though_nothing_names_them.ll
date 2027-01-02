target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = internal global i32 0, align 4

define weak_odr dso_local void @"?alone@@YAXXZ"() comdat {
L0:
  ret void
}

$"?alone@@YAXXZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pick@US@@@@YAHPEAUS@@H@Z"(ptr null, i32 0)
  %t1 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$pick@US@@@@YAHPEAUS@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  ret i32 0
}

$"??$pick@US@@@@YAHPEAUS@@H@Z" = comdat any

define weak_odr dso_local void @"?force@?$Reg@US@@@@SAXXZ"() comdat {
L0:
  ret void
}

$"?force@?$Reg@US@@@@SAXXZ" = comdat any

define weak_odr dso_local void @"?bind@?$Looked@DUS@@@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"??$lengths@US@@@@3HA", align 4
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?total@@3HA", align 4
  ret void
}

$"?bind@?$Looked@DUS@@@@UEAAXXZ" = comdat any

define internal i32 @"?count@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3HA", align 4
  %t4 = load i32, ptr %v12, align 4
  ret i32 %t4
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?made@?$Reg@US@@@@2HA@@YAXXZ", ptr @"?made@?$Reg@US@@@@2HA" }]

@llvm.used = appending global [3 x ptr] [ptr @"?alone@@YAXXZ", ptr @"?force@?$Reg@US@@@@SAXXZ", ptr @"?made@?$Reg@US@@@@2HA"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?made@?$Reg@US@@@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  %t1 = call i32 @"?count@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr @"?made@?$Reg@US@@@@2HA", align 4
  ret void
}

$"??__E?made@?$Reg@US@@@@2HA@@YAXXZ" = comdat any

$"?made@?$Reg@US@@@@2HA" = comdat any

@"?made@?$Reg@US@@@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??$lengths@US@@@@3HA" = comdat any

@"??$lengths@US@@@@3HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

