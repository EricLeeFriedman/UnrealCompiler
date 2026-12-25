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
  %t37 = icmp eq i32 8, 0
  %t38 = add i32 8, 16
  %t39 = select i1 %t37, i32 0, i32 %t38
  %t40 = sext i32 %t39 to i64
  %t41 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t40
  %t42 = load i16, ptr %t41, align 2
  %t43 = sext i16 %t42 to i32
  %t44 = add nsw i32 %t36, %t43
  store i32 %t44, ptr %v33, align 4
  %t45 = load i32, ptr %v33, align 4
  %t46 = mul nsw i32 %t45, 10
  %t47 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?u@B2@@QEBAHXZ", 0
  %t48 = extractvalue { ptr, i32 } %t47, 0
  %t49 = extractvalue { ptr, i32 } %t47, 1
  %t50 = add i32 %t49, 16
  %t51 = insertvalue { ptr, i32 } %t47, i32 %t50, 1
  %t52 = icmp eq ptr %t48, null
  %t53 = select i1 %t52, { ptr, i32 } zeroinitializer, { ptr, i32 } %t51
  %t54 = extractvalue { ptr, i32 } %t53, 0
  %t55 = extractvalue { ptr, i32 } %t53, 1
  %t56 = sext i32 %t55 to i64
  %t57 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t56
  %t58 = call i32 %t54(ptr %t57)
  %t59 = add nsw i32 %t46, %t58
  store i32 %t59, ptr %v33, align 4
  %t60 = insertvalue { ptr, i32 } zeroinitializer, ptr @"??_9B2@@$BA@AA", 0
  %t61 = extractvalue { ptr, i32 } %t60, 0
  %t62 = extractvalue { ptr, i32 } %t60, 1
  %t63 = add i32 %t62, 16
  %t64 = insertvalue { ptr, i32 } %t60, i32 %t63, 1
  %t65 = icmp eq ptr %t61, null
  %t66 = select i1 %t65, { ptr, i32 } zeroinitializer, { ptr, i32 } %t64
  store { ptr, i32 } %t66, ptr %v34, align 8
  %t67 = load i32, ptr %v33, align 4
  %t68 = mul nsw i32 %t67, 2
  %t69 = load { ptr, i32 }, ptr %v34, align 8
  %t70 = extractvalue { ptr, i32 } %t69, 0
  %t71 = extractvalue { ptr, i32 } %t69, 1
  %t72 = sext i32 %t71 to i64
  %t73 = getelementptr inbounds i8, ptr @"?d0@@3UD@@B", i64 %t72
  %t74 = call i32 %t70(ptr %t73)
  %t75 = srem i32 %t74, 100
  %t76 = add nsw i32 %t68, %t75
  %t77 = icmp eq i32 0, 0
  %t78 = zext i1 %t77 to i32
  %t79 = add nsw i32 %t76, %t78
  store i32 %t79, ptr %v33, align 4
  %t80 = load i32, ptr %v33, align 4
  ret i32 %t80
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

