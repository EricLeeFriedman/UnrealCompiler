target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f1@@YA?AUFName@@PEBUProp@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v56, align 8
  call void @"?GetFName@Prop@@QEBA?AUFName@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %ret)
  br label %L3
L2:
  %t3 = call ptr @"??0FName@@QEAA@W4EName@@@Z"(ptr %ret, i32 0)
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?f2@@YAHPEBUProp@@@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v58, align 8
  call void @"?GetName@Prop@@QEBA?AUStr@@XZ"(ptr %t2, ptr sret([16 x i8]) align 8 %v60)
  br label %L3
L2:
  %t3 = call ptr @"??0Str@@QEAA@PEB_W@Z"(ptr %v60, ptr @.str.0)
  br label %L3
L3:
  %t4 = load ptr, ptr %v60, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = getelementptr inbounds i8, ptr %v60, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = zext i16 %t8 to i32
  %t12 = add nsw i32 %t11, %t10
  call void @"??1Str@@QEAA@XZ"(ptr %v60)
  ret i32 %t12
}

define dso_local i32 @"?f3@@YAHPEBUProp@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v64 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v61, align 8
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0Str@@QEAA@PEB_W@Z"(ptr %v64, ptr @.str.1)
  br label %L3
L2:
  %t3 = load ptr, ptr %v61, align 8
  call void @"?GetName@Prop@@QEBA?AUStr@@XZ"(ptr %t3, ptr sret([16 x i8]) align 8 %v64)
  br label %L3
L3:
  %t4 = load ptr, ptr %v64, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = getelementptr inbounds i8, ptr %v64, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = zext i16 %t8 to i32
  %t12 = add nsw i32 %t11, %t10
  call void @"??1Str@@QEAA@XZ"(ptr %v64)
  ret i32 %t12
}

define dso_local void @"?f4@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v65, align 8
  call void @"?AsShared@Prop@@QEAA?AU?$Ref@H@@XZ"(ptr %t2, ptr sret([8 x i8]) align 8 %m0)
  %t3 = call ptr @"??0?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %ret, ptr %m0)
  br label %L3
L2:
  %t4 = call ptr @"??0?$Ptr@H@@QEAA@XZ"(ptr %ret)
  br label %L3
L3:
  ret void
}

define dso_local void @"?f5@@YA?AU?$Ptr@H@@PEAUProp@@_N@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i1 zeroext %a1) {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca i8, align 1
  %v70 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v68, align 1
  %t1 = load i8, ptr %v68, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0?$Ptr@H@@QEAA@$$T@Z"(ptr %v70, ptr null)
  br label %L3
L2:
  %t4 = load ptr, ptr %v67, align 8
  call void @"?Pin@Prop@@QEAA?AU?$Ptr@H@@XZ"(ptr %t4, ptr sret([8 x i8]) align 8 %v70)
  br label %L3
L3:
  %t5 = call ptr @"??0?$Ptr@H@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v70)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %v70)
  ret void
}

define dso_local void @"?f6@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  %v73 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v71, align 8
  call void @"?Pin@Prop@@QEAA?AU?$Ptr@H@@XZ"(ptr %t2, ptr sret([8 x i8]) align 8 %v73)
  br label %L3
L2:
  %t3 = call ptr @"??0?$Ptr@H@@QEAA@$$T@Z"(ptr %v73, ptr null)
  br label %L3
L3:
  %t4 = call ptr @"??0?$Ptr@H@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v73)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %v73)
  ret void
}

define dso_local i32 @"?f7@@YAHPEBUProp@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v76 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v74, align 8
  call void @"?GetFName@Prop@@QEBA?AUFName@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %v76)
  br label %L3
L2:
  %t3 = call ptr @"??0FName@@QEAA@W4EName@@@Z"(ptr %v76, i32 1)
  br label %L3
