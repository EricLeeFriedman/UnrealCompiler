target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?held@@3_JA" = dso_local global i64 5, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca [12 x i8], align 4
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Mixin@UIterator@@UAny@@@@QEAA@PEAUAny@@@Z"(ptr %v61, ptr null)
  %t1 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v61, i64 8
  %t3 = call ptr @"??0?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEAA@PEAU?$Ptr@J@@@Z"(ptr %t2, ptr null)
  %t4 = getelementptr inbounds i8, ptr %v61, i64 8
  call void @"?find@?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEBA?AU?$Ptr@J@@XZ"(ptr %t4, ptr sret([8 x i8]) align 8 %v62)
  call void @"?again@?$Typed@JUBase@@@@QEBA?AU?$Ptr@J@@XZ"(ptr %v61, ptr sret([8 x i8]) align 8 %v63)
  %t5 = call i32 @"??$in_template@H@@YAHXZ"()
  %t6 = load ptr, ptr %v62, align 8
  %t7 = icmp eq ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v63, align 8
  %t11 = icmp eq ptr %t10, null
  br i1 %t11, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t12 = phi i32 [ 4, %L4 ], [ 0, %L5 ]
  %t13 = add nsw i32 %t9, %t12
  %t14 = icmp eq i32 8, 8
  br i1 %t14, label %L7, label %L8
L7:
  %t15 = getelementptr inbounds i8, ptr %v61, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 8
  br label %L8
L8:
  %t18 = phi i1 [ false, %L6 ], [ %t17, %L7 ]
  br i1 %t18, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t19 = phi i32 [ 8, %L9 ], [ 0, %L10 ]
  %t20 = add nsw i32 %t13, %t19
  %t21 = load i64, ptr @"?held@@3_JA", align 8
  %t22 = sext i32 5 to i64
  %t23 = icmp eq i64 %t21, %t22
  br i1 %t23, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t24 = phi i32 [ 16, %L12 ], [ 0, %L13 ]
  %t25 = add nsw i32 %t20, %t24
  %t26 = call i32 @"??$constrained@N@@YAHN@Z"(double 0x3FF8000000000000)
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0?$Mixin@UIterator@@UAny@@@@QEAA@PEAUAny@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Mixin@UIterator@@UAny@@@@QEAA@PEAUAny@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEAA@PEAU?$Ptr@J@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEAA@PEAU?$Ptr@J@@@Z" = comdat any

define linkonce_odr dso_local void @"?find@?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEBA?AU?$Ptr@J@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  ret void
}

$"?find@?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEBA?AU?$Ptr@J@@XZ" = comdat any

define linkonce_odr dso_local void @"?again@?$Typed@JUBase@@@@QEBA?AU?$Ptr@J@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"?find@?$Mixin@U?$Typed@JUBase@@@@U?$Ptr@J@@@@QEBA?AU?$Ptr@J@@XZ"(ptr %t1, ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"?again@?$Typed@JUBase@@@@QEBA?AU?$Ptr@J@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHXZ"() comdat {
L0:
  %v58 = alloca [12 x i8], align 4
  %v59 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Mixin@UIterator@@UAny@@@@QEAA@PEAUAny@@@Z"(ptr %v58, ptr null)
  %t1 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v58, i64 8
  %t3 = call ptr @"??0?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEAA@PEAU?$Ptr@H@@@Z"(ptr %t2, ptr null)
  %t4 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"?find@?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEBA?AU?$Ptr@H@@XZ"(ptr %t4, ptr sret([8 x i8]) align 8 %v59)
  %t5 = load ptr, ptr %v59, align 8
  %t6 = icmp eq ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = icmp eq i32 8, 8
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = getelementptr inbounds i8, ptr %v58, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 8
  br label %L4
L4:
  %t12 = phi i1 [ false, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t13 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  ret i32 %t13
}

$"??$in_template@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$constrained@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v51 = alloca double, align 8
  store double %a0, ptr %v51, align 8
  ret i32 32
}

$"??$constrained@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEAA@PEAU?$Ptr@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEAA@PEAU?$Ptr@H@@@Z" = comdat any

define linkonce_odr dso_local void @"?find@?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEBA?AU?$Ptr@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  ret void
}

$"?find@?$Mixin@U?$Typed@HUBase@@@@U?$Ptr@H@@@@QEBA?AU?$Ptr@H@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

