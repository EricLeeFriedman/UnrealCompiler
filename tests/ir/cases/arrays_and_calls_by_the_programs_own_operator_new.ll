target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lg@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?lg@@3HA", align 4
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v17 = alloca i64, align 8
  %v18 = alloca ptr, align 8
  store i64 %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  invoke void @"?add@@YAXH@Z"(i32 1)
          to label %L5 unwind label %L1
L5:
  %t0 = load i64, ptr %v17, align 8
  %t1 = sext i32 200 to i64
  %t2 = icmp ugt i64 %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  br label %L4
L3:
  %t3 = load i64, ptr %v17, align 8
  %t4 = invoke noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
          to label %L6 unwind label %L1
L6:
  br label %L4
L4:
  %t5 = phi ptr [ null, %L2 ], [ %t4, %L6 ]
  ret ptr %t5
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

define dso_local void @"??_V@YAXPEAXAEBUnt@@@Z"(ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  invoke void @"?add@@YAXH@Z"(i32 2)
          to label %L2 unwind label %L1
L2:
  %t0 = load ptr, ptr %v20, align 8
  invoke void @"??_V@YAXPEAX@Z"(ptr %t0)
          to label %L3 unwind label %L1
L3:
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

define dso_local ptr @"??_U@YAPEAX_KHD@Z"(i64 %a0, i32 %a1, i8 %a2) {
L0:
  %v23 = alloca i64, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i8, align 1
  store i64 %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  store i8 %a2, ptr %v25, align 1
  %t0 = load i32, ptr %v24, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i64, ptr %v23, align 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  ret ptr %t2
}

define dso_local void @"??_V@YAXPEAXHD@Z"(ptr %a0, i32 %a1, i8 %a2) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i8, align 1
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  store i8 %a2, ptr %v29, align 1
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v27, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t2)
  ret void
}

define dso_local i32 @"?t1@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 12, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 1, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t3, align 4
  br label %L2
L2:
  store ptr %t1, ptr %v42, align 8
  %t4 = load ptr, ptr %v42, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = load ptr, ptr %v42, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t9, %t15
  %t17 = load ptr, ptr %v42, align 8
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t16, %t21
  store i32 %t22, ptr %v43, align 4
  %t23 = load ptr, ptr %v42, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t23)
  br label %L5
L5:
  %t25 = load i32, ptr %v43, align 4
  ret i32 %t25
}

define dso_local i32 @"?t2@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v45 = alloca ptr, align 8
  store i32 0, ptr @"?lg@@3HA", align 4
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 16, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 2, ptr %t1, align 8
  store i64 0, ptr %m1, align 8
  br label %L5
L5:
  %t4 = load i64, ptr %m1, align 8
  %t5 = icmp ult i64 %t4, 2
  br i1 %t5, label %L6, label %L7
L6:
  %t6 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t4
  %t7 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t6, i32 0)
          to label %L13 unwind label %L4
L13:
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m1, align 8
  br label %L5
L7:
  br label %L2
L2:
  %t9 = phi ptr [ %t3, %L7 ], [ null, %L0 ]
  store ptr %t9, ptr %v45, align 8
  %t10 = load ptr, ptr %v45, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L8, label %L9
L8:
  %t12 = getelementptr inbounds i8, ptr %t10, i64 -8
  %t13 = load i64, ptr %t12, align 8
  store i64 %t13, ptr %m2, align 8
  br label %L10
L10:
  %t14 = load i64, ptr %m2, align 8
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %L11, label %L12
L11:
  %t16 = sub i64 %t14, 1
  store i64 %t16, ptr %m2, align 8
  %t17 = getelementptr inbounds [4 x i8], ptr %t10, i64 %t16
  call void @"??1P@@QEAA@XZ"(ptr %t17)
  br label %L10
L12:
  %t18 = mul i64 %t13, 4
  %t19 = add i64 %t18, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t12, i64 %t19)
  br label %L9
L9:
  %t20 = load i32, ptr @"?lg@@3HA", align 4
  ret i32 %t20
