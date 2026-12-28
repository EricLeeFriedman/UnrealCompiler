target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call zeroext i1 @"??$Has@UA@@@P@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L2:
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call zeroext i1 @"??$Has@UB@@@P@@QEBA_NXZ"(ptr %t2)
  br i1 %t3, label %L1, label %L3
L3:
  %t4 = load ptr, ptr %v30, align 8
  %t5 = call zeroext i1 @"??$Has@UC@@@P@@QEBA_NXZ"(ptr %t4)
  br label %L1
L1:
  %t6 = phi i1 [ true, %L0 ], [ true, %L2 ], [ %t5, %L3 ]
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load ptr, ptr %v27, align 8
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  ret i1 true
L5:
  ret i1 false
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca i8, align 1
  %v28 = alloca [8 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v27, align 1
  store ptr %v27, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 8, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 2, ptr %v32, align 4
  store i32 0, ptr %v33, align 4
  %t1 = call zeroext i1 @"lambda.1"(ptr %v28, ptr %v31)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v33, align 4
  br label %L2
L2:
  %t4 = call zeroext i1 @"lambda.1"(ptr %v28, ptr %v32)
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t5, 10
  store i32 %t6, ptr %v33, align 4
  br label %L4
L4:
  %t7 = load i32, ptr %v33, align 4
  %t8 = load i8, ptr %v27, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t10 = phi i32 [ 100, %L5 ], [ 0, %L6 ]
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local zeroext i1 @"??$Has@UA@@@P@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?id@A@@SAHXZ"()
  %t3 = and i32 %t1, %t2
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"??$Has@UA@@@P@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Has@UB@@@P@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?id@B@@SAHXZ"()
  %t3 = and i32 %t1, %t2
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"??$Has@UB@@@P@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Has@UC@@@P@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?id@C@@SAHXZ"()
  %t3 = and i32 %t1, %t2
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"??$Has@UC@@@P@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@A@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?id@A@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@B@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?id@B@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@C@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?id@C@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

