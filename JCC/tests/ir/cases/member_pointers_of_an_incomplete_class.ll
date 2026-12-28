target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca { ptr, i32, i32, i32 }, align 8
  %v15 = alloca { i32, i32, i32 }, align 4
  %v17 = alloca { ptr, i32, i32, i32 }, align 8
  %v18 = alloca { i32, i32, i32 }, align 4
  %v19 = alloca i32, align 4
  store { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, ptr %v14, align 8
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %v15, align 4
  %t0 = load { ptr, i32, i32, i32 }, ptr %v14, align 8
  store { ptr, i32, i32, i32 } %t0, ptr %v17, align 8
  %t1 = load { i32, i32, i32 }, ptr %v15, align 4
  store { i32, i32, i32 } %t1, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  %t2 = load { ptr, i32, i32, i32 }, ptr %v14, align 8
  %t3 = extractvalue { ptr, i32, i32, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t5 = icmp eq ptr %t3, %t4
  %t6 = icmp eq ptr %t3, null
  %t7 = extractvalue { ptr, i32, i32, i32 } %t2, 1
  %t8 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t9 = icmp eq i32 %t7, %t8
  %t10 = extractvalue { ptr, i32, i32, i32 } %t2, 2
  %t11 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t12 = icmp eq i32 %t10, %t11
  %t13 = and i1 %t9, %t12
  %t14 = extractvalue { ptr, i32, i32, i32 } %t2, 3
  %t15 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t16 = icmp eq i32 %t14, %t15
  %t17 = and i1 %t13, %t16
  %t18 = or i1 %t6, %t17
  %t19 = and i1 %t5, %t18
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = load i32, ptr %v19, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v19, align 4
  br label %L2
L2:
  %t22 = load { i32, i32, i32 }, ptr %v15, align 4
  %t23 = extractvalue { i32, i32, i32 } %t22, 0
  %t24 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t25 = icmp eq i32 %t23, %t24
  %t26 = extractvalue { i32, i32, i32 } %t22, 1
  %t27 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t28 = icmp eq i32 %t26, %t27
  %t29 = and i1 %t25, %t28
  %t30 = extractvalue { i32, i32, i32 } %t22, 2
  %t31 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t32 = icmp eq i32 %t30, %t31
  %t33 = and i1 %t29, %t32
  br i1 %t33, label %L3, label %L4
L3:
  %t34 = load i32, ptr %v19, align 4
  %t35 = add nsw i32 %t34, 2
  store i32 %t35, ptr %v19, align 4
  br label %L4
L4:
  %t36 = load { ptr, i32, i32, i32 }, ptr %v17, align 8
  %t37 = extractvalue { ptr, i32, i32, i32 } %t36, 0
  %t38 = icmp ne ptr %t37, null
  %t39 = xor i1 %t38, true
  br i1 %t39, label %L5, label %L6
L5:
  %t40 = load i32, ptr %v19, align 4
  %t41 = add nsw i32 %t40, 4
  store i32 %t41, ptr %v19, align 4
  br label %L6
L6:
  %t42 = load { i32, i32, i32 }, ptr %v18, align 4
  %t43 = extractvalue { i32, i32, i32 } %t42, 2
  %t44 = icmp ne i32 %t43, -1
  br i1 %t44, label %L7, label %L8
L7:
  %t45 = load i32, ptr %v19, align 4
  %t46 = add nsw i32 %t45, 100
  store i32 %t46, ptr %v19, align 4
  br label %L8
L8:
  %t47 = load { ptr, i32, i32, i32 }, ptr %v14, align 8
  %t48 = load { ptr, i32, i32, i32 }, ptr %v17, align 8
  %t49 = extractvalue { ptr, i32, i32, i32 } %t47, 0
  %t50 = extractvalue { ptr, i32, i32, i32 } %t48, 0
  %t51 = icmp eq ptr %t49, %t50
  %t52 = icmp eq ptr %t49, null
  %t53 = extractvalue { ptr, i32, i32, i32 } %t47, 1
  %t54 = extractvalue { ptr, i32, i32, i32 } %t48, 1
  %t55 = icmp eq i32 %t53, %t54
  %t56 = extractvalue { ptr, i32, i32, i32 } %t47, 2
  %t57 = extractvalue { ptr, i32, i32, i32 } %t48, 2
  %t58 = icmp eq i32 %t56, %t57
  %t59 = and i1 %t55, %t58
  %t60 = extractvalue { ptr, i32, i32, i32 } %t47, 3
  %t61 = extractvalue { ptr, i32, i32, i32 } %t48, 3
  %t62 = icmp eq i32 %t60, %t61
  %t63 = and i1 %t59, %t62
  %t64 = or i1 %t52, %t63
  %t65 = and i1 %t51, %t64
  br i1 %t65, label %L9, label %L10
L9:
  %t66 = load i32, ptr %v19, align 4
  %t67 = add nsw i32 %t66, 8
  store i32 %t67, ptr %v19, align 4
  br label %L10
L10:
  %t68 = load { i32, i32, i32 }, ptr %v15, align 4
  %t69 = load { i32, i32, i32 }, ptr %v18, align 4
  %t70 = extractvalue { i32, i32, i32 } %t68, 0
  %t71 = extractvalue { i32, i32, i32 } %t69, 0
  %t72 = icmp eq i32 %t70, %t71
  %t73 = extractvalue { i32, i32, i32 } %t68, 1
  %t74 = extractvalue { i32, i32, i32 } %t69, 1
  %t75 = icmp eq i32 %t73, %t74
  %t76 = and i1 %t72, %t75
  %t77 = extractvalue { i32, i32, i32 } %t68, 2
  %t78 = extractvalue { i32, i32, i32 } %t69, 2
  %t79 = icmp eq i32 %t77, %t78
  %t80 = and i1 %t76, %t79
  %t81 = xor i1 %t80, true
  br i1 %t81, label %L11, label %L12
L11:
  %t82 = load i32, ptr %v19, align 4
  %t83 = add nsw i32 %t82, 200
  store i32 %t83, ptr %v19, align 4
  br label %L12
L12:
  %t84 = load i32, ptr %v19, align 4
  ret i32 %t84
}

