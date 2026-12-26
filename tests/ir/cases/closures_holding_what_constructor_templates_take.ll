target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?thrown@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  store i32 0, ptr %v87, align 4
  %t0 = call ptr @"??0TL@@QEAA@XZ"(ptr %v88)
  %t1 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v88)
          to label %L4 unwind label %L1
L4:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AU?$N@UTL@@@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AU?$N@UTL@@@@@8", i32 0, ptr %v89]
  %t2 = call i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %v89) [ "funclet"(token %cp3) ]
  store i32 %t2, ptr %v87, align 4
  catchret from %cp3 to label %L2
L2:
  %t3 = load i32, ptr %v87, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v91 = alloca i32, align 4
  store i32 0, ptr %v91, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"??$copies@U?$B@UTL@@@@@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v91, align 4
  %t4 = load i32, ptr %v91, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"??$copies@U?$D@UTL@@@@@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v91, align 4
  %t8 = load i32, ptr %v91, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"??$copies@U?$A@UTF@@@@@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v91, align 4
  %t12 = load i32, ptr %v91, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"??$copies@U?$B@UTF@@@@@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v91, align 4
  %t16 = load i32, ptr %v91, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"??$copies@U?$A@UTC@@@@@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v91, align 4
  %t20 = load i32, ptr %v91, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"??$copies@U?$N@UTL@@@@@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v91, align 4
  %t24 = load i32, ptr %v91, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?thrown@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v91, align 4
  %t28 = load i32, ptr %v91, align 4
  %t29 = urem i32 %t28, 1000000
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0TL@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0TL@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UTL@@@TL@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$B@UTL@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TL@@QEAA@XZ"(ptr %v76)
  %t1 = call ptr @"??0TL@@QEAA@XZ"(ptr %v77)
  %t2 = call ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v78, ptr %v76)
  %t3 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v79, ptr %v78)
          to label %L7 unwind label %L1
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v80, ptr align 4 %v78, i64 4, i1 false)
  %t4 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v81, ptr %v77)
          to label %L8 unwind label %L3
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v82, ptr align 4 %v76, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v84, ptr align 4 %v82, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v85, ptr align 4 %v76, i64 4, i1 false)
  %t5 = invoke i32 @"lambda.0"(ptr %v78)
          to label %L9 unwind label %L6
L9:
  %t6 = mul nsw i32 %t5, 100
  %t7 = invoke i32 @"lambda.0"(ptr %v79)
          to label %L10 unwind label %L6
L10:
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 %t8, 100
  %t10 = invoke i32 @"lambda.0"(ptr %v80)
          to label %L11 unwind label %L6
L11:
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 %t11, 10
  %t13 = invoke i32 @"lambda.1"(ptr %v81)
          to label %L12 unwind label %L6
L12:
  %t14 = add nsw i32 %t12, %t13
  %t15 = mul nsw i32 %t14, 100
  %t16 = invoke i32 @"lambda.2"(ptr %v84)
          to label %L13 unwind label %L6
L13:
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 %t17, 10
  %t19 = invoke i32 @"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z"(ptr %v85)
          to label %L14 unwind label %L6
L14:
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$B@UTL@@@@@@YAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$D@UTL@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  %v78 = alloca [8 x i8], align 4
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca [8 x i8], align 4
  %v82 = alloca [8 x i8], align 4
  %v84 = alloca [8 x i8], align 4
  %v85 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0TL@@QEAA@XZ"(ptr %v76)
  %t1 = getelementptr inbounds i8, ptr %v76, i64 4
  %t2 = call ptr @"??0TL@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0TL@@QEAA@XZ"(ptr %v77)
  %t4 = getelementptr inbounds i8, ptr %v77, i64 4
  %t5 = call ptr @"??0TL@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v78, ptr %v76)
  %t7 = getelementptr inbounds i8, ptr %v78, i64 4
  %t8 = getelementptr inbounds i8, ptr %v76, i64 4
  %t9 = call ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v79, ptr %v78)
          to label %L7 unwind label %L1
