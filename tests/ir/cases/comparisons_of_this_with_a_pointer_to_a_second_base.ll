target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Singleton@Impl@@2PEAUIFace@@EA" = dso_local global ptr null, align 8

define dso_local zeroext i1 @"?eq@@YA_NPEBUI@@PEAUS@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = select i1 %t2, ptr null, ptr %t3
  %t5 = icmp eq ptr %t0, %t4
  ret i1 %t5
}

define dso_local zeroext i1 @"?ne@@YA_NPEAUS@@PEAUI@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = icmp eq ptr %t0, null
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = select i1 %t2, ptr null, ptr %t3
  %t5 = icmp ne ptr %t4, %t1
  ret i1 %t5
}

define dso_local zeroext i1 @"?le@@YA_NPEAUI@@PEAUS@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = select i1 %t2, ptr null, ptr %t3
  %t5 = icmp ule ptr %t0, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v45, align 8
  %t7 = load ptr, ptr %v44, align 8
  %t8 = icmp eq ptr %t6, null
  %t9 = getelementptr inbounds i8, ptr %t6, i64 16
  %t10 = select i1 %t8, ptr null, ptr %t9
  %t11 = icmp uge ptr %t10, %t7
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  ret i1 %t12
}

define dso_local zeroext i1 @"?through_virtual@@YA_NPEAUV@@PEAUX@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v48, align 8
  store ptr null, ptr %m0, align 8
  %t2 = icmp eq ptr %t1, null
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr %t8, ptr %m0, align 8
  br label %L2
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = icmp eq ptr %t0, %t9
  ret i1 %t10
}

define dso_local ptr @"?pick@@YAPEAUI@@_NPEAUS@@PEAU1@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v50 = alloca i8, align 1
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v50, align 1
  store ptr %a1, ptr %v51, align 8
  store ptr %a2, ptr %v52, align 8
  %t1 = load i8, ptr %v50, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v51, align 8
  %t4 = icmp eq ptr %t3, null
  %t5 = getelementptr inbounds i8, ptr %t3, i64 16
  %t6 = select i1 %t4, ptr null, ptr %t5
  br label %L3
L2:
  %t7 = load ptr, ptr %v52, align 8
  br label %L3
