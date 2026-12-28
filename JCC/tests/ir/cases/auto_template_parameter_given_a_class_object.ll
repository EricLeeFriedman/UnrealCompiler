target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?WithInt@@3UDeclaration@@B" = comdat any

@"?WithInt@@3UDeclaration@@B" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"?WithOther@@3UDeclaration@@B" = comdat any

@"?WithOther@@3UDeclaration@@B" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [8 x i8], align 8
  %v34 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 5, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store ptr %v32, ptr %v33, align 8
  %t0 = call ptr @"??$Get@$2UDeclaration@@H06@@Error@@QEBAPEBUPayload@@XZ"(ptr %v33)
  store ptr %t0, ptr %v34, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = icmp eq ptr %t1, %v32
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = call ptr @"??$Get@$2UDeclaration@@H08@@Error@@QEBAPEBUPayload@@XZ"(ptr %v33)
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"??$CodeOf@$2UDeclaration@@H08@@Error@@QEBAHXZ"(ptr %v33)
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v34, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$Get@$2UDeclaration@@H06@@Error@@QEBAPEBUPayload@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"??__N2UDeclaration@@H06@@", align 4
  %t1 = icmp eq i32 %t0, 7
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi ptr [ %t3, %L1 ], [ null, %L2 ]
  ret ptr %t4
}

$"??$Get@$2UDeclaration@@H06@@Error@@QEBAPEBUPayload@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$2UDeclaration@@H08@@Error@@QEBAPEBUPayload@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"??__N2UDeclaration@@H08@@", align 4
  %t1 = icmp eq i32 %t0, 7
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi ptr [ %t3, %L1 ], [ null, %L2 ]
  ret ptr %t4
}

$"??$Get@$2UDeclaration@@H08@@Error@@QEBAPEBUPayload@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$CodeOf@$2UDeclaration@@H08@@Error@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"??__N2UDeclaration@@H08@@", align 4
  ret i32 %t0
}

$"??$CodeOf@$2UDeclaration@@H08@@Error@@QEBAHXZ" = comdat any

$"??__N2UDeclaration@@H06@@" = comdat any

@"??__N2UDeclaration@@H06@@" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??__N2UDeclaration@@H08@@" = comdat any

@"??__N2UDeclaration@@H08@@" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

