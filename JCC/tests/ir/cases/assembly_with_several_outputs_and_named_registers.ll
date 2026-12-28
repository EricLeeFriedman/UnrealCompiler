target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v12, align 4
  store i32 0, ptr %v13, align 4
  store i32 0, ptr %v14, align 4
  store i32 0, ptr %v15, align 4
  %t0 = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %rbx,${1:q}\0A  cpuid\0A  xchgq  %rbx,${1:q}", "={ax},=r,={cx},={dx},0,2,~{dirflag},~{fpsr},~{flags}"(i32 0, i32 0)
  %t1 = extractvalue { i32, i32, i32, i32 } %t0, 0
  store i32 %t1, ptr %v12, align 4
  %t2 = extractvalue { i32, i32, i32, i32 } %t0, 1
  store i32 %t2, ptr %v13, align 4
  %t3 = extractvalue { i32, i32, i32, i32 } %t0, 2
  store i32 %t3, ptr %v14, align 4
  %t4 = extractvalue { i32, i32, i32, i32 } %t0, 3
  store i32 %t4, ptr %v15, align 4
  store i32 5, ptr %v16, align 4
  store i32 7, ptr %v17, align 4
  %t5 = load i32, ptr %v16, align 4
  %t6 = load i32, ptr %v17, align 4
  %t7 = call i32 asm sideeffect "addl $1, $0", "=r,r,0,~{dirflag},~{fpsr},~{flags}"(i32 %t6, i32 %t5)
  store i32 %t7, ptr %v16, align 4
  %t8 = load i32, ptr %v12, align 4
  %t9 = icmp ugt i32 %t8, 0
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = load i32, ptr %v13, align 4
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr %v16, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