L3:
  %t8 = phi ptr [ %t6, %L1 ], [ %t7, %L2 ]
  ret ptr %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v59 = alloca [48 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  store ptr null, ptr %v56, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 1 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7I@@6B@", ptr %t3, align 8
  store ptr @"??_7S@@6BA@@@", ptr %t0, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7S@@6BI@@@", ptr %t4, align 8
  store ptr %t0, ptr %v57, align 8
  %t5 = load ptr, ptr %v57, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 24
  store ptr %v56, ptr %t6, align 8
  %t7 = load ptr, ptr %v57, align 8
  call void @"?set@S@@QEAAXXZ"(ptr %t7)
  store i32 0, ptr %v58, align 4
  %t8 = load ptr, ptr %v57, align 8
  %t9 = call zeroext i1 @"?same@S@@QEAA_NXZ"(ptr %t8)
  %t10 = xor i1 %t9, true
  br i1 %t10, label %L2, label %L1
L1:
  %t11 = load ptr, ptr %v57, align 8
  %t12 = call zeroext i1 @"?same2@S@@QEAA_NXZ"(ptr %t11)
  %t13 = xor i1 %t12, true
  br label %L2
L2:
  %t14 = phi i1 [ true, %L0 ], [ %t13, %L1 ]
  br i1 %t14, label %L4, label %L3
L3:
  %t15 = load ptr, ptr %v57, align 8
  %t16 = call zeroext i1 @"?differs@S@@QEAA_NXZ"(ptr %t15)
  br label %L4
L4:
  %t17 = phi i1 [ true, %L2 ], [ %t16, %L3 ]
  br i1 %t17, label %L5, label %L6
L5:
  %t18 = load i32, ptr %v58, align 4
  %t19 = or i32 %t18, 1
  store i32 %t19, ptr %v58, align 4
  br label %L6
L6:
  %t20 = load ptr, ptr %v57, align 8
  %t21 = load ptr, ptr %v57, align 8
  %t22 = icmp eq ptr %t21, null
  %t23 = getelementptr inbounds i8, ptr %t21, i64 16
  %t24 = select i1 %t22, ptr null, ptr %t23
  %t25 = call zeroext i1 @"?eq@@YA_NPEBUI@@PEAUS@@@Z"(ptr %t24, ptr %t20)
  %t26 = xor i1 %t25, true
  br i1 %t26, label %L8, label %L7
L7:
  %t27 = load ptr, ptr %v57, align 8
  %t28 = icmp eq ptr %t27, null
  %t29 = getelementptr inbounds i8, ptr %t27, i64 16
  %t30 = select i1 %t28, ptr null, ptr %t29
  %t31 = load ptr, ptr %v57, align 8
  %t32 = call zeroext i1 @"?ne@@YA_NPEAUS@@PEAUI@@@Z"(ptr %t31, ptr %t30)
  br label %L8
L8:
  %t33 = phi i1 [ true, %L6 ], [ %t32, %L7 ]
  br i1 %t33, label %L10, label %L9
L9:
  %t34 = load ptr, ptr %v57, align 8
  %t35 = load ptr, ptr %v57, align 8
  %t36 = icmp eq ptr %t35, null
  %t37 = getelementptr inbounds i8, ptr %t35, i64 16
  %t38 = select i1 %t36, ptr null, ptr %t37
  %t39 = call zeroext i1 @"?le@@YA_NPEAUI@@PEAUS@@@Z"(ptr %t38, ptr %t34)
  %t40 = xor i1 %t39, true
  br label %L10
L10:
  %t41 = phi i1 [ true, %L8 ], [ %t40, %L9 ]
  br i1 %t41, label %L11, label %L12
L11:
  %t42 = load i32, ptr %v58, align 4
  %t43 = or i32 %t42, 2
  store i32 %t43, ptr %v58, align 4
  br label %L12
L12:
  %t44 = call zeroext i1 @"?eq@@YA_NPEBUI@@PEAUS@@@Z"(ptr null, ptr null)
  %t45 = zext i1 %t44 to i32
  %t46 = zext i1 false to i32
  %t47 = icmp eq i32 %t45, %t46
  br i1 %t47, label %L14, label %L13
L13:
  %t48 = call zeroext i1 @"?ne@@YA_NPEAUS@@PEAUI@@@Z"(ptr null, ptr null)
  br label %L14
L14:
  %t49 = phi i1 [ true, %L12 ], [ %t48, %L13 ]
  br i1 %t49, label %L15, label %L16
L15:
  %t50 = load i32, ptr %v58, align 4
  %t51 = or i32 %t50, 4
  store i32 %t51, ptr %v58, align 4
  br label %L16
L16:
  %t52 = load ptr, ptr %v57, align 8
  %t53 = call ptr @"?pick@@YAPEAUI@@_NPEAUS@@PEAU1@@Z"(i1 zeroext true, ptr %t52, ptr null)
  %t54 = load ptr, ptr %v57, align 8
  %t55 = icmp eq ptr %t54, null
  %t56 = getelementptr inbounds i8, ptr %t54, i64 16
  %t57 = select i1 %t55, ptr null, ptr %t56
  %t58 = icmp ne ptr %t53, %t57
  br i1 %t58, label %L17, label %L18
L17:
  %t59 = load i32, ptr %v58, align 4
  %t60 = or i32 %t59, 8
  store i32 %t60, ptr %v58, align 4
  br label %L18
L18:
  %t61 = call ptr @"??0X@@QEAA@XZ"(ptr %v59, i32 1)
  store ptr null, ptr %m0, align 8
  %t62 = icmp eq ptr %v59, null
  br i1 %t62, label %L20, label %L19
L19:
  %t63 = getelementptr inbounds i8, ptr %v59, i64 16
  %t64 = load ptr, ptr %t63, align 8
  %t65 = getelementptr inbounds i8, ptr %t64, i64 4
  %t66 = load i32, ptr %t65, align 4
  %t67 = sext i32 %t66 to i64
  %t68 = getelementptr inbounds i8, ptr %t63, i64 %t67
  store ptr %t68, ptr %m0, align 8
  br label %L20
L20:
  %t69 = load ptr, ptr %m0, align 8
  %t70 = call zeroext i1 @"?through_virtual@@YA_NPEAUV@@PEAUX@@@Z"(ptr %t69, ptr %v59)
  %t71 = xor i1 %t70, true
  br i1 %t71, label %L21, label %L22
L21:
  %t72 = load i32, ptr %v58, align 4
  %t73 = or i32 %t72, 16
  store i32 %t73, ptr %v58, align 4
  br label %L22
L22:
  %t74 = load ptr, ptr %v57, align 8
  %t75 = icmp ne ptr %t74, null
  br i1 %t75, label %L23, label %L24
L23:
  %t76 = load ptr, ptr %t74, align 8
  %t77 = getelementptr inbounds ptr, ptr %t76, i64 0
  %t78 = load ptr, ptr %t77, align 8
  %t79 = call ptr %t78(ptr %t74, i32 1)
  br label %L24
L24:
  %t80 = load ptr, ptr %v56, align 8
  %t81 = icmp ne ptr %t80, null
  br i1 %t81, label %L25, label %L26
L25:
  %t82 = load i32, ptr %v58, align 4
  %t83 = or i32 %t82, 32
  store i32 %t83, ptr %v58, align 4
  br label %L26
L26:
  %t84 = call i32 @"?singleton@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 1111
  br i1 %t85, label %L27, label %L28
L27:
  %t86 = load i32, ptr %v58, align 4
  %t87 = or i32 %t86, 64
  store i32 %t87, ptr %v58, align 4
  br label %L28
L28:
  %t88 = load i32, ptr %v58, align 4
  %t89 = getelementptr inbounds i8, ptr %v59, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %v59)
  %t90 = getelementptr inbounds i8, ptr %v59, i64 32
  call void @"??1V@@UEAA@XZ"(ptr %t90)
  ret i32 %t88
}

