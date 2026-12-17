target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3PAHA" = internal global [16 x i32] zeroinitializer, align 4

@"?count@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?thrower@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret i32 0
}

define dso_local i32 @"?locals@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v22, i32 1)
          to label %L10 unwind label %L1
L10:
  %t1 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v23, i32 2)
          to label %L11 unwind label %L3
L11:
  %t2 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L12 unwind label %L4
L12:
  call void @"??1D@@QEAA@XZ"(ptr %v23)
  call void @"??1D@@QEAA@XZ"(ptr %v22)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp5 to label %L2
L2:
  %t3 = load i32, ptr @"?count@@3HA", align 4
  %t4 = icmp eq i32 %t3, 2
  br i1 %t4, label %L6, label %L7
L6:
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 2
  br label %L7
L7:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L6 ]
  br i1 %t10, label %L8, label %L9
L8:
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 1
  br label %L9
L9:
  %t16 = phi i1 [ false, %L7 ], [ %t15, %L8 ]
  %t17 = zext i1 %t16 to i32
  ret i32 %t17
L3:
  %cl3 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v22) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v23) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
}

define dso_local void @"?make@@YA?AUD@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?temporaries@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  invoke void @"?make@@YA?AUD@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
          to label %L7 unwind label %L1
L7:
  %t0 = load i32, ptr %m0, align 4
  %t1 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L8 unwind label %L3
L8:
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v28, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m0)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L4] unwind to caller
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp4 to label %L2
L2:
  %t3 = load i32, ptr @"?count@@3HA", align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 3
  br label %L6
L6:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L5 ]
  %t11 = zext i1 %t10 to i32
  ret i32 %t11
L3:
  %cl3 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
}

define dso_local i32 @"?members@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke ptr @"??0Pair@@QEAA@XZ"(ptr %v36)
          to label %L7 unwind label %L1
L7:
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t1)
  call void @"??1D@@QEAA@XZ"(ptr %v36)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L4] unwind to caller
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp4 to label %L2
L2:
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L5, label %L6
L5:
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 4
  br label %L6
L6:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L5 ]
  %t10 = zext i1 %t9 to i32
  ret i32 %t10
L3:
  %cl3 = cleanuppad within none []
  %t11 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t11) [ "funclet"(token %cl3) ]
  call void @"??1D@@QEAA@XZ"(ptr %v36) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
}

define dso_local i32 @"?in_a_handler@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L10 unwind label %L3
L10:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr null]
  %t1 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v40, i32 6) [ "funclet"(token %cp5) ]
          to label %L11 unwind label %L1
L11:
  %t2 = invoke i32 @"?thrower@@YAHH@Z"(i32 2) [ "funclet"(token %cp5) ]
          to label %L12 unwind label %L6
L12:
  call void @"??1D@@QEAA@XZ"(ptr %v40) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L4
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp7 to label %L2
L2:
  %t3 = load i32, ptr @"?count@@3HA", align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L8, label %L9
L8:
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 6
  br label %L9
L9:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L8 ]
  %t11 = zext i1 %t10 to i32
  ret i32 %t11
L6:
  %cl6 = cleanuppad within %cp5 []
  call void @"??1D@@QEAA@XZ"(ptr %v40) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L1
}

define dso_local i32 @"?out_of_a_handler@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v43, i32 7)
          to label %L13 unwind label %L1
L13:
  %t1 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L14 unwind label %L4
L14:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L6] unwind label %L3
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  %t2 = invoke i32 @"?thrower@@YAHH@Z"(i32 2) [ "funclet"(token %cp6) ]
          to label %L15 unwind label %L3
L15:
  catchret from %cp6 to label %L5
L5:
  call void @"??1D@@QEAA@XZ"(ptr %v43)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v45]
  %t3 = load i32, ptr @"?count@@3HA", align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L8, label %L9
L8:
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 7
  br label %L9
L9:
  %t10 = phi i1 [ false, %L7 ], [ %t9, %L8 ]
  br i1 %t10, label %L10, label %L11
L10:
  %t11 = load i32, ptr %v45, align 4
  %t12 = icmp eq i32 %t11, 2
  br label %L11
L11:
  %t13 = phi i1 [ false, %L9 ], [ %t12, %L10 ]
  %t14 = zext i1 %t13 to i32
  store i32 %t14, ptr %m0
  catchret from %cp7 to label %L12
L12:
  %t15 = load i32, ptr %m0
  ret i32 %t15
L2:
  ret i32 0
L3:
  %cl3 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v43) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
}

define dso_local i32 @"?through_a_caller_helper@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v47, i32 8)
  %t1 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L2 unwind label %L1
L2:
  call void @"??1D@@QEAA@XZ"(ptr %v47)
  ret i32 %t1
L1:
  %cl1 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v47) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

define dso_local i32 @"?through_a_caller@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v49 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke i32 @"?through_a_caller_helper@@YAHXZ"()
          to label %L6 unwind label %L1
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp3 to label %L2
L2:
  %t1 = load i32, ptr @"?count@@3HA", align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 8
  br label %L5
L5:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L4 ]
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?locals@@YAHXZ"()
  %t1 = call i32 @"?temporaries@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?members@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?in_a_handler@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?out_of_a_handler@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?through_a_caller@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?count@@3HA", align 4
  %t4 = sext i32 %t2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t5
  store i32 %t1, ptr %t6, align 4
  br label %L2
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 4)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L3 unwind label %L1
L3:
  %t5 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 %t4)
          to label %L4 unwind label %L1
L4:
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
L1:
  %cl1 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %t1) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %t3) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind label %L1
}

$"??0Pair@@QEAA@XZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

