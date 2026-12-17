target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [40 x i8], align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %t0 = call ptr @"??0Ss@@QEAA@XZ"(ptr %v29, i32 1)
  store ptr %v29, ptr %v30, align 8
  store ptr null, ptr %v31, align 8
  store i32 0, ptr %v32, align 4
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 0
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  %t8 = call ptr @__RTtypeid(ptr %t7)
  %t9 = call zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr %t8, ptr @"??_R0?AUSs@@@8")
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load i32, ptr %v32, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v32, align 4
  br label %L2
L2:
  %t12 = load ptr, ptr %v30, align 8
  %t13 = icmp eq ptr %t12, null
  br i1 %t13, label %L4, label %L3
L3:
  %t14 = load ptr, ptr %t12, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 0
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t12, i64 %t18
  %t20 = call ptr @__RTDynamicCast(ptr %t19, i32 %t17, ptr @"??_R0?AUOs@@@8", ptr @"??_R0?AUSs@@@8", i32 0)
  br label %L4
L4:
  %t21 = phi ptr [ null, %L2 ], [ %t20, %L3 ]
  %t22 = icmp eq ptr %t21, %v29
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v32, align 4
  %t24 = add nsw i32 %t23, 2
  store i32 %t24, ptr %v32, align 4
  br label %L6
L6:
  %t25 = load ptr, ptr %v30, align 8
  %t26 = icmp eq ptr %t25, null
  br i1 %t26, label %L8, label %L7
L7:
  %t27 = load ptr, ptr %t25, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, 0
  %t31 = sext i32 %t30 to i64
  %t32 = getelementptr inbounds i8, ptr %t25, i64 %t31
  %t33 = call ptr @__RTDynamicCast(ptr %t32, i32 %t30, ptr @"??_R0?AUOs@@@8", ptr @"??_R0?AUOther@@@8", i32 0)
  br label %L8
L8:
  %t34 = phi ptr [ null, %L6 ], [ %t33, %L7 ]
  %t35 = icmp eq ptr %t34, null
  br i1 %t35, label %L9, label %L10
L9:
  %t36 = load i32, ptr %v32, align 4
  %t37 = add nsw i32 %t36, 4
  store i32 %t37, ptr %v32, align 4
  br label %L10
L10:
  %t38 = load ptr, ptr %v30, align 8
  %t39 = icmp eq ptr %t38, null
  br i1 %t39, label %L12, label %L11
L11:
  %t40 = load ptr, ptr %t38, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 4
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t42, 0
  %t44 = sext i32 %t43 to i64
  %t45 = getelementptr inbounds i8, ptr %t38, i64 %t44
  %t46 = call ptr @__RTCastToVoid(ptr %t45)
  br label %L12
L12:
  %t47 = phi ptr [ null, %L10 ], [ %t46, %L11 ]
  %t48 = icmp eq ptr %t47, %v29
  br i1 %t48, label %L13, label %L14
L13:
  %t49 = load i32, ptr %v32, align 4
  %t50 = add nsw i32 %t49, 8
  store i32 %t50, ptr %v32, align 4
  br label %L14
L14:
  %t51 = load ptr, ptr %v31, align 8
  %t52 = icmp eq ptr %t51, null
  br i1 %t52, label %L16, label %L15
L15:
  %t53 = load ptr, ptr %t51, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t55, 0
  %t57 = sext i32 %t56 to i64
  %t58 = getelementptr inbounds i8, ptr %t51, i64 %t57
  %t59 = call ptr @__RTDynamicCast(ptr %t58, i32 %t56, ptr @"??_R0?AUOs@@@8", ptr @"??_R0?AUSs@@@8", i32 0)
  br label %L16
L16:
  %t60 = phi ptr [ null, %L14 ], [ %t59, %L15 ]
  %t61 = icmp eq ptr %t60, null
  br i1 %t61, label %L17, label %L18
L17:
  %t62 = load i32, ptr %v32, align 4
  %t63 = add nsw i32 %t62, 16
  store i32 %t63, ptr %v32, align 4
  br label %L18
