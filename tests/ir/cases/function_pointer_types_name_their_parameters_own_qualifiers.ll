target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Native@@YAHPEAUU@@QEAX@Z"(ptr %a0, ptr %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?Twice@@YAHQEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?Reg@@YAHPEBDP6AHPEAUU@@QEAX@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v29 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v26, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 3, %L1 ], [ 0, %L2 ]
  store i32 %t2, ptr %v29, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = call i32 %t3(ptr %v29, ptr %v29)
  ret i32 %t4
}

define dso_local i32 @"?Reg2@@YAHP6AHQEBHH@ZP6AHPEAUU@@QEAX@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  store i32 4, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 5, ptr %v34, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 %t0(ptr %v33, i32 2)
  %t2 = load ptr, ptr %v31, align 8
  %t3 = call i32 %t2(ptr %v34, ptr null)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?Inline@@YAHP6AHQEADH@Z@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v39 = alloca i8, align 1
  store ptr %a0, ptr %v37, align 8
  store i8 97, ptr %v39, align 1
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 %t0(ptr %v39, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?Chars@@YAHQEADH@Z"(ptr %a0, i32 %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load i32, ptr %v41, align 4
  %t3 = sext i8 %t1 to i32
  %t4 = add nsw i32 %t3, %t2
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Reg@@YAHPEBDP6AHPEAUU@@QEAX@Z@Z"(ptr @.str.0, ptr @"?Native@@YAHPEAUU@@QEAX@Z")
  %t1 = call i32 @"?Reg2@@YAHP6AHQEBHH@ZP6AHPEAUU@@QEAX@Z@Z"(ptr @"?Twice@@YAHQEBHH@Z", ptr @"?Native@@YAHPEAUU@@QEAX@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?Inline@@YAHP6AHQEADH@Z@Z"(ptr @"?Chars@@YAHQEADH@Z")
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