L7:
  %t11 = getelementptr inbounds i8, ptr %v79, i64 4
  %t12 = getelementptr inbounds i8, ptr %v78, i64 4
  %t13 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %t11, ptr %t12)
          to label %L8 unwind label %L1
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v80, ptr align 4 %v78, i64 8, i1 false)
  %t14 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v81, ptr %v77)
          to label %L9 unwind label %L3
L9:
  %t15 = getelementptr inbounds i8, ptr %v81, i64 4
  %t16 = getelementptr inbounds i8, ptr %v77, i64 4
  %t17 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %t15, ptr %t16)
          to label %L10 unwind label %L3
L10:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v82, ptr align 4 %v76, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v84, ptr align 4 %v82, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v85, ptr align 4 %v76, i64 8, i1 false)
  %t18 = invoke i32 @"lambda.3"(ptr %v78)
          to label %L11 unwind label %L6
L11:
  %t19 = mul nsw i32 %t18, 100
  %t20 = invoke i32 @"lambda.3"(ptr %v79)
          to label %L12 unwind label %L6
L12:
  %t21 = add nsw i32 %t19, %t20
  %t22 = mul nsw i32 %t21, 100
  %t23 = invoke i32 @"lambda.3"(ptr %v80)
          to label %L13 unwind label %L6
L13:
  %t24 = add nsw i32 %t22, %t23
  %t25 = mul nsw i32 %t24, 10
  %t26 = invoke i32 @"lambda.4"(ptr %v81)
          to label %L14 unwind label %L6
L14:
  %t27 = add nsw i32 %t25, %t26
  %t28 = mul nsw i32 %t27, 100
  %t29 = invoke i32 @"lambda.5"(ptr %v84)
          to label %L15 unwind label %L6
L15:
  %t30 = add nsw i32 %t28, %t29
  %t31 = mul nsw i32 %t30, 10
  %t32 = invoke i32 @"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z"(ptr %v85)
          to label %L16 unwind label %L6
L16:
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$D@UTL@@@@@@YAHXZ" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$A@UTF@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TF@@QEAA@XZ"(ptr %v76)
  %t1 = call ptr @"??0TF@@QEAA@XZ"(ptr %v77)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v78, ptr align 4 %v76, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %v78, i64 4, i1 false)
  %t2 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v80, ptr %v78)
          to label %L7 unwind label %L2
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 %v77, i64 4, i1 false)
  %t3 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v82, ptr %v76)
          to label %L8 unwind label %L4
L8:
  %t4 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v84, ptr %v82)
          to label %L9 unwind label %L5
L9:
  %t5 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v85, ptr %v76)
          to label %L10 unwind label %L6
L10:
  %t6 = invoke i32 @"lambda.6"(ptr %v78)
          to label %L11 unwind label %L6
L11:
  %t7 = mul nsw i32 %t6, 100
  %t8 = invoke i32 @"lambda.6"(ptr %v79)
          to label %L12 unwind label %L6
L12:
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 100
  %t11 = invoke i32 @"lambda.6"(ptr %v80)
          to label %L13 unwind label %L6
L13:
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 10
  %t14 = invoke i32 @"lambda.7"(ptr %v81)
          to label %L14 unwind label %L6
L14:
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 %t15, 100
  %t17 = invoke i32 @"lambda.8"(ptr %v84)
          to label %L15 unwind label %L6
L15:
  %t18 = add nsw i32 %t16, %t17
  %t19 = mul nsw i32 %t18, 10
  %t20 = invoke i32 @"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z"(ptr %v85)
          to label %L16 unwind label %L6