define dso_local i32 @"?singleton@@YAHXZ"() {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 40)
  store ptr @"??_7Obj@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7IFace@@6B@", ptr %t1, align 8
  store ptr @"??_7Impl@@6BObj@@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7Impl@@6BIFace@@@", ptr %t2, align 8
  store ptr %t0, ptr %v76, align 8
  %t3 = load ptr, ptr %v76, align 8
  %t4 = icmp eq ptr %t3, null
  %t5 = getelementptr inbounds i8, ptr %t3, i64 24
  %t6 = select i1 %t4, ptr null, ptr %t5
  store ptr %t6, ptr @"?Singleton@Impl@@2PEAUIFace@@EA", align 8
  %t7 = load ptr, ptr @"?Singleton@Impl@@2PEAUIFace@@EA", align 8
  %t8 = load ptr, ptr %v76, align 8
  %t9 = icmp eq ptr %t8, null
  %t10 = getelementptr inbounds i8, ptr %t8, i64 24
  %t11 = select i1 %t9, ptr null, ptr %t10
  %t12 = icmp eq ptr %t7, %t11
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t14 = load ptr, ptr %v76, align 8
  %t15 = load ptr, ptr @"?Singleton@Impl@@2PEAUIFace@@EA", align 8
  %t16 = icmp eq ptr %t14, null
  %t17 = getelementptr inbounds i8, ptr %t14, i64 24
  %t18 = select i1 %t16, ptr null, ptr %t17
  %t19 = icmp ne ptr %t18, %t15
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi i32 [ 0, %L4 ], [ 10, %L5 ]
  %t21 = add nsw i32 %t13, %t20
  %t22 = load ptr, ptr %v76, align 8
  %t23 = icmp eq ptr %t22, null
  %t24 = getelementptr inbounds i8, ptr %t22, i64 24
  %t25 = select i1 %t23, ptr null, ptr %t24
  %t26 = load ptr, ptr @"?Singleton@Impl@@2PEAUIFace@@EA", align 8
  %t27 = icmp eq ptr %t25, %t26
  br i1 %t27, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t28 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t29 = add nsw i32 %t21, %t28
  %t30 = load ptr, ptr %v76, align 8
  %t31 = call zeroext i1 @"?mine@Impl@@QEAA_NXZ"(ptr %t30)
  br i1 %t31, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t32 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v77, align 4
  %t34 = load ptr, ptr %v76, align 8
  %t35 = icmp ne ptr %t34, null
  br i1 %t35, label %L13, label %L14
L13:
  %t36 = load ptr, ptr %t34, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 1
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call ptr %t38(ptr %t34, i32 1)
  br label %L14
L14:
  %t40 = load i32, ptr %v77, align 4
  ret i32 %t40
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8X@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_7V@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  br label %L2
L2:
  store ptr @"??_7A@@6B@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = sext i32 1 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 16
  %t6 = call ptr @"??0W@@QEAA@XZ"(ptr %t5, i32 0)
  store ptr @"??_7X@@6BA@@@", ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 16
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7X@@6BW@@@", ptr %t12, align 8
  ret ptr %this
}

