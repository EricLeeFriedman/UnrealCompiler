target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 1, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 2, ptr %v43, align 4
  %t0 = call zeroext i1 @"??$same@$$CBUUScriptStruct@@@?$Weak@UUStruct@@@@QEBA_NAEBU?$Weak@$$CBUUScriptStruct@@@@@Z"(ptr %v42, ptr %v43)
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  store i32 %t2, ptr %v44, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v44, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v44, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v44, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v44, align 4
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v44, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v44, align 4
  %t12 = load i32, ptr %v44, align 4
  ret i32 %t12
}

define linkonce_odr dso_local zeroext i1 @"??$same@$$CBUUScriptStruct@@@?$Weak@UUStruct@@@@QEBA_NAEBU?$Weak@$$CBUUScriptStruct@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t2, %t4
  ret i1 %t5
}

$"??$same@$$CBUUScriptStruct@@@?$Weak@UUStruct@@@@QEBA_NAEBU?$Weak@$$CBUUScriptStruct@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