L18:
  %t64 = load ptr, ptr %v30, align 8
  %t65 = load ptr, ptr %t64, align 8
  %t66 = getelementptr inbounds i8, ptr %t65, i64 4
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t67, 0
  %t69 = sext i32 %t68 to i64
  %t70 = getelementptr inbounds i8, ptr %t64, i64 %t69
  %t71 = call ptr @__RTDynamicCast(ptr %t70, i32 %t68, ptr @"??_R0?AUOs@@@8", ptr @"??_R0?AUSs@@@8", i32 1)
  store ptr %t71, ptr %v33, align 8
  %t72 = load i32, ptr %v32, align 4
  %t73 = load ptr, ptr %v33, align 8
  %t74 = getelementptr inbounds i8, ptr %t73, i64 16
  %t75 = load i32, ptr %t74, align 4
  %t76 = mul nsw i32 %t75, 100
  %t77 = add nsw i32 %t72, %t76
  %t78 = getelementptr inbounds i8, ptr %v29, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t78)
  ret i32 %t77
}

define linkonce_odr dso_local ptr @"??0Ss@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Ss@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0Os@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = load ptr, ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %this, i64 %t6
  store ptr @"??_7Ss@@6B@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 3, ptr %t8, align 4
  ret ptr %this
}

$"??0Ss@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Os@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Os@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Os@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t7, align 4
  ret ptr %this
}

$"??0Os@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Ios@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ios@@UEAA@XZ" = comdat any

@"??_7Ios@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Ios@@6B@", ptr @"??_GIos@@UEAAPEAXI@Z"] }, comdat($"??_7Ios@@6B@"), align 8

$"??_7Ios@@6B@" = comdat any

@"??_7Ios@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Ios@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7Ss@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Ss@@6B@", ptr @"??_GSs@@UEAAPEAXI@Z"] }, comdat($"??_7Ss@@6B@"), align 8

$"??_7Ss@@6B@" = comdat any

@"??_7Ss@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Ss@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7Os@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Os@@6B@", ptr @"??_GOs@@UEAAPEAXI@Z"] }, comdat($"??_7Os@@6B@"), align 8

$"??_7Os@@6B@" = comdat any

@"??_7Os@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Os@@6B@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GIos@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Ios@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIos@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GSs@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GSs@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GOs@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1Ios@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GOs@@UEAAPEAXI@Z" = comdat any

declare ptr @__RTtypeid(ptr)

declare ptr @__RTDynamicCast(ptr, i32, ptr, ptr, i32)

declare ptr @__RTCastToVoid(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUSs@@@8" = comdat any

@"??_R0?AUSs@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUSs@@\00" }, comdat

$"??_R0?AUOs@@@8" = comdat any

@"??_R0?AUOs@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUOs@@\00" }, comdat

$"??_R0?AUOther@@@8" = comdat any

@"??_R0?AUOther@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUOther@@\00" }, comdat

$"??_8Ss@@7B@" = comdat any

@"??_8Ss@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Os@@7B@" = comdat any

@"??_8Os@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_R0?AUIos@@@8" = comdat any

@"??_R0?AUIos@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AUIos@@\00" }, comdat

$"??_R1A@?0A@EA@Ios@@8" = comdat any

@"??_R1A@?0A@EA@Ios@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUIos@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Ios@@8" = comdat any

@"??_R2Ios@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Ios@@8" = comdat any

@"??_R3Ios@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4Ios@@6B@" = comdat any

@"??_R4Ios@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUIos@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Ios@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@Ss@@8" = comdat any

@"??_R1A@?0A@EA@Ss@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUSs@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 2, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Ss@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@Os@@8" = comdat any

@"??_R1A@?0A@EA@Os@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUOs@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Os@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@A@3FA@Ios@@8" = comdat any

@"??_R1A@A@3FA@Ios@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUIos@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 0, i32 4, i32 80, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Os@@8" = comdat any

@"??_R2Os@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Os@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@A@3FA@Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Os@@8" = comdat any

@"??_R3Os@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Os@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Ss@@8" = comdat any

@"??_R2Ss@@8" = linkonce_odr constant [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Ss@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Os@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@A@3FA@Ios@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Ss@@8" = comdat any

@"??_R3Ss@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 3, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Ss@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Ss@@6B@" = comdat any

@"??_R4Ss@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 24, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUSs@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Ss@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Ss@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Os@@6B@" = comdat any

@"??_R4Os@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 16, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUOs@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Os@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Os@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

declare dso_local zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr, ptr)