L3:
  %cl3 = cleanuppad within none []
  call void @"??_V@YAXPEAXAEBUnt@@@Z"(ptr %t1, ptr %m0) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  br label %L14
L14:
  %t21 = load i64, ptr %m1, align 8
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %L15, label %L16
L15:
  %t23 = sub i64 %t21, 1
  store i64 %t23, ptr %m1, align 8
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t3, i64 %t24
  call void @"??1P@@QEAA@XZ"(ptr %t25) [ "funclet"(token %cl4) ]
  br label %L14
L16:
  cleanupret from %cl4 unwind label %L3
}

define dso_local i32 @"?t3@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v47 = alloca ptr, align 8
  store i32 0, ptr @"?lg@@3HA", align 4
  %t0 = sext i32 80 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 328, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 80, ptr %t1, align 8
  store i64 0, ptr %m1, align 8
  br label %L5
L5:
  %t4 = load i64, ptr %m1, align 8
  %t5 = icmp ult i64 %t4, 80
  br i1 %t5, label %L6, label %L7
L6:
  %t6 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t4
  %t7 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t6, i32 0)
          to label %L8 unwind label %L4
L8:
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m1, align 8
  br label %L5
L7:
  br label %L2
L2:
  %t9 = phi ptr [ %t3, %L7 ], [ null, %L0 ]
  store ptr %t9, ptr %v47, align 8
  %t10 = load i32, ptr @"?lg@@3HA", align 4
  %t11 = mul nsw i32 %t10, 2
  %t12 = load ptr, ptr %v47, align 8
  %t13 = icmp eq ptr %t12, null
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
L3:
  %cl3 = cleanuppad within none []
  call void @"??_V@YAXPEAXAEBUnt@@@Z"(ptr %t1, ptr %m0) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  br label %L9
L9:
  %t16 = load i64, ptr %m1, align 8
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %L10, label %L11
L10:
  %t18 = sub i64 %t16, 1
  store i64 %t18, ptr %m1, align 8
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t3, i64 %t19
  call void @"??1P@@QEAA@XZ"(ptr %t20) [ "funclet"(token %cl4) ]
  br label %L9
L11:
  cleanupret from %cl4 unwind label %L3
}

define dso_local i32 @"?t4@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 20, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 3, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 12, i1 false)
  store i64 0, ptr %m1, align 8
  %t4 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t3, i32 1)
          to label %L13 unwind label %L6
L13:
  store i64 1, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t5, i32 9)
          to label %L14 unwind label %L6
L14:
  store i64 2, ptr %m1, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t7, i32 0)
          to label %L15 unwind label %L6
L15:
  br label %L4
L4:
  %t9 = phi ptr [ %t3, %L15 ], [ null, %L0 ]
  store ptr %t9, ptr %v49, align 8
  %t10 = load ptr, ptr %v49, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L7, label %L8
L7:
  %t12 = getelementptr inbounds i8, ptr %t10, i64 -8
  %t13 = load i64, ptr %t12, align 8
  store i64 %t13, ptr %m2, align 8
  br label %L9
L9:
  %t14 = load i64, ptr %m2, align 8
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %L10, label %L11
L10:
  %t16 = sub i64 %t14, 1
  store i64 %t16, ptr %m2, align 8
  %t17 = getelementptr inbounds [4 x i8], ptr %t10, i64 %t16
  call void @"??1P@@QEAA@XZ"(ptr %t17)
  br label %L9
L11:
  %t18 = mul i64 %t13, 4
  %t19 = add i64 %t18, 8
  invoke void @"??_V@YAXPEAX_K@Z"(ptr %t12, i64 %t19)
          to label %L16 unwind label %L1
L16:
  br label %L8
L8:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L12] unwind to caller
L12:
  %cp12 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?add@@YAXH@Z"(i32 0) [ "funclet"(token %cp12) ]
  catchret from %cp12 to label %L2
L2:
  %t20 = load i32, ptr @"?lg@@3HA", align 4
  ret i32 %t20
