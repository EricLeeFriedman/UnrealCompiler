target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

@"?g@@3PEQM@@HEQ1@" = internal global [4 x i8] c"\0C\00\00\00", align 4

@"?gf@@3P8M@@EBAHXZEQ1@" = internal global <{ ptr }> <{ ptr @"?get@M@@QEBAHXZ" }>, align 8

@"?gv@@3P8M@@EBAHXZEQ1@" = internal global <{ ptr }> <{ ptr @"??_9M@@$BA@AA" }>, align 8

@"?gp@@3UMP@@A" = internal global <{ [8 x i8], ptr }> <{ [8 x i8] c"\0C\00\00\00\00\00\00\00", ptr @"?get@M@@QEBAHXZ" }>, align 8

@"?tp@@3QBUMP@@B" = internal constant <{ [8 x i8], ptr, [24 x i8], ptr }> <{ [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @"?get@M@@QEBAHXZ", [24 x i8] c"\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\0C\00\00\00\00\00\00\00", ptr @"??_9M@@$BA@AA" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fb@B1@@QEBAHXZ", 0
  %t1 = extractvalue { ptr, i32 } %t0, 0
  %t2 = extractvalue { ptr, i32 } %t0, 1
  %t3 = add i32 %t2, 4
  %t4 = insertvalue { ptr, i32 } %t0, i32 %t3, 1
  %t5 = icmp eq ptr %t1, null
  %t6 = select i1 %t5, { ptr, i32 } zeroinitializer, { ptr, i32 } %t4
  store { ptr, i32 } %t6, ptr @"?gmi@@3P8MI@@EBAHXZEQ1@", align 8
  ret void
}

@"?gmi@@3P8MI@@EBAHXZEQ1@" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [16 x i8], align 8
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 4
  store ptr @"??_7M@@6B@", ptr %v48, align 8
  %t0 = getelementptr inbounds i8, ptr %v48, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v48, i64 12
  store i32 4, ptr %t1, align 4
  store ptr @"??_7M@@6B@", ptr %v49, align 8
  store ptr @"??_7D@@6B@", ptr %v49, align 8
  %t2 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 12
  store i32 6, ptr %t3, align 4
  %t4 = load i32, ptr @"?g@@3PEQM@@HEQ1@", align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v48, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  call void @"?put@@YAXH@Z"(i32 %t7)
  %t8 = load ptr, ptr @"?gf@@3P8M@@EBAHXZEQ1@", align 8
  %t9 = call i32 %t8(ptr %v48)
  call void @"?put@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr @"?gv@@3P8M@@EBAHXZEQ1@", align 8
  %t11 = call i32 %t10(ptr %v48)
  call void @"?put@@YAXH@Z"(i32 %t11)
  %t12 = load ptr, ptr @"?gv@@3P8M@@EBAHXZEQ1@", align 8
  %t13 = call i32 %t12(ptr %v49)
  call void @"?put@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr @"?gp@@3UMP@@A", align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %v48, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  call void @"?put@@YAXH@Z"(i32 %t17)
  %t18 = getelementptr inbounds i8, ptr @"?gp@@3UMP@@A", i64 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call i32 %t19(ptr %v48)
  call void @"?put@@YAXH@Z"(i32 %t20)
  store i32 0, ptr %v50, align 4
  br label %L1
L1:
  %t21 = load i32, ptr %v50, align 4
  %t22 = icmp slt i32 %t21, 3
  br i1 %t22, label %L2, label %L4
L2:
  %t23 = load i32, ptr %v50, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 16
  %t26 = getelementptr inbounds i8, ptr @"?tp@@3QBUMP@@B", i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = icmp ne i32 %t27, -1
  br i1 %t28, label %L5, label %L6
L5:
  %t29 = load i32, ptr %v50, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = mul i64 %t30, 16
  %t32 = getelementptr inbounds i8, ptr @"?tp@@3QBUMP@@B", i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %v48, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  br label %L7
L6:
  %t37 = sub nsw i32 0, 1
  br label %L7
L7:
  %t38 = phi i32 [ %t36, %L5 ], [ %t37, %L6 ]
  call void @"?put@@YAXH@Z"(i32 %t38)
  %t39 = load i32, ptr %v50, align 4
  %t40 = sext i32 %t39 to i64
  %t41 = mul i64 %t40, 16
  %t42 = getelementptr inbounds i8, ptr @"?tp@@3QBUMP@@B", i64 %t41
  %t43 = getelementptr inbounds i8, ptr %t42, i64 8
  %t44 = load ptr, ptr %t43, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L8, label %L9
L8:
  %t46 = load i32, ptr %v50, align 4
  %t47 = sext i32 %t46 to i64
  %t48 = mul i64 %t47, 16
  %t49 = getelementptr inbounds i8, ptr @"?tp@@3QBUMP@@B", i64 %t48
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call i32 %t51(ptr %v49)
  br label %L10
L9:
  %t53 = sub nsw i32 0, 1
  br label %L10
L10:
  %t54 = phi i32 [ %t52, %L8 ], [ %t53, %L9 ]
  call void @"?put@@YAXH@Z"(i32 %t54)
  br label %L3
L3:
  %t55 = load i32, ptr %v50, align 4
  %t56 = add nsw i32 %t55, 1
  store i32 %t56, ptr %v50, align 4
  br label %L1
L4:
  %t57 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 7, ptr %v51, align 4
  %t58 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 8, ptr %t58, align 4
  %t59 = load { ptr, i32 }, ptr @"?gmi@@3P8MI@@EBAHXZEQ1@", align 8
  %t60 = extractvalue { ptr, i32 } %t59, 0
  %t61 = extractvalue { ptr, i32 } %t59, 1
  %t62 = sext i32 %t61 to i64
  %t63 = getelementptr inbounds i8, ptr %v51, i64 %t62
  %t64 = call i32 %t60(ptr %t63)
  call void @"?put@@YAXH@Z"(i32 %t64)
  store ptr @"??_9M@@$BA@AA", ptr @"?gf@@3P8M@@EBAHXZEQ1@", align 8
  %t65 = load ptr, ptr @"?gf@@3P8M@@EBAHXZEQ1@", align 8
  %t66 = call i32 %t65(ptr %v49)
  call void @"?put@@YAXH@Z"(i32 %t66)
  %t67 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t67
}

define linkonce_odr dso_local i32 @"?get@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@M@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fb@B1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?fb@B1@@QEBAHXZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

@"??_7M@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@M@@UEBAHXZ"], comdat, align 8

$"??_7M@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?v@M@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t2, %t5
  ret i32 %t6
}

$"?v@M@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?v@D@@UEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_9M@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9M@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

