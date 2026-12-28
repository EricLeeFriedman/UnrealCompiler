target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$A@PEAH@@QEAAHXZ"(ptr %m0)
  %t1 = icmp ne i32 %t0, 3
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?f@N@?$A@PEAD@@QEAAHXZ"(ptr %m1)
  %t3 = icmp ne i32 %t2, 9
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = sub nsw i32 0, 1
  ret i32 %t5
L4:
  %t6 = call i32 @"??$wide@H@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 163
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"??$wide@D@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 325
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = call i32 @"??$wide@J@@YAHXZ"()
  %t12 = icmp ne i32 %t11, 41
  br label %L8
L8:
  %t13 = phi i1 [ true, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L9, label %L10
L9:
  %t14 = sub nsw i32 0, 2
  ret i32 %t14
L10:
  %t15 = call i32 @"??$all@H@@YAHXZ"()
  %t16 = call i32 @"??$all@D@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$all@F@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$all@J@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 11
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"?f@N@?$A@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@N@?$A@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$A@PEAD@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?f@N@?$A@PEAD@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$wide@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  call void @llvm.memset.p0.i64(ptr align 16 %m0, i8 0, i64 16, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = trunc i64 16 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$wide@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$wide@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [32 x i8], align 32
  call void @llvm.memset.p0.i64(ptr align 32 %m0, i8 0, i64 32, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = trunc i64 32 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$wide@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$wide@J@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = trunc i64 4 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$wide@J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$A@H@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?f@N@C@?$A@H@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 4, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 3
  ret i32 %t7
}

$"??$all@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$A@D@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?f@N@C@?$A@D@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 4, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 3
  ret i32 %t7
}

$"??$all@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@F@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$A@F@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?f@N@C@?$A@F@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 7, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 3
  ret i32 %t7
}

$"??$all@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@J@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$A@J@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?f@N@C@?$A@J@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 4, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 8
  ret i32 %t7
}

$"??$all@J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@N@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@C@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@C@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$A@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$A@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@C@?$A@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?f@N@C@?$A@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$A@F@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$A@F@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@C@?$A@F@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@C@?$A@F@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$A@J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$A@J@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@C@?$A@J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@C@?$A@J@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

