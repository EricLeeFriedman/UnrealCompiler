target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHAEBUPlain@@PEBU1@AEAUTwo@@AEAUBoth@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  store ptr %a2, ptr %v63, align 8
  store ptr %a3, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call i32 @"??_9Two@@$BA@AA"(ptr %t0, i32 1)
  store i32 %t2, ptr %v66, align 4
  %t3 = load i32, ptr %v66, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v64, align 8
  %t6 = load ptr, ptr %v61, align 8
  %t7 = extractvalue { ptr, i32 } { ptr @"?z@Both@@QEAAHH@Z", i32 0 }, 0
  %t8 = extractvalue { ptr, i32 } { ptr @"?z@Both@@QEAAHH@Z", i32 0 }, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  %t11 = call i32 %t7(ptr %t10, i32 2)
  %t12 = add nsw i32 %t4, %t11
  store i32 %t12, ptr %v66, align 4
  %t13 = load i32, ptr %v66, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load ptr, ptr %v63, align 8
  %t16 = load ptr, ptr %v61, align 8
  %t17 = load ptr, ptr @"?H@Plain@@2Q8Two@@EAAHH@ZEQ2@", align 8
  %t18 = call i32 %t17(ptr %t15, i32 3)
  %t19 = add nsw i32 %t14, %t18
  store i32 %t19, ptr %v66, align 4
  %t20 = load i32, ptr %v66, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = load ptr, ptr %v64, align 8
  %t23 = load ptr, ptr %v62, align 8
  %t24 = load { ptr, i32 }, ptr @"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@", align 8
  %t25 = extractvalue { ptr, i32 } %t24, 0
  %t26 = extractvalue { ptr, i32 } %t24, 1
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %t22, i64 %t27
  %t29 = call i32 %t25(ptr %t28, i32 4)
  %t30 = add nsw i32 %t21, %t29
  store i32 %t30, ptr %v66, align 4
  %t31 = load i32, ptr %v66, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = load ptr, ptr %v61, align 8
  %t34 = icmp ne ptr null, null
  br i1 %t34, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t35 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t36 = add nsw i32 %t32, %t35
  store i32 %t36, ptr %v66, align 4
  %t37 = load i32, ptr %v66, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = load ptr, ptr %v64, align 8
  %t40 = load ptr, ptr %v62, align 8
  %t41 = call i32 @"??_9Two@@$BA@AA"(ptr %t39, i32 5)
  %t42 = add nsw i32 %t38, %t41
  ret i32 %t42
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [24 x i8], align 8
  %v70 = alloca [1 x i8], align 1
  %v71 = alloca [1 x i8], align 1
  store ptr @"??_7Two@@6B@", ptr %v68, align 8
  %t0 = getelementptr inbounds i8, ptr %v68, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v69, i64 16
  store i32 3, ptr %t1, align 4
  store ptr @"??_7Two@@6B@", ptr %v69, align 8
  %t2 = getelementptr inbounds i8, ptr %v69, i64 8
  store i32 2, ptr %t2, align 4
  store ptr @"??_7Both@@6B@", ptr %v69, align 8
  %t3 = call i32 @"??$all@U?$Made@UTwo@@@@@@YAHAEBU?$Made@UTwo@@@@PEBU0@AEAUTwo@@AEAUBoth@@@Z"(ptr %v70, ptr %v70, ptr %v68, ptr %v69)
  %t4 = mul nsw i32 %t3, 5
  %t5 = call i32 @"??$all@UPlain@@@@YAHAEBUPlain@@PEBU0@AEAUTwo@@AEAUBoth@@@Z"(ptr %v71, ptr %v71, ptr %v68, ptr %v69)
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?plain@@YAHAEBUPlain@@PEBU1@AEAUTwo@@AEAUBoth@@@Z"(ptr %v71, ptr %v71, ptr %v68, ptr %v69)
  %t9 = add nsw i32 %t7, %t8
  %t10 = and i32 %t9, 16777215
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?n@Two@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?n@Two@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?z@Both@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?z@Both@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Made@UTwo@@@@@@YAHAEBU?$Made@UTwo@@@@PEBU0@AEAUTwo@@AEAUBoth@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  store ptr %a2, ptr %v56, align 8
  store ptr %a3, ptr %v57, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call i32 @"??_9Two@@$BA@AA"(ptr %t0, i32 1)
  store i32 %t2, ptr %v60, align 4
  %t3 = load i32, ptr %v60, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v57, align 8
  %t6 = load ptr, ptr %v54, align 8
  %t7 = load { ptr, i32 }, ptr @"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@", align 8
  %t8 = extractvalue { ptr, i32 } %t7, 0
  %t9 = extractvalue { ptr, i32 } %t7, 1
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t5, i64 %t10
  %t12 = call i32 %t8(ptr %t11, i32 2)
  %t13 = add nsw i32 %t4, %t12
  store i32 %t13, ptr %v60, align 4
  %t14 = load i32, ptr %v60, align 4
  %t15 = mul nsw i32 %t14, 3
  %t16 = load ptr, ptr %v56, align 8
  %t17 = load ptr, ptr %v54, align 8
  %t18 = load ptr, ptr @"?H@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@", align 8
  %t19 = call i32 %t18(ptr %t16, i32 3)
  %t20 = add nsw i32 %t15, %t19
  store i32 %t20, ptr %v60, align 4
  %t21 = load i32, ptr %v60, align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = load ptr, ptr %v57, align 8
  %t24 = load ptr, ptr %v55, align 8
  %t25 = load { ptr, i32 }, ptr @"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@", align 8
  %t26 = extractvalue { ptr, i32 } %t25, 0
  %t27 = extractvalue { ptr, i32 } %t25, 1
  %t28 = sext i32 %t27 to i64
  %t29 = getelementptr inbounds i8, ptr %t23, i64 %t28
  %t30 = call i32 %t26(ptr %t29, i32 4)
  %t31 = add nsw i32 %t22, %t30
  store i32 %t31, ptr %v60, align 4
  %t32 = load i32, ptr %v60, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = load ptr, ptr %v54, align 8
  %t35 = load ptr, ptr @"?N@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@", align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t37 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t38 = add nsw i32 %t33, %t37
  store i32 %t38, ptr %v60, align 4
  %t39 = load i32, ptr %v60, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = load ptr, ptr %v57, align 8
  %t42 = load ptr, ptr %v55, align 8
  %t43 = call i32 @"??_9Two@@$BA@AA"(ptr %t41, i32 5)
  %t44 = add nsw i32 %t40, %t43
  store i32 %t44, ptr %v60, align 4
  %t45 = load i32, ptr %v60, align 4
  %t46 = mul nsw i32 %t45, 3
  %t47 = load ptr, ptr %v54, align 8
  %t48 = icmp eq ptr @"??_9Two@@$BA@AA", @"??_9Two@@$BA@AA"
  br i1 %t48, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t49 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t50 = add nsw i32 %t46, %t49
  ret i32 %t50
}

