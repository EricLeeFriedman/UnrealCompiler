target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [32 x i8], align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca [24 x i8], align 8
  store ptr @"??_7Left@@6B@", ptr %v33, align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 8
  %t1 = sext i32 5 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %v33, i64 16
  store ptr @"??_7Right@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = sext i32 7 to i64
  store i64 %t4, ptr %t3, align 8
  store ptr @"??_7Both@@6BLeft@@@", ptr %v33, align 8
  %t5 = getelementptr inbounds i8, ptr %v33, i64 16
  store ptr @"??_7Both@@6BRight@@@", ptr %t5, align 8
  %t6 = icmp eq ptr %v33, null
  %t7 = getelementptr inbounds i8, ptr %v33, i64 16
  %t8 = select i1 %t6, ptr null, ptr %t7
  store ptr %t8, ptr %v34, align 8
  store ptr %v33, ptr %v35, align 8
  %t9 = load ptr, ptr %v34, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 1
  %t12 = load ptr, ptr %t11, align 8
  call void %t12(ptr %t9, ptr sret([24 x i8]) align 8 %v36, i32 3)
  %t13 = load ptr, ptr %v35, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 1
  %t16 = load ptr, ptr %t15, align 8
  call void %t16(ptr %t13, ptr sret([24 x i8]) align 8 %v37, i32 4)
  %t17 = load i64, ptr %v36, align 8
  %t18 = sext i32 3 to i64
  %t19 = icmp eq i64 %t17, %t18
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = getelementptr inbounds i8, ptr %v36, i64 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = sext i32 6 to i64
  %t23 = icmp eq i64 %t21, %t22
  br label %L2
L2:
  %t24 = phi i1 [ false, %L0 ], [ %t23, %L1 ]
  br i1 %t24, label %L3, label %L4
L3:
  %t25 = getelementptr inbounds i8, ptr %v36, i64 16
  %t26 = load i64, ptr %t25, align 8
  %t27 = sext i32 12 to i64
  %t28 = icmp eq i64 %t26, %t27
  br label %L4
L4:
  %t29 = phi i1 [ false, %L2 ], [ %t28, %L3 ]
  br i1 %t29, label %L5, label %L6
L5:
  %t30 = getelementptr inbounds i8, ptr %v37, i64 8
  %t31 = load i64, ptr %t30, align 8
  %t32 = sext i32 8 to i64
  %t33 = icmp eq i64 %t31, %t32
  br label %L6
L6:
  %t34 = phi i1 [ false, %L4 ], [ %t33, %L5 ]
  br i1 %t34, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t35 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  %t36 = getelementptr inbounds i8, ptr %v33, i64 16
  call void @"??1Right@@UEAA@XZ"(ptr %t36)
  call void @"??1Left@@UEAA@XZ"(ptr %v33)
  ret i32 %t35
}

define linkonce_odr dso_local void @"??1Right@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Right@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Right@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Left@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Left@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Left@@UEAA@XZ" = comdat any

@"??_7Left@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GLeft@@UEAAPEAXI@Z", ptr @"?make@Left@@UEAA?AUBig@@H@Z"], comdat, align 8

$"??_7Left@@6B@" = comdat any

@"??_7Right@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GRight@@UEAAPEAXI@Z", ptr @"?make@Right@@UEAA?AUBig@@H@Z"], comdat, align 8

$"??_7Right@@6B@" = comdat any

@"??_7Both@@6BLeft@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBoth@@UEAAPEAXI@Z", ptr @"?make@Both@@UEAA?AUBig@@H@Z"], comdat, align 8

$"??_7Both@@6BLeft@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EBoth@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EBoth@@WBA@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?make@Both@@WBA@EAA?AUBig@@H@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  tail call void @"?make@Both@@UEAA?AUBig@@H@Z"(ptr %t0, ptr sret([24 x i8]) align 8 %ret, i32 %a0)
  ret void
}

$"?make@Both@@WBA@EAA?AUBig@@H@Z" = comdat any

@"??_7Both@@6BRight@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_EBoth@@WBA@EAAPEAXI@Z", ptr @"?make@Both@@WBA@EAA?AUBig@@H@Z"], comdat, align 8

$"??_7Both@@6BRight@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GLeft@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Left@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GLeft@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GRight@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Right@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GRight@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Right@@UEAA@XZ"(ptr %t0)
  call void @"??1Left@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBoth@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?make@Left@@UEAA?AUBig@@H@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v19, align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = sext i32 1 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 16
  %t5 = sext i32 1 to i64
  store i64 %t5, ptr %t4, align 8
  ret void
}

$"?make@Left@@UEAA?AUBig@@H@Z" = comdat any

define linkonce_odr dso_local void @"?make@Right@@UEAA?AUBig@@H@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v25, align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 16
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr %t4, align 8
  ret void
}

$"?make@Right@@UEAA?AUBig@@H@Z" = comdat any

define linkonce_odr dso_local void @"?make@Both@@UEAA?AUBig@@H@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v30, align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load i32, ptr %v30, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %t2, align 8
  %t6 = getelementptr inbounds i8, ptr %ret, i64 16
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  %t9 = load i64, ptr %t8, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i64, ptr %t11, align 8
  %t13 = add nsw i64 %t9, %t12
  store i64 %t13, ptr %t6, align 8
  ret void
}

$"?make@Both@@UEAA?AUBig@@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

