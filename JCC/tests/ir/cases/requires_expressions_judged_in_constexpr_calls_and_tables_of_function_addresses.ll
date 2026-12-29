target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v145 = alloca ptr, align 8
  store ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", ptr %v145, align 8
  %t0 = load ptr, ptr %v145, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 5, %t3
  %t5 = load ptr, ptr %v145, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(i32 4)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v145, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14(i32 2, i32 3)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t10, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$flags@US@@@@YA?AW4F@@XZ"() comdat {
L0:
  %v77 = alloca i32, align 4
  store i32 0, ptr %v77, align 4
  %t0 = call ptr @"??_5@YAAEAW4F@@AEAW40@W40@@Z"(ptr %v77, i32 1)
  %t1 = call ptr @"??_5@YAAEAW4F@@AEAW40@W40@@Z"(ptr %v77, i32 4)
  %t2 = load i32, ptr %v77, align 4
  ret i32 %t2
}

$"??$flags@US@@@@YA?AW4F@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$FC@US@@@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load i32, ptr %v48, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$FC@US@@@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$FA@US@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$FA@US@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$make_tup@P6AHH@ZP6AHHH@Z@@YA?AU?$Tup@P6AHH@ZP6AHHH@Z@@P6AHH@ZP6AHHH@Z@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v147 = alloca ptr, align 8
  %v148 = alloca ptr, align 8
  store ptr %a0, ptr %v147, align 8
  store ptr %a1, ptr %v148, align 8
  %t0 = load ptr, ptr %v148, align 8
  %t1 = load ptr, ptr %v147, align 8
  %t2 = call ptr @"??0?$Tup@P6AHH@ZP6AHHH@Z@@QEAA@P6AHH@ZP6AHHH@Z@Z"(ptr %ret, ptr %t1, ptr %t0)
  ret void
}

$"??$make_tup@P6AHH@ZP6AHHH@Z@@YA?AU?$Tup@P6AHH@ZP6AHHH@Z@@P6AHH@ZP6AHHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??_5@YAAEAW4F@@AEAW40@W40@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"??U@YA?AW4F@@W40@0@Z"(i32 %t2, i32 %t0)
  %t4 = load ptr, ptr %v19, align 8
  store i32 %t3, ptr %t4, align 4
  ret ptr %t4
}

$"??_5@YAAEAW4F@@AEAW40@W40@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@P6AHH@ZP6AHHH@Z@@QEAA@P6AHH@ZP6AHHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v109, align 8
  store ptr %a1, ptr %v147, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v109, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v147, align 8
  %t5 = call ptr @"??0?$Tup@P6AHHH@Z@@QEAA@P6AHHH@Z@Z"(ptr %t3, ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Tup@P6AHH@ZP6AHHH@Z@@QEAA@P6AHH@ZP6AHHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??U@YA?AW4F@@W40@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = or i32 %t0, %t1
  ret i32 %t2
}

$"??U@YA?AW4F@@W40@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@P6AHHH@Z@@QEAA@P6AHHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v109, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Tup@P6AHHH@Z@@QEAA@P6AHHH@Z@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B@@YAXXZ", ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B" }]

@llvm.used = appending global [1 x ptr] [ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$flags@US@@@@YA?AW4F@@XZ"()
  store i32 %t0, ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", align 4
  %t1 = getelementptr inbounds i8, ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", i64 4
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr @"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B", i64 8
  call void @"??$make_tup@P6AHH@ZP6AHHH@Z@@YA?AU?$Tup@P6AHH@ZP6AHHH@Z@@P6AHH@ZP6AHHH@Z@Z"(ptr sret([24 x i8]) align 8 %t3, ptr @"??$FA@US@@@@YAHH@Z", ptr @"??$FC@US@@@@YAHHH@Z")
  ret void
}

$"??__E?$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B@@YAXXZ" = comdat any

$"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B" = comdat any

@"??$Instance@US@@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@3U?$Table@$MP6AHH@Z1??$FA@US@@@@YAHH@Z$MP6AHHH@Z1??$FC@US@@@@YAHHH@Z@@B" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

