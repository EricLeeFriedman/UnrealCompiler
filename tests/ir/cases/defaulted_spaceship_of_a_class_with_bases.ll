target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v48 = alloca [12 x i8], align 4
  %v49 = alloca [12 x i8], align 4
  %v50 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 1, ptr %v48, align 4
  %t0 = getelementptr inbounds i8, ptr %v48, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 2, i1 false)
  store i8 97, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  store i8 98, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v48, i64 8
  store i32 2, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 1, ptr %v49, align 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 2, i1 false)
  store i8 97, ptr %t3, align 1
  %t4 = getelementptr inbounds i8, ptr %t3, i64 1
  store i8 99, ptr %t4, align 1
  %t5 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 0, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 0, ptr %v50, align 4
  %t6 = getelementptr inbounds i8, ptr %v50, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 2, i1 false)
  store i8 122, ptr %t6, align 1
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store i8 122, ptr %t7, align 1
  %t8 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 9, ptr %t8, align 4
  call void @"??__MD@@QEBA@AEBU0@@Z"(ptr %v48, ptr sret([1 x i8]) align 1 %m0, ptr %v49)
  %t10 = load i8, ptr %m0, align 1
  %t9 = icmp eq i8 %t10, -1
  %t11 = zext i1 %t9 to i32
  %t12 = mul nsw i32 %t11, 1000
  call void @"??__MD@@QEBA@AEBU0@@Z"(ptr %v48, ptr sret([1 x i8]) align 1 %m1, ptr %v50)
  %t14 = load i8, ptr %m1, align 1
  %t13 = icmp eq i8 %t14, 1
  %t15 = zext i1 %t13 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t12, %t16
  call void @"??__MD@@QEBA@AEBU0@@Z"(ptr %v48, ptr sret([1 x i8]) align 1 %m2, ptr %v48)
  %t18 = load i8, ptr %m2, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = add nsw i32 %t19, 1
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t17, %t21
  call void @"??__MD@@QEBA@AEBU0@@Z"(ptr %v49, ptr sret([1 x i8]) align 1 %m3, ptr %v48)
  %t24 = load i8, ptr %m3, align 1
  %t23 = icmp eq i8 %t24, 1
  %t25 = zext i1 %t23 to i32
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local void @"??__MD@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MB@@QEBA@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??__MC@@QEBA@AEBU0@@Z"(ptr %t4, ptr sret([1 x i8]) align 1 %m2, ptr %t5)
  %t6 = load i8, ptr %m2, align 1
  %t7 = icmp ne i8 %t6, 0
  store i8 %t6, ptr %m1, align 1
  br i1 %t7, label %L4, label %L6
L6:
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load i32, ptr %t8, align 4
  %t11 = load i32, ptr %t9, align 4
  %t12 = icmp slt i32 %t10, %t11
  br i1 %t12, label %L1, label %L7
L7:
  %t13 = icmp sgt i32 %t10, %t11
  br i1 %t13, label %L2, label %L8
L8:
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
L4:
  %t14 = load i8, ptr %m1, align 1
  store i8 %t14, ptr %ret, align 1
  ret void
}

$"??__MD@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MB@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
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

$"??__MB@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MC@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load i8, ptr %t0, align 1
  %t4 = icmp slt i8 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i8 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 1
  %t7 = getelementptr inbounds i8, ptr %t0, i64 1
  %t8 = load i8, ptr %t6, align 1
  %t9 = load i8, ptr %t7, align 1
  %t10 = icmp slt i8 %t8, %t9
  br i1 %t10, label %L1, label %L6
L6:
  %t11 = icmp sgt i8 %t8, %t9
  br i1 %t11, label %L2, label %L7
L7:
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

$"??__MC@@QEBA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