L5:
  %cl5 = cleanuppad within none []
  call void @"??_V@YAXPEAXAEBUnt@@@Z"(ptr %t1, ptr %m0) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L1
L6:
  %cl6 = cleanuppad within none []
  br label %L17
L17:
  %t21 = load i64, ptr %m1, align 8
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %L18, label %L19
L18:
  %t23 = sub i64 %t21, 1
  store i64 %t23, ptr %m1, align 8
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t3, i64 %t24
  call void @"??1P@@QEAA@XZ"(ptr %t25) [ "funclet"(token %cl6) ]
  br label %L17
L19:
  cleanupret from %cl6 unwind label %L5
}

define dso_local i32 @"?t5@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t0 = sext i32 3 to i64
  %t1 = invoke ptr @"??_U@YAPEAX_KHD@Z"(i64 20, i32 5, i8 97)
          to label %L11 unwind label %L1
L11:
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 3, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i64 0, ptr %m0, align 8
  %t3 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t2, i32 1)
          to label %L12 unwind label %L4
L12:
  store i64 1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t4, i32 9)
          to label %L13 unwind label %L4
L13:
  store i64 2, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 8
  %t7 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t6, i32 0)
          to label %L14 unwind label %L4
L14:
  store ptr %t2, ptr %v52, align 8
  %t8 = load ptr, ptr %v52, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = getelementptr inbounds i8, ptr %t8, i64 -8
  %t11 = load i64, ptr %t10, align 8
  store i64 %t11, ptr %m1, align 8
  br label %L7
L7:
  %t12 = load i64, ptr %m1, align 8
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %L8, label %L9
L8:
  %t14 = sub i64 %t12, 1
  store i64 %t14, ptr %m1, align 8
  %t15 = getelementptr inbounds [4 x i8], ptr %t8, i64 %t14
  call void @"??1P@@QEAA@XZ"(ptr %t15)
  br label %L7
L9:
  %t16 = mul i64 %t11, 4
  %t17 = add i64 %t16, 8
  invoke void @"??_V@YAXPEAX_K@Z"(ptr %t10, i64 %t17)
          to label %L15 unwind label %L1
L15:
  br label %L6
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?add@@YAXH@Z"(i32 0) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L2
L2:
  %t18 = load i32, ptr @"?lg@@3HA", align 4
  ret i32 %t18
L3:
  %cl3 = cleanuppad within none []
  call void @"??_V@YAXPEAXHD@Z"(ptr %t1, i32 5, i8 97) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  br label %L16
L16:
  %t19 = load i64, ptr %m0, align 8
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %L17, label %L18
L17:
  %t21 = sub i64 %t19, 1
  store i64 %t21, ptr %m0, align 8
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t2, i64 %t22
  call void @"??1P@@QEAA@XZ"(ptr %t23) [ "funclet"(token %cl4) ]
  br label %L16
L18:
  cleanupret from %cl4 unwind label %L3
}

define dso_local i32 @"?t6@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v55 = alloca i32, align 4
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  store i32 3, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = icmp ugt i64 %t1, 4611686018427387901
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = icmp ult i64 %t1, 2
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call ptr @"??_U@YAPEAX_KHD@Z"(i64 %t7, i32 5, i8 97)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 %t1, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i64 0, ptr %m0, align 8
  %t10 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t9, i32 1)
          to label %L12 unwind label %L2
L12:
  store i64 1, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t9, i64 4
  %t12 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t11, i32 2)
          to label %L13 unwind label %L2
L13:
  store i64 2, ptr %m0, align 8
  store i64 2, ptr %m1, align 8
  br label %L4
L4:
  %t13 = load i64, ptr %m1, align 8
  %t14 = icmp ult i64 %t13, %t1
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = getelementptr inbounds [4 x i8], ptr %t9, i64 %t13
  call void @llvm.memset.p0.i64(ptr align 1 %t15, i8 0, i64 4, i1 false)
  %t16 = invoke ptr @"??0P@@QEAA@H@Z"(ptr %t15, i32 0)
          to label %L14 unwind label %L3
