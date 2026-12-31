target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@__1@std@@2U123@B" = comdat any

@"?less@strong_ordering@__1@std@@2U123@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@__1@std@@2U123@B" = comdat any

@"?equal@strong_ordering@__1@std@@2U123@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@__1@std@@2U123@B" = comdat any

@"?greater@strong_ordering@__1@std@@2U123@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 1, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 2, ptr %v41, align 4
  call void @"??__MS@@QEBA?AUstrong_ordering@__1@std@@AEBU0@@Z"(ptr %v40, ptr sret([1 x i8]) align 1 %m0, ptr %v41)
  %t1 = load i8, ptr %m0, align 1
  %t0 = icmp eq i8 %t1, -1
  call void @"??__MS@@QEBA?AUstrong_ordering@__1@std@@AEBU0@@Z"(ptr %v40, ptr sret([1 x i8]) align 1 %m1, ptr %v41)
  %t3 = load i8, ptr %m1, align 1
  %t2 = icmp eq i8 %t3, 1
  %t4 = zext i1 %t2 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = zext i1 %t0 to i32
  %t7 = add nsw i32 %t6, %t5
  call void @"??__MS@@QEBA?AUstrong_ordering@__1@std@@AEBU0@@Z"(ptr %v41, ptr sret([1 x i8]) align 1 %m2, ptr %v40)
  %t9 = load i8, ptr %m2, align 1
  %t8 = icmp eq i8 %t9, 1
  %t10 = zext i1 %t8 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"??__MS@@QEBA?AUstrong_ordering@__1@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v37, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t10 = phi ptr [ @"?greater@strong_ordering@__1@std@@2U123@B", %L4 ], [ @"?equal@strong_ordering@__1@std@@2U123@B", %L5 ]
  br label %L3
L3:
  %t11 = phi ptr [ @"?less@strong_ordering@__1@std@@2U123@B", %L1 ], [ %t10, %L6 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t11, i64 1, i1 false)
  ret void
}

$"??__MS@@QEBA?AUstrong_ordering@__1@std@@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

