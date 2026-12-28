target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0VertexId@@QEAA@H@Z"(ptr %v42, i32 3)
  %t1 = call ptr @"??0VertexId@@QEAA@H@Z"(ptr %v43, i32 3)
  %t2 = call zeroext i1 @"?matches@?$Funcs@UVertexId@@@@SA_NAEBUVertexId@@0@Z"(ptr %v42, ptr %v43)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0VertexId@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call ptr @"??0Id@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0VertexId@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?matches@?$Funcs@UVertexId@@@@SA_NAEBUVertexId@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"?matches@?$Funcs@UVertexId@@@@SA_NAEBUVertexId@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Id@@QEBA_NAEBU0@@Z" = comdat any

