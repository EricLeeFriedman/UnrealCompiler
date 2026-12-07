target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?gone@@YAXPEBU?$Count@H@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = call ptr @"?deleted@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Obj@@QEAA@XZ"(ptr %v35)
  %t1 = call i32 @"?AddRef@Obj@@QEBAIXZ"(ptr %v35)
  %t2 = call i32 @"?AddRef@Obj@@QEBAIXZ"(ptr %v35)
  %t3 = call i32 @"?Release@Obj@@QEBAIXZ"(ptr %v35)
  %t4 = call i32 @"?Release@Obj@@QEBAIXZ"(ptr %v35)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 1, ptr %v36, align 4
  %t5 = call i32 @"??$Release@$MP6AXPEBU?$Count@H@@@Z1?gone@@YAX0@Z@?$Count@H@@QEBAHXZ"(ptr %v36)
  %t6 = call ptr @"?deleted@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"?deleted@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??deleted@@YAAEAHXZ@4HA"
}

$"?deleted@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Obj@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Obj@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?AddRef@Obj@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$AddRef@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %t0)
  ret i32 %t1
}

$"?AddRef@Obj@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Release@Obj@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %t0)
  ret i32 %t1
}

$"?Release@Obj@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Release@$MP6AXPEBU?$Count@H@@@Z1?gone@@YAX0@Z@?$Count@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, -1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?gone@@YAXPEBU?$Count@H@@@Z"(ptr %t5)
  br label %L2
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"??$Release@$MP6AXPEBU?$Count@H@@@Z1?gone@@YAX0@Z@?$Count@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$AddRef@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ugt i32 %t4, 100
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %t6)
  br label %L2
L2:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

$"??$AddRef@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, -1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?DeleteThis@Obj@@CAXPEBU?$Count@I@@@Z"(ptr %t5)
  br label %L2
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"??$Release@$MP6AXPEBU?$Count@I@@@Z1?DeleteThis@Obj@@CAX0@Z@?$Count@I@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"?DeleteThis@Obj@@CAXPEBU?$Count@I@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = call ptr @"?deleted@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?DeleteThis@Obj@@CAXPEBU?$Count@I@@@Z" = comdat any

$"?n@?1??deleted@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??deleted@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