L16:
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$A@UTF@@@@@@YAHXZ" = comdat any

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$B@UTF@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TF@@QEAA@XZ"(ptr %v76)
  %t1 = call ptr @"??0TF@@QEAA@XZ"(ptr %v77)
  %t2 = call ptr @"??$?0AEAUTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v78, ptr %v76)
  %t3 = invoke ptr @"??$?0AEAUTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v79, ptr %v78)
          to label %L7 unwind label %L1
L7:
  %t4 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v80, ptr %v78)
          to label %L8 unwind label %L2
L8:
  %t5 = invoke ptr @"??$?0AEAUTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v81, ptr %v77)
          to label %L9 unwind label %L3
L9:
  %t6 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v82, ptr %v76)
          to label %L10 unwind label %L4
L10:
  %t7 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v84, ptr %v82)
          to label %L11 unwind label %L5
L11:
  %t8 = invoke ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %v85, ptr %v76)
          to label %L12 unwind label %L6
L12:
  %t9 = invoke i32 @"lambda.9"(ptr %v78)
          to label %L13 unwind label %L6
L13:
  %t10 = mul nsw i32 %t9, 100
  %t11 = invoke i32 @"lambda.9"(ptr %v79)
          to label %L14 unwind label %L6
L14:
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 100
  %t14 = invoke i32 @"lambda.9"(ptr %v80)
          to label %L15 unwind label %L6
L15:
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 %t15, 10
  %t17 = invoke i32 @"lambda.10"(ptr %v81)
          to label %L16 unwind label %L6
L16:
  %t18 = add nsw i32 %t16, %t17
  %t19 = mul nsw i32 %t18, 100
  %t20 = invoke i32 @"lambda.11"(ptr %v84)
          to label %L17 unwind label %L6
L17:
  %t21 = add nsw i32 %t19, %t20
  %t22 = mul nsw i32 %t21, 10
  %t23 = invoke i32 @"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z"(ptr %v85)
          to label %L18 unwind label %L6
L18:
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$B@UTF@@@@@@YAHXZ" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$A@UTC@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TC@@QEAA@XZ"(ptr %v76)
  %t1 = call ptr @"??0TC@@QEAA@XZ"(ptr %v77)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v78, ptr align 4 %v76, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %v78, i64 4, i1 false)
  %t2 = invoke ptr @"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z"(ptr %v80, ptr %v78)
          to label %L7 unwind label %L2
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 %v77, i64 4, i1 false)
  %t3 = invoke ptr @"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z"(ptr %v82, ptr %v76)
          to label %L8 unwind label %L4
L8:
  %t4 = invoke ptr @"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z"(ptr %v84, ptr %v82)
          to label %L9 unwind label %L5
L9:
  %t5 = invoke ptr @"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z"(ptr %v85, ptr %v76)
          to label %L10 unwind label %L6
L10:
  %t6 = invoke i32 @"lambda.12"(ptr %v78)
          to label %L11 unwind label %L6
L11:
  %t7 = mul nsw i32 %t6, 100
  %t8 = invoke i32 @"lambda.12"(ptr %v79)
          to label %L12 unwind label %L6
L12:
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 100
  %t11 = invoke i32 @"lambda.12"(ptr %v80)
          to label %L13 unwind label %L6
L13:
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 10
  %t14 = invoke i32 @"lambda.13"(ptr %v81)
          to label %L14 unwind label %L6
L14:
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 %t15, 100
  %t17 = invoke i32 @"lambda.14"(ptr %v84)
          to label %L15 unwind label %L6
L15:
  %t18 = add nsw i32 %t16, %t17
  %t19 = mul nsw i32 %t18, 10
  %t20 = invoke i32 @"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z"(ptr %v85)
          to label %L16 unwind label %L6
L16:
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$A@UTC@@@@@@YAHXZ" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$copies@U?$N@UTL@@@@@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TL@@QEAA@XZ"(ptr %v76)
  %t1 = call ptr @"??0TL@@QEAA@XZ"(ptr %v77)
  %t2 = call ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v78, ptr %v76)
  %t3 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v79, ptr %v78)
          to label %L7 unwind label %L1