$"??0X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8W@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7V@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7W@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 4, ptr %t7, align 4
  ret ptr %this
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?set@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t0, null
  %t5 = getelementptr inbounds i8, ptr %t0, i64 16
  %t6 = select i1 %t4, ptr null, ptr %t5
  store ptr %t6, ptr %t3, align 8
  ret void
}

$"?set@S@@QEAAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?same@S@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = getelementptr inbounds i8, ptr %t4, i64 16
  %t7 = select i1 %t5, ptr null, ptr %t6
  %t8 = icmp eq ptr %t3, %t7
  ret i1 %t8
}

$"?same@S@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?same2@S@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp eq ptr %t0, null
  %t6 = getelementptr inbounds i8, ptr %t0, i64 16
  %t7 = select i1 %t5, ptr null, ptr %t6
  %t8 = icmp eq ptr %t7, %t4
  ret i1 %t8
}

$"?same2@S@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?differs@S@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = getelementptr inbounds i8, ptr %t4, i64 16
  %t7 = select i1 %t5, ptr null, ptr %t6
  %t8 = icmp ne ptr %t3, %t7
  ret i1 %t8
}

$"?differs@S@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1V@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V@@UEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?mine@Impl@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr @"?Singleton@Impl@@2PEAUIFace@@EA", align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 24
  %t4 = select i1 %t2, ptr null, ptr %t3
  %t5 = icmp eq ptr %t0, %t4
  ret i1 %t5
}

$"?mine@Impl@@QEAA_NXZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@I@@UEAAXXZ"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7S@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GS@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@@6BA@@@" = comdat any

@"??_7S@@6BI@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@I@@UEAAXXZ"], comdat, align 8

$"??_7S@@6BI@@@" = comdat any

@"??_7Obj@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@Obj@@UEAAXXZ"], comdat, align 8

$"??_7Obj@@6B@" = comdat any

@"??_7IFace@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@IFace@@UEAAXXZ"], comdat, align 8

$"??_7IFace@@6B@" = comdat any

@"??_7Impl@@6BObj@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?g@Obj@@UEAAXXZ", ptr @"??_GImpl@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Impl@@6BObj@@@" = comdat any

@"??_7Impl@@6BIFace@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@IFace@@UEAAXXZ"], comdat, align 8

$"??_7Impl@@6BIFace@@@" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GV@@UEAAPEAXI@Z"], comdat, align 8

$"??_7V@@6B@" = comdat any

@"??_7X@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GX@@UEAAPEAXI@Z"], comdat, align 8

$"??_7X@@6BA@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EX@@WCA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -32
  %t1 = tail call ptr @"??_GX@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EX@@WCA@EAAPEAXI@Z" = comdat any

@"??_7X@@6BW@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EX@@WCA@EAAPEAXI@Z"], comdat, align 8

$"??_7X@@6BW@@@" = comdat any

@"??_7W@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GW@@UEAAPEAXI@Z"], comdat, align 8

$"??_7W@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1S@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GImpl@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Impl@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 40)
  br label %L2
L2:
  ret ptr %this
}

$"??_GImpl@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GV@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1V@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GV@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GX@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  call void @"??1V@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GX@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GW@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1V@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GW@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?f@I@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?f@I@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@Obj@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?g@Obj@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?f@IFace@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?f@IFace@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1S@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7S@@6BA@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7S@@6BI@@@", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = icmp eq ptr %t11, null
  %t13 = getelementptr inbounds i8, ptr %t11, i64 16
  %t14 = select i1 %t12, ptr null, ptr %t13
  %t15 = icmp eq ptr %t10, %t14
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L4, label %L5
L4:
  call void @llvm.debugtrap()
  br label %L5
L5:
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 24
  %t19 = load ptr, ptr %t18, align 8
  store ptr null, ptr %t19, align 8
  br label %L3
L3:
  br label %L1
L1:
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t20)
  ret void
}

$"??1S@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Impl@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Impl@@6BObj@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7Impl@@6BIFace@@@", ptr %t1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  ret void
}

$"??1Impl@@UEAA@XZ" = comdat any

declare void @llvm.debugtrap()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8X@@7B@" = comdat any

@"??_8X@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 16], comdat, align 4

$"??_8W@@7B@" = comdat any

@"??_8W@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

