target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?trace@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?one@@YAHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) {
L0:
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v59 = alloca [16 x i8], align 4
  %v60 = alloca [16 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  store i32 %a3, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v54, align 4
  store i32 %t0, ptr %v59, align 4
  %t1 = getelementptr inbounds i8, ptr %v59, i64 4
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v59, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load i32, ptr %v57, align 4
  store i32 %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  %t7 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v60, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 4, i1 false)
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 4, ptr %t9, align 4
  call void @"??__MC4@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v59, ptr sret([1 x i8]) align 1 %v61, ptr %v60)
  %t10 = load i8, ptr %v61, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp slt i32 %t11, 0
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  %t13 = load i8, ptr %v61, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = icmp sgt i32 %t14, 0
  br i1 %t15, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ 2, %L4 ], [ 3, %L5 ]
  br label %L3
L3:
  %t17 = phi i32 [ 1, %L1 ], [ %t16, %L6 ]
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  %t0 = call i32 @"?one@@YAHHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?one@@YAHHHHH@Z"(i32 0, i32 2, i32 3, i32 4)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?one@@YAHHHHH@Z"(i32 1, i32 3, i32 3, i32 4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?one@@YAHHHHH@Z"(i32 1, i32 2, i32 4, i32 4)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?one@@YAHHHHH@Z"(i32 1, i32 2, i32 3, i32 5)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v63, align 4
  %t13 = load i32, ptr %v63, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = load i32, ptr @"?trace@@3HA", align 4
  %t16 = srem i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local void @"??__MC4@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8C0@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L6, label %L5
L6:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L7, label %L5
L7:
  br label %L4
L5:
  %t8 = call zeroext i1 @"??MC0@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t8, label %L1, label %L8
L8:
  br label %L2
L4:
  %t9 = getelementptr inbounds i8, ptr %t1, i64 8
  %t10 = getelementptr inbounds i8, ptr %t0, i64 8
  %t11 = call zeroext i1 @"??8C0@@QEBA_NAEBU0@@Z"(ptr %t9, ptr %t10)
  br i1 %t11, label %L11, label %L10
L11:
  %t12 = getelementptr inbounds i8, ptr %t9, i64 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 4
  %t14 = load i32, ptr %t12, align 4
  %t15 = load i32, ptr %t13, align 4
  %t16 = icmp eq i32 %t14, %t15
  br i1 %t16, label %L12, label %L10
L12:
  br label %L9
L10:
  %t17 = call zeroext i1 @"??MC0@@QEBA_NAEBU0@@Z"(ptr %t9, ptr %t10)
  br i1 %t17, label %L1, label %L13
L13:
  br label %L2
L9:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MC4@@QEBA?AUstrong_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8C0@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load i32, ptr @"?trace@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?trace@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v38, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t6, %t8
  ret i1 %t9
}

$"??8C0@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MC0@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??MC0@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

