target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0VertexId@@QEAA@H@Z"(ptr %v35, i32 3)
  %t1 = call ptr @"??0VertexId@@QEAA@H@Z"(ptr %v36, i32 3)
  %t2 = call ptr @"??0VertexId@@QEAA@H@Z"(ptr %v37, i32 6)
  %t3 = call zeroext i1 @"??$matches@UVertexId@@@@YA_NAEBUVertexId@@0@Z"(ptr %v35, ptr %v36)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = call zeroext i1 @"??$matches@UVertexId@@@@YA_NAEBUVertexId@@0@Z"(ptr %v35, ptr %v37)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t4, %t6
  %t8 = call zeroext i1 @"??9Id@@QEBA_NAEBU0@@Z"(ptr %v35, ptr %v37)
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t7, %t9
  %t11 = call zeroext i1 @"??8Id@@QEBA_NH@Z"(ptr %v37, i32 3)
  br i1 %t11, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t12 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0VertexId@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call ptr @"??0Id@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0VertexId@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$matches@UVertexId@@@@YA_NAEBUVertexId@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = call zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"??$matches@UVertexId@@@@YA_NAEBUVertexId@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Id@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

$"??9Id@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Id@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Id@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Id@@QEBA_NAEBU0@@Z" = comdat any