L7:
  %t4 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v80, ptr %v78)
          to label %L8 unwind label %L2
L8:
  %t5 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v81, ptr %v77)
          to label %L9 unwind label %L3
L9:
  %t6 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v82, ptr %v76)
          to label %L10 unwind label %L4
L10:
  %t7 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v84, ptr %v82)
          to label %L11 unwind label %L5
L11:
  %t8 = invoke ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %v85, ptr %v76)
          to label %L12 unwind label %L6
L12:
  %t9 = invoke i32 @"lambda.15"(ptr %v78)
          to label %L13 unwind label %L6
L13:
  %t10 = mul nsw i32 %t9, 100
  %t11 = invoke i32 @"lambda.15"(ptr %v79)
          to label %L14 unwind label %L6
L14:
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 100
  %t14 = invoke i32 @"lambda.15"(ptr %v80)
          to label %L15 unwind label %L6
L15:
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 %t15, 10
  %t17 = invoke i32 @"lambda.16"(ptr %v81)
          to label %L16 unwind label %L6
L16:
  %t18 = add nsw i32 %t16, %t17
  %t19 = mul nsw i32 %t18, 100
  %t20 = invoke i32 @"lambda.17"(ptr %v84)
          to label %L17 unwind label %L6
L17:
  %t21 = add nsw i32 %t19, %t20
  %t22 = mul nsw i32 %t21, 10
  %t23 = invoke i32 @"??$sum@U?$N@UTL@@@@@@YAHAEBU?$N@UTL@@@@@Z"(ptr %v85)
          to label %L18 unwind label %L6
L18:
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
L1:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  cleanupret from %cl3 unwind label %L2
L4:
  %cl4 = cleanuppad within none []
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  cleanupret from %cl6 unwind label %L5
}

$"??$copies@U?$N@UTL@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$B@UTL@@@@@@YAHAEBU?$B@UTL@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 8, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$D@UTL@@@@@@YAHAEBU?$D@UTL@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0TF@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0TF@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$A@UTF@@@@@@YAHAEBU?$A@UTF@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UTF@@@TF@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUTF@@@TF@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUTF@@@TF@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$B@UTF@@@@@@YAHAEBU?$B@UTF@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0TC@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0TC@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 0, ptr %v70, align 4
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v71, align 8
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v72, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v70, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v71, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v70, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v70, align 4
  ret i32 %t17
}

$"??$sum@U?$A@UTC@@@@@@YAHAEBU?$A@UTC@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UTC@@@TC@@QEAA@$$QEBU0@@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

define linkonce_odr dso_local ptr @"??0?$N@UTL@@@@QEAA@AEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$?0UTL@@@TL@@QEAA@AEAU0@@Z"(ptr %this, ptr %other)
  ret ptr %this
}

$"??0?$N@UTL@@@@QEAA@AEAU0@@Z" = comdat any

$"??_R0?AU?$N@UTL@@@@@8" = comdat any

@"??_R0?AU?$N@UTL@@@@@8" = linkonce_odr global { ptr, ptr, [16 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [16 x i8] c".?AU?$N@UTL@@@@\00" }, comdat

$"_CT??_R0?AU?$N@UTL@@@@@8??0?$N@UTL@@@@QEAA@AEAU0@@Z4" = comdat any

@"_CT??_R0?AU?$N@UTL@@@@@8??0?$N@UTL@@@@QEAA@AEAU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$N@UTL@@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0?$N@UTL@@@@QEAA@AEAU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AU?$N@UTL@@@@" = comdat any

@"_CTA1?AU?$N@UTL@@@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AU?$N@UTL@@@@@8??0?$N@UTL@@@@QEAA@AEAU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AU?$N@UTL@@@@" = comdat any

@"_TI1?AU?$N@UTL@@@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AU?$N@UTL@@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