L14:
  %t17 = add i64 %t13, 1
  store i64 %t17, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t9, ptr %v56, align 8
  %t18 = load ptr, ptr %v56, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = load ptr, ptr %v56, align 8
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t23, %t28
  store i32 %t29, ptr %v57, align 4
  %t30 = load ptr, ptr %v56, align 8
  %t31 = icmp ne ptr %t30, null
  br i1 %t31, label %L7, label %L8
L7:
  %t32 = getelementptr inbounds i8, ptr %t30, i64 -8
  %t33 = load i64, ptr %t32, align 8
  store i64 %t33, ptr %m2, align 8
  br label %L9
L9:
  %t34 = load i64, ptr %m2, align 8
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %L10, label %L11
L10:
  %t36 = sub i64 %t34, 1
  store i64 %t36, ptr %m2, align 8
  %t37 = getelementptr inbounds [4 x i8], ptr %t30, i64 %t36
  call void @"??1P@@QEAA@XZ"(ptr %t37)
  br label %L9
L11:
  %t38 = mul i64 %t33, 4
  %t39 = add i64 %t38, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t32, i64 %t39)
  br label %L8
L8:
  %t40 = load i32, ptr @"?lg@@3HA", align 4
  %t41 = srem i32 %t40, 100000
  %t42 = mul nsw i32 %t41, 100
  %t43 = load i32, ptr %v57, align 4
  %t44 = add nsw i32 %t42, %t43
  ret i32 %t44
L1:
  %cl1 = cleanuppad within none []
  call void @"??_V@YAXPEAXHD@Z"(ptr %t8, i32 5, i8 97) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  br label %L15
L15:
  %t45 = load i64, ptr %m0, align 8
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %L16, label %L17
L16:
  %t47 = sub i64 %t45, 1
  store i64 %t47, ptr %m0, align 8
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %t9, i64 %t48
  call void @"??1P@@QEAA@XZ"(ptr %t49) [ "funclet"(token %cl2) ]
  br label %L15
L17:
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  br label %L18
L18:
  %t50 = load i64, ptr %m1, align 8
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %L19, label %L20
L19:
  %t52 = sub i64 %t50, 1
  store i64 %t52, ptr %m1, align 8
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %t9, i64 %t53
  call void @"??1P@@QEAA@XZ"(ptr %t54) [ "funclet"(token %cl3) ]
  br label %L18
L20:
  cleanupret from %cl3 unwind label %L1
}

define dso_local i32 @"?t7@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v59 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store i32 4, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = icmp ult i64 %t1, 2
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 %t4, ptr %m0)
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 1, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 3, ptr %t9, align 4
  store i64 2, ptr %m1, align 8
  br label %L4
L4:
  %t10 = load i64, ptr %m1, align 8
  %t11 = icmp ult i64 %t10, %t1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = getelementptr inbounds [8 x i8], ptr %t5, i64 %t10
  call void @llvm.memset.p0.i64(ptr align 1 %t12, i8 0, i64 8, i1 false)
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store i32 6, ptr %t13, align 4
  %t14 = add i64 %t10, 1
  store i64 %t14, ptr %m1, align 8
  br label %L4
L6:
  br label %L2
L2:
  store ptr %t5, ptr %v60, align 8
  %t15 = load ptr, ptr %v60, align 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = load ptr, ptr %v60, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t20, %t27
  %t29 = load ptr, ptr %v60, align 8
  %t30 = sext i32 3 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 100
  %t36 = add nsw i32 %t28, %t35
  %t37 = load ptr, ptr %v60, align 8
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t36, %t42
  store i32 %t43, ptr %v61, align 4
  %t44 = load ptr, ptr %v60, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t44)
  br label %L8
L8:
  %t46 = load i32, ptr %v61, align 4
  ret i32 %t46
}

define dso_local i32 @"?t8@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %t0 = sext i32 6 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 6, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.0, i64 3, i1 false)
  br label %L2
