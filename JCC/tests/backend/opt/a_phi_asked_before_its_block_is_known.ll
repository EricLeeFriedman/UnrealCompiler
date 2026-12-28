; A function that returns at once for some calls (cg_early.cpp) counts the ways into its blocks before the block of a phi is
; known. Once "same" is in "find", one of the branches it passes there asks a phi that a known branch goes to: this
; stopped the compiler (SDL's SDL_wcsnstr).

target triple = "x86_64-pc-windows-msvc"

@"calls" = dso_local global i32 0, align 4

@"text" = internal constant [6 x i16] [i16 97, i16 98, i16 99, i16 98, i16 100, i16 0], align 2

@"part" = internal constant [3 x i16] [i16 98, i16 100, i16 0], align 2

@"none" = internal constant [1 x i16] [i16 0], align 2

define dso_local ptr @"find"(ptr %a0, ptr %a1, i64 %a2) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i64, align 8
  %v23 = alloca i64, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  store i64 %a2, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i64 @"length"(ptr %t0)
  store i64 %t1, ptr %v23, align 8
  %t2 = load i64, ptr %v23, align 8
  %t3 = sext i32 0 to i64
  %t4 = icmp eq i64 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v19, align 8
  ret ptr %t5
L2:
  br label %L3
L3:
  %t6 = load i64, ptr %v21, align 8
  %t7 = load i64, ptr %v23, align 8
  %t8 = icmp uge i64 %t6, %t7
  br i1 %t8, label %L6, label %L7
L6:
  %t9 = load ptr, ptr %v19, align 8
  %t10 = load i16, ptr %t9, align 2
  %t11 = icmp ne i16 %t10, 0
  br label %L7
L7:
  %t12 = phi i1 [ false, %L3 ], [ %t11, %L6 ]
  br i1 %t12, label %L4, label %L5
L4:
  %t13 = load i64, ptr %v21, align 8
  %t14 = load i64, ptr %v23, align 8
  %t15 = icmp uge i64 %t13, %t14
  br i1 %t15, label %L8, label %L9
L8:
  %t16 = load i64, ptr %v23, align 8
  %t17 = load ptr, ptr %v20, align 8
  %t18 = load ptr, ptr %v19, align 8
  %t19 = call i32 @"same"(ptr %t18, ptr %t17, i64 %t16)
  %t20 = icmp ne i32 %t19, 0
  br label %L9
L9:
  %t21 = phi i1 [ false, %L4 ], [ %t20, %L8 ]
  br i1 %t21, label %L10, label %L11
L10:
  %t22 = load ptr, ptr %v19, align 8
  ret ptr %t22
L11:
  %t23 = load ptr, ptr %v19, align 8
  %t24 = mul i64 1, 2
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  store ptr %t25, ptr %v19, align 8
  %t26 = load i64, ptr %v21, align 8
  %t27 = add i64 %t26, -1
  store i64 %t27, ptr %v21, align 8
  br label %L3
L5:
  ret ptr null
}

define dso_local i32 @"run"() {
L0:
  %t0 = sext i32 5 to i64
  %t1 = call ptr @"find"(ptr @"text", ptr @"part", i64 %t0)
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"text" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = sdiv exact i64 %t4, 2
  %t6 = trunc i64 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = sext i32 5 to i64
  %t9 = call ptr @"find"(ptr @"text", ptr @"none", i64 %t8)
  %t10 = icmp eq ptr %t9, @"text"
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 4 to i64
  %t14 = call ptr @"find"(ptr @"text", ptr @"part", i64 %t13)
  %t15 = icmp eq ptr %t14, null
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 2, %t16
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define internal i64 @"length"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  %v18 = alloca i64, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v18, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v16, align 8
  %t2 = mul i64 1, 2
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %v16, align 8
  %t4 = load i16, ptr %t1, align 2
  %t5 = icmp ne i16 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i64, ptr %v18, align 8
  %t7 = add i64 %t6, 1
  store i64 %t7, ptr %v18, align 8
  br label %L1
L3:
  %t8 = load i64, ptr %v18, align 8
  ret i64 %t8
}

define internal i32 @"same"(ptr %a0, ptr %a1, i64 %a2) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca i64, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  store i64 %a2, ptr %v14, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = icmp ne i16 %t1, 0
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = icmp ne i16 %t4, 0
  br label %L5
L5:
  %t6 = phi i1 [ false, %L1 ], [ %t5, %L4 ]
  br i1 %t6, label %L6, label %L7
L6:
  %t7 = load i64, ptr %v14, align 8
  %t8 = icmp ne i64 %t7, 0
  br label %L7
L7:
  %t9 = phi i1 [ false, %L5 ], [ %t8, %L6 ]
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load ptr, ptr %v12, align 8
  %t11 = load i16, ptr %t10, align 2
  %t12 = load ptr, ptr %v13, align 8
  %t13 = load i16, ptr %t12, align 2
  %t14 = sext i16 %t11 to i32
  %t15 = sext i16 %t13 to i32
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L8, label %L9
L8:
  br label %L3
L9:
  %t17 = load ptr, ptr %v12, align 8
  %t18 = mul i64 1, 2
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  store ptr %t19, ptr %v12, align 8
  %t20 = load ptr, ptr %v13, align 8
  %t21 = mul i64 1, 2
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  store ptr %t22, ptr %v13, align 8
  %t23 = load i64, ptr %v14, align 8
  %t24 = add i64 %t23, -1
  store i64 %t24, ptr %v14, align 8
  br label %L1
L3:
  %t25 = load i64, ptr %v14, align 8
  %t26 = sext i32 0 to i64
  %t27 = icmp eq i64 %t25, %t26
  br i1 %t27, label %L11, label %L10
L10:
  %t28 = load ptr, ptr %v12, align 8
  %t29 = load i16, ptr %t28, align 2
  %t30 = load ptr, ptr %v13, align 8
  %t31 = load i16, ptr %t30, align 2
  %t32 = sext i16 %t29 to i32
  %t33 = sext i16 %t31 to i32
  %t34 = icmp eq i32 %t32, %t33
  br label %L11
L11:
  %t35 = phi i1 [ true, %L3 ], [ %t34, %L10 ]
  %t36 = zext i1 %t35 to i32
  ret i32 %t36
}

define i32 @main() {
  %r = call i32 @run()
  %wrong = icmp ne i32 %r, 33
  %code = zext i1 %wrong to i32
  ret i32 %code
}
