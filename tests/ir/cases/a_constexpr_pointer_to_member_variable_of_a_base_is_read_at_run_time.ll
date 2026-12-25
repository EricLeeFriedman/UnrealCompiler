target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?d0@@3UD@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7D@@6BB1@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BB2@@@", [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?d1@@3UD@@A" = internal global <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7D@@6BB1@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BB2@@@", [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca { ptr, i32 }, align 8
  %t0 = extractvalue { ptr, i32 } { ptr @"??_9D@@$BA@AA", i32 16 }, 0
  %t1 = extractvalue { ptr, i32 } { ptr @"??_9D@@$BA@AA", i32 16 }, 1
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t2
  %t4 = call i32 %t0(ptr %t3)
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v33, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = insertvalue { ptr, i32 } zeroinitializer, ptr @"??_9B2@@$BA@AA", 0
  %t8 = extractvalue { ptr, i32 } %t7, 0
  %t9 = extractvalue { ptr, i32 } %t7, 1
  %t10 = add i32 %t9, 16
  %t11 = insertvalue { ptr, i32 } %t7, i32 %t10, 1
  %t12 = icmp eq ptr %t8, null
  %t13 = select i1 %t12, { ptr, i32 } zeroinitializer, { ptr, i32 } %t11
  %t14 = extractvalue { ptr, i32 } %t13, 0
  %t15 = extractvalue { ptr, i32 } %t13, 1
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t16
  %t18 = call i32 %t14(ptr %t17)
  %t19 = add nsw i32 %t6, %t18
  store i32 %t19, ptr %v33, align 4
  %t20 = load i32, ptr %v33, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?u@B2@@QEBAHXZ", 0
  %t23 = extractvalue { ptr, i32 } %t22, 0
  %t24 = extractvalue { ptr, i32 } %t22, 1
  %t25 = add i32 %t24, 16
  %t26 = insertvalue { ptr, i32 } %t22, i32 %t25, 1
  %t27 = icmp eq ptr %t23, null
  %t28 = select i1 %t27, { ptr, i32 } zeroinitializer, { ptr, i32 } %t26
  %t29 = extractvalue { ptr, i32 } %t28, 0
  %t30 = extractvalue { ptr, i32 } %t28, 1
  %t31 = sext i32 %t30 to i64
  %t32 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t31
  %t33 = call i32 %t29(ptr %t32)
  %t34 = add nsw i32 %t21, %t33
  store i32 %t34, ptr %v33, align 4
  %t35 = load i32, ptr %v33, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = sext i32 24 to i64
  %t38 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t37
  %t39 = load i16, ptr %t38, align 2
  %t40 = sext i16 %t39 to i32
  %t41 = add nsw i32 %t36, %t40
  store i32 %t41, ptr %v33, align 4
  %t42 = load i32, ptr %v33, align 4
  %t43 = mul nsw i32 %t42, 10
  %t44 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?u@B2@@QEBAHXZ", 0
  %t45 = extractvalue { ptr, i32 } %t44, 0
  %t46 = extractvalue { ptr, i32 } %t44, 1
  %t47 = add i32 %t46, 16
  %t48 = insertvalue { ptr, i32 } %t44, i32 %t47, 1
  %t49 = icmp eq ptr %t45, null
  %t50 = select i1 %t49, { ptr, i32 } zeroinitializer, { ptr, i32 } %t48
  %t51 = extractvalue { ptr, i32 } %t50, 0
  %t52 = extractvalue { ptr, i32 } %t50, 1
  %t53 = sext i32 %t52 to i64
  %t54 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t53
  %t55 = call i32 %t51(ptr %t54)
  %t56 = add nsw i32 %t43, %t55
  store i32 %t56, ptr %v33, align 4
  %t57 = insertvalue { ptr, i32 } zeroinitializer, ptr @"??_9B2@@$BA@AA", 0
  %t58 = extractvalue { ptr, i32 } %t57, 0
  %t59 = extractvalue { ptr, i32 } %t57, 1
  %t60 = add i32 %t59, 16
  %t61 = insertvalue { ptr, i32 } %t57, i32 %t60, 1
  %t62 = icmp eq ptr %t58, null
  %t63 = select i1 %t62, { ptr, i32 } zeroinitializer, { ptr, i32 } %t61
  store { ptr, i32 } %t63, ptr %v34, align 8
  %t64 = load i32, ptr %v33, align 4
  %t65 = mul nsw i32 %t64, 2
  %t66 = load { ptr, i32 }, ptr %v34, align 8
  %t67 = extractvalue { ptr, i32 } %t66, 0
  %t68 = extractvalue { ptr, i32 } %t66, 1
  %t69 = sext i32 %t68 to i64
  %t70 = getelementptr inbounds i8, ptr @"?d0@@3UD@@B", i64 %t69
  %t71 = call i32 %t67(ptr %t70)
  %t72 = srem i32 %t71, 100
  %t73 = add nsw i32 %t65, %t72
  %t74 = icmp eq i32 0, 0
  %t75 = zext i1 %t74 to i32
  %t76 = add nsw i32 %t73, %t75
  store i32 %t76, ptr %v33, align 4
  %t77 = load i32, ptr %v33, align 4
  ret i32 %t77
}

define linkonce_odr dso_local i32 @"?u@B2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i16, ptr %t1, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 3
  ret i32 %t4
}

$"?u@B2@@QEBAHXZ" = comdat any

@"??_7D@@6BB1@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@B1@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BB1@@@" = comdat any

@"??_7D@@6BB2@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BB2@@@" = comdat any

define linkonce_odr dso_local i32 @"?v@B1@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?v@B1@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i16, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = sext i16 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  ret i32 %t9
}

$"?w@D@@UEBAHXZ" = comdat any

$"??_9D@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9D@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9B2@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9B2@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

