target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call i32 @"??$run@M$0A@@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBU?$assign_op@MM@@@Z"(ptr %v53, ptr %v54, ptr %m0)
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  store i32 3, ptr %m1, align 4
  %t2 = call i32 @"??$run@M$0A@H@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBH@Z"(ptr %v53, ptr %v54, ptr %m1)
  %t3 = icmp eq i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t5 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$run@M$0A@@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBU?$assign_op@MM@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  store ptr %a2, ptr %v34, align 8
  ret i32 1
}

$"??$run@M$0A@@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBU?$assign_op@MM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$run@M$0A@H@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  store ptr %a2, ptr %v42, align 8
  ret i32 2
}

$"??$run@M$0A@H@?$Assignment@UDst@@USrc@@@@SAHAEAU?$SparseMatrix@M$0A@H@@AEBUSrc@@AEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