$"??$all@U?$Made@UTwo@@@@@@YAHAEBU?$Made@UTwo@@@@PEBU0@AEAUTwo@@AEAUBoth@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@UPlain@@@@YAHAEBUPlain@@PEBU0@AEAUTwo@@AEAUBoth@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  store ptr %a2, ptr %v56, align 8
  store ptr %a3, ptr %v57, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call i32 @"??_9Two@@$BA@AA"(ptr %t0, i32 1)
  store i32 %t2, ptr %v60, align 4
  %t3 = load i32, ptr %v60, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v57, align 8
  %t6 = load ptr, ptr %v54, align 8
  %t7 = extractvalue { ptr, i32 } { ptr @"?z@Both@@QEAAHH@Z", i32 0 }, 0
  %t8 = extractvalue { ptr, i32 } { ptr @"?z@Both@@QEAAHH@Z", i32 0 }, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  %t11 = call i32 %t7(ptr %t10, i32 2)
  %t12 = add nsw i32 %t4, %t11
  store i32 %t12, ptr %v60, align 4
  %t13 = load i32, ptr %v60, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load ptr, ptr %v56, align 8
  %t16 = load ptr, ptr %v54, align 8
  %t17 = load ptr, ptr @"?H@Plain@@2Q8Two@@EAAHH@ZEQ2@", align 8
  %t18 = call i32 %t17(ptr %t15, i32 3)
  %t19 = add nsw i32 %t14, %t18
  store i32 %t19, ptr %v60, align 4
  %t20 = load i32, ptr %v60, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = load ptr, ptr %v57, align 8
  %t23 = load ptr, ptr %v55, align 8
  %t24 = load { ptr, i32 }, ptr @"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@", align 8
  %t25 = extractvalue { ptr, i32 } %t24, 0
  %t26 = extractvalue { ptr, i32 } %t24, 1
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %t22, i64 %t27
  %t29 = call i32 %t25(ptr %t28, i32 4)
  %t30 = add nsw i32 %t21, %t29
  store i32 %t30, ptr %v60, align 4
  %t31 = load i32, ptr %v60, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = load ptr, ptr %v54, align 8
  %t34 = icmp ne ptr null, null
  br i1 %t34, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t35 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t36 = add nsw i32 %t32, %t35
  store i32 %t36, ptr %v60, align 4
  %t37 = load i32, ptr %v60, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = load ptr, ptr %v57, align 8
  %t40 = load ptr, ptr %v55, align 8
  %t41 = call i32 @"??_9Two@@$BA@AA"(ptr %t39, i32 5)
  %t42 = add nsw i32 %t38, %t41
  store i32 %t42, ptr %v60, align 4
  %t43 = load i32, ptr %v60, align 4
  %t44 = mul nsw i32 %t43, 3
  %t45 = load ptr, ptr %v54, align 8
  %t46 = icmp eq ptr @"??_9Two@@$BA@AA", @"??_9Two@@$BA@AA"
  br i1 %t46, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t47 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t48 = add nsw i32 %t44, %t47
  ret i32 %t48
}