L2:
  store ptr %t1, ptr %v63, align 8
  %t3 = load ptr, ptr %v63, align 8
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = load ptr, ptr %v63, align 8
  %t8 = sext i32 2 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t6 to i32
  %t12 = sext i8 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = load ptr, ptr %v63, align 8
  %t15 = sext i32 5 to i64
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t13, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load ptr, ptr %v63, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t20)
  br label %L5
L5:
  %t22 = load i32, ptr %v64, align 4
  ret i32 %t22
}

define dso_local i32 @"?t9@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca ptr, align 8
  store i32 0, ptr @"?lg@@3HA", align 4
  %t0 = sext i32 100 to i64
  %t1 = call ptr @"??_U@YAPEAX_KAEBUnt@@@Z"(i64 400, ptr %m0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 400, i1 false)
  store i32 1, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t3, align 4
  br label %L2
L2:
  store ptr %t1, ptr %v66, align 8
  %t4 = load i32, ptr @"?lg@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load ptr, ptr %v66, align 8
  %t7 = icmp eq ptr %t6, null
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local ptr @"??2@YAPEAX_KAEBUnt@@@Z"(i64 %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v67 = alloca i64, align 8
  %v68 = alloca ptr, align 8
  store i64 %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load i64, ptr %v67, align 8
  %t1 = invoke noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t0)
          to label %L2 unwind label %L1
L2:
  ret ptr %t1
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

define dso_local void @"??3@YAXPEAXAEBUnt@@@Z"(ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  store ptr %a1, ptr %v71, align 8
  %t0 = load ptr, ptr %v70, align 8
  invoke void @"??3@YAXPEAX@Z"(ptr %t0)
          to label %L2 unwind label %L1
L2:
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

define dso_local i32 @"?u1@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v74 = alloca [1 x i8], align 1
  %v75 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %t0 = call ptr @"??2@YAPEAX_KAEBUnt@@@Z"(i64 4, ptr %v74)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  store i32 7, ptr %t0, align 4
  br label %L2
L2:
  store ptr %t0, ptr %v75, align 8
  %t2 = load ptr, ptr %v75, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v76, align 4
  %t4 = load ptr, ptr %v75, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L5
L5:
  %t6 = load i32, ptr %v76, align 4
  ret i32 %t6
}

define dso_local i32 @"?u2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v78 = alloca ptr, align 8
  %v79 = alloca i32, align 4
  %t0 = sext i32 8 to i64
  %t1 = call ptr @"??2@YAPEAX_KAEBUnt@@@Z"(i64 %t0, ptr %m0)
  store ptr %t1, ptr %v78, align 8
  %t2 = load ptr, ptr %v78, align 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v78, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v79, align 4
  %t5 = load ptr, ptr %v78, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t5)
  %t6 = load i32, ptr %v79, align 4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v81 = alloca i32, align 4
  store i32 7, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v81, align 4
  %t4 = load i32, ptr %v81, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?t2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v81, align 4
  %t8 = load i32, ptr %v81, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?t3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v81, align 4
  %t12 = load i32, ptr %v81, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?t4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v81, align 4
  %t16 = load i32, ptr %v81, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?t5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v81, align 4
  %t20 = load i32, ptr %v81, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?t6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v81, align 4
  %t24 = load i32, ptr %v81, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?t7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v81, align 4
  %t28 = load i32, ptr %v81, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?t8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v81, align 4
  %t32 = load i32, ptr %v81, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?t9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v81, align 4
  %t36 = load i32, ptr %v81, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?u1@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v81, align 4
  %t40 = load i32, ptr %v81, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?u2@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v81, align 4
  %t44 = load i32, ptr %v81, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?add@@YAXH@Z"(i32 3)
  %t3 = load i32, ptr %v34, align 4
  %t4 = icmp eq i32 %t3, 9
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1P@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?add@@YAXH@Z"(i32 4)
          to label %L3 unwind label %L1
L3:
  br label %L2
L2:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"??1P@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @__std_terminate()

declare void @_CxxThrowException(ptr, ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