L3:
  %t4 = load i32, ptr %v76, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0FName@@QEAA@HH@Z"(ptr %v78, i32 3, i32 4)
  call void @"?f1@@YA?AUFName@@PEBUProp@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v78)
  %t1 = load i32, ptr %m0, align 4
  call void @"?f1@@YA?AUFName@@PEBUProp@@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr null)
  %t2 = load i32, ptr %m1, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f2@@YAHPEBUProp@@@Z"(ptr %v78)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f2@@YAHPEBUProp@@@Z"(ptr null)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?f3@@YAHPEBUProp@@H@Z"(ptr %v78, i32 1)
  %t10 = add nsw i32 %t8, %t9
  %t11 = sub nsw i32 0, 1
  %t12 = call i32 @"?f3@@YAHPEBUProp@@H@Z"(ptr %v78, i32 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?f7@@YAHPEBUProp@@@Z"(ptr %v78)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?f7@@YAHPEBUProp@@@Z"(ptr null)
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v79, align 4
  call void @"?f4@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %m2, ptr %v78)
  %t18 = load ptr, ptr %m2, align 8
  %t19 = load i32, ptr %t18, align 4
  call void @"?f4@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %m3, ptr null)
  %t20 = load ptr, ptr %m3, align 8
  %t21 = icmp eq ptr %t20, null
  br i1 %t21, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t22 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t23 = add nsw i32 %t19, %t22
  call void @"?f5@@YA?AU?$Ptr@H@@PEAUProp@@_N@Z"(ptr sret([8 x i8]) align 8 %m4, ptr %v78, i1 zeroext true)
  %t24 = load ptr, ptr %m4, align 8
  %t25 = icmp eq ptr %t24, null
  br i1 %t25, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t26 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t27 = add nsw i32 %t23, %t26
  call void @"?f5@@YA?AU?$Ptr@H@@PEAUProp@@_N@Z"(ptr sret([8 x i8]) align 8 %m5, ptr %v78, i1 zeroext false)
  %t28 = load ptr, ptr %m5, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  call void @"?f6@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %m6, ptr %v78)
  %t31 = load ptr, ptr %m6, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  call void @"?f6@@YA?AU?$Ptr@H@@PEAUProp@@@Z"(ptr sret([8 x i8]) align 8 %m7, ptr null)
  %t34 = load ptr, ptr %m7, align 8
  %t35 = icmp eq ptr %t34, null
  br i1 %t35, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t36 = phi i32 [ 10000, %L7 ], [ 0, %L8 ]
  %t37 = add nsw i32 %t33, %t36
  %t38 = load i32, ptr %v79, align 4
  %t39 = add nsw i32 %t38, %t37
  store i32 %t39, ptr %v79, align 4
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m7)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m6)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m5)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m4)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m3)
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m2)
  %t40 = load i32, ptr %v79, align 4
  ret i32 %t40
}

define linkonce_odr dso_local void @"?GetFName@Prop@@QEBA?AUFName@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?GetFName@Prop@@QEBA?AUFName@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FName@@QEAA@W4EName@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t2, 40
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FName@@QEAA@W4EName@@@Z" = comdat any

define linkonce_odr dso_local void @"?GetName@Prop@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Str@@QEAA@PEB_W@Z"(ptr %ret, ptr @.str.2)
  ret void
}

$"?GetName@Prop@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?AsShared@Prop@@QEAA?AU?$Ref@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?AsShared@Prop@@QEAA?AU?$Ref@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@H@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@H@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local void @"?Pin@Prop@@QEAA?AU?$Ptr@H@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call ptr @"??0?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?Pin@Prop@@QEAA?AU?$Ptr@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Ptr@H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Ptr@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Ptr@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FName@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0FName@@QEAA@HH@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i16] [i16 78, i16 85, i16 76, i16 76, i16 0], align 2

@.str.1 = private unnamed_addr constant [1 x i16] [i16 0], align 2

@.str.2 = private unnamed_addr constant [5 x i16] [i16 112, i16 114, i16 111, i16 112, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