$"??$all@UPlain@@@@YAHAEBUPlain@@PEBU0@AEAUTwo@@AEAUBoth@@@Z" = comdat any

@"??_7Two@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@Two@@UEAAHH@Z"], comdat, align 8

$"??_7Two@@6B@" = comdat any

@"??_7Both@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@Both@@UEAAHH@Z"], comdat, align 8

$"??_7Both@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?v@Two@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?v@Two@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?v@Both@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 100
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?v@Both@@UEAAHH@Z" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?I@Plain@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ", ptr @"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ", ptr @"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ", ptr @"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" }]

@llvm.used = appending global [3 x ptr] [ptr @"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@", ptr @"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@", ptr @"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?I@Plain@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ"() comdat {
L0:
  %t0 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?n@Two@@QEAAHH@Z", 0
  store { ptr, i32 } %t0, ptr @"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@", align 8
  ret void
}

$"??__E?I@Plain@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ" = comdat any

$"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@" = comdat any

@"?I@Plain@@2Q8Both@@EAAHH@ZEQ2@" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"??_9Two@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Two@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"?H@Plain@@2Q8Two@@EAAHH@ZEQ2@" = comdat any

@"?H@Plain@@2Q8Two@@EAAHH@ZEQ2@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?n@Two@@QEAAHH@Z" }>, comdat, align 8

define linkonce_odr dso_local void @"??__E?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ"() comdat {
L0:
  store { ptr, i32 } { ptr @"?z@Both@@QEAAHH@Z", i32 0 }, ptr @"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@", align 8
  ret void
}

$"??__E?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ" = comdat any

$"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" = comdat any

@"?G@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"?H@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@" = comdat any

@"?H@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?n@Two@@QEAAHH@Z" }>, comdat, align 8

define linkonce_odr dso_local void @"??__E?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ"() comdat {
L0:
  %t0 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?n@Two@@QEAAHH@Z", 0
  store { ptr, i32 } %t0, ptr @"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@", align 8
  ret void
}

$"??__E?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@@@YAXXZ" = comdat any

$"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" = comdat any

@"?I@?$Made@UTwo@@@@2Q8Both@@EAAHH@ZEQ2@" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"?N@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@" = comdat any

@"?N@?$Made@UTwo@@@@2Q8Two@@EAAHH@ZEQ2@" = linkonce_odr dso_local constant ptr zeroinitializer, comdat, align 8

