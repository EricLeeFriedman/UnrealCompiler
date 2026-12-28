; not interpreted: it throws
; A handler that uses arguments of the function which the function itself does not: they arrive in registers of the
; function, which are not there any more when the handler runs.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%rtti.TypeDescriptor2 = type { ptr, ptr, [3 x i8] }
%eh.CatchableType = type { i32, i32, i32, i32, i32, i32, i32 }
%eh.CatchableTypeArray.1 = type { i32, [1 x i32] }
%eh.ThrowInfo = type { i32, i32, i32, i32 }
$"??_R0H@8" = comdat any
$"_CT??_R0H@84" = comdat any
$_CTA1H = comdat any
$_TI1H = comdat any
$"??_R0N@8" = comdat any

@"??_7type_info@@6B@" = external constant ptr
@"??_R0H@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat($"??_R0H@8")
@__ImageBase = external dso_local constant i8
@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant %eh.CatchableType { i32 1, i32 trunc (i64 sub (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 4294967295, i32 0, i32 4, i32 0 }, section ".xdata", comdat($"_CT??_R0H@84")
@_CTA1H = linkonce_odr unnamed_addr constant %eh.CatchableTypeArray.1 { i32 1, [1 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat($_CTA1H)
@_TI1H = linkonce_odr unnamed_addr constant %eh.ThrowInfo { i32 0, i32 0, i32 0, i32 trunc (i64 sub (i64 ptrtoint (ptr @_CTA1H to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat($_TI1H)
@"??_R0N@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".N\00" }, comdat($"??_R0N@8")
@__const.main.a = private unnamed_addr constant [4 x i32] [i32 3, i32 5, i32 7, i32 11], align 16

define dso_local void @"?stop@@YAXH@Z"(i32 noundef %v1) #0 {
b0:
  %v2 = alloca i32, align 4
  %v3 = icmp ne i32 %v1, 0
  br i1 %v3, label %b1, label %b2
b1:
  store i32 %v1, ptr %v2, align 4
  call void @_CxxThrowException(ptr %v2, ptr @_TI1H) #4
  unreachable
b2:
  ret void
}

define dso_local noundef i32 @"?sum@@YAHHPEBHNH@Z"(i32 noundef %v1, ptr noundef %v2, double noundef %v3, i32 noundef %v4) #0 personality ptr @__CxxFrameHandler3 {
b0:
  %v5 = alloca i32, align 4
  invoke void @"?stop@@YAXH@Z"(i32 noundef %v1) #5
          to label %b1 unwind label %b2
b1:
  br label %b9
b2:
  %v8 = catchswitch within none [label %b3] unwind to caller
b3:
  %v9 = catchpad within %v8 [ptr @"??_R0H@8", i32 0, ptr %v5]
  br label %b4
b4:
  %v11 = phi i32 [ 0, %b3 ], [ %v23, %b4 ]
  %v12 = phi i32 [ 0, %b3 ], [ %v24, %b4 ]
  %v13 = add nsw i32 %v4, %v12
  %v14 = and i32 %v13, 3
  %v15 = zext i32 %v14 to i64
  %v16 = getelementptr inbounds i32, ptr %v2, i64 %v15
  %v17 = load i32, ptr %v16, align 4
  %v18 = mul nsw i32 %v12, %v17
  %v19 = sitofp i32 %v12 to double
  %v20 = fmul double %v3, %v19
  %v21 = fptosi double %v20 to i32
  %v22 = add nsw i32 %v18, %v21
  %v23 = add nsw i32 %v11, %v22
  %v24 = add nsw i32 %v12, 1
  %v25 = icmp slt i32 %v24, 40
  br i1 %v25, label %b4, label %b5
b5:
  call void @"?stop@@YAXH@Z"(i32 noundef 0) #5 [ "funclet"(token %v9) ]
  br label %b6
b6:
  %v29 = phi i32 [ %v23, %b5 ], [ %v37, %b6 ]
  %v30 = phi i32 [ 0, %b5 ], [ %v38, %b6 ]
  %v31 = mul nsw i32 %v4, %v30
  %v32 = and i32 %v31, 3
  %v33 = zext i32 %v32 to i64
  %v34 = getelementptr inbounds i32, ptr %v2, i64 %v33
  %v35 = load i32, ptr %v34, align 4
  %v36 = add nsw i32 %v30, %v35
  %v37 = xor i32 %v29, %v36
  %v38 = add nsw i32 %v30, 1
  %v39 = icmp slt i32 %v38, 40
  br i1 %v39, label %b6, label %b7
b7:
  %v41 = load i32, ptr %v5, align 4
  %v42 = add nsw i32 %v37, %v41
  catchret from %v9 to label %b8
b8:
  br label %b9
b9:
  %v45 = phi i32 [ 1, %b1 ], [ %v42, %b8 ]
  ret i32 %v45
}

define dso_local noundef i32 @"?inner@@YAHPEBHH@Z"(ptr noundef %v1, i32 noundef %v2) #0 personality ptr @__CxxFrameHandler3 {
b0:
  %v3 = alloca i32, align 4
  invoke void @"?stop@@YAXH@Z"(i32 noundef %v2) #5
          to label %b1 unwind label %b2
b1:
  br label %b5
b2:
  %v6 = catchswitch within none [label %b3] unwind label %b6
b3:
  %v7 = catchpad within %v6 [ptr @"??_R0N@8", i32 0, ptr null]
  catchret from %v7 to label %b4
b4:
  br label %b5
b5:
  %v10 = phi i32 [ 0, %b1 ], [ 5, %b4 ]
  br label %b14
b6:
  %v12 = catchswitch within none [label %b7] unwind label %b15
b7:
  %v13 = catchpad within %v12 [ptr null, i32 64, ptr null]
  %v14 = add nsw i32 %v2, 1
  invoke void @"?stop@@YAXH@Z"(i32 noundef %v14) #5 [ "funclet"(token %v13) ]
          to label %b8 unwind label %b9
b8:
  br label %b12
b9:
  %v17 = catchswitch within %v13 [label %b10] unwind label %b15
b10:
  %v18 = catchpad within %v17 [ptr @"??_R0H@8", i32 0, ptr %v3]
  %v19 = load i32, ptr %v1, align 4
  %v20 = load i32, ptr %v3, align 4
  %v21 = add nsw i32 %v2, %v20
  %v22 = mul nsw i32 %v19, %v21
  %v23 = getelementptr inbounds i8, ptr %v1, i64 4
  %v24 = load i32, ptr %v23, align 4
  %v25 = mul nsw i32 %v21, %v24
  %v26 = add nsw i32 %v22, %v25
  %v27 = getelementptr inbounds i8, ptr %v1, i64 8
  %v28 = load i32, ptr %v27, align 4
  %v29 = mul nsw i32 %v21, %v28
  %v30 = add nsw i32 %v26, %v29
  %v31 = getelementptr inbounds i8, ptr %v1, i64 12
  %v32 = load i32, ptr %v31, align 4
  %v33 = mul nsw i32 %v21, %v32
  %v34 = add nsw i32 %v30, %v33
  %v35 = add nsw i32 %v22, %v34
  %v36 = add nsw i32 %v25, %v35
  %v37 = add nsw i32 %v29, %v36
  %v38 = add nsw i32 %v33, %v37
  %v39 = add nsw i32 %v22, %v38
  %v40 = add nsw i32 %v25, %v39
  %v41 = add nsw i32 %v29, %v40
  %v42 = add nsw i32 %v33, %v41
  catchret from %v18 to label %b11
b11:
  br label %b12
b12:
  %v45 = phi i32 [ 0, %b8 ], [ %v42, %b11 ]
  %v46 = load i32, ptr %v1, align 4
  %v47 = add nsw i32 %v45, %v46
  %v48 = getelementptr inbounds i8, ptr %v1, i64 4
  %v49 = load i32, ptr %v48, align 4
  %v50 = shl i32 %v49, 1
  %v51 = add nsw i32 %v47, %v50
  %v52 = shl i32 %v46, 2
  %v53 = add nsw i32 %v51, %v52
  %v54 = shl i32 %v49, 3
  %v55 = add nsw i32 %v53, %v54
  %v56 = shl i32 %v46, 4
  %v57 = add nsw i32 %v55, %v56
  %v58 = shl i32 %v49, 5
  %v59 = add nsw i32 %v57, %v58
  %v60 = shl i32 %v46, 6
  %v61 = add nsw i32 %v59, %v60
  %v62 = shl i32 %v49, 7
  %v63 = add nsw i32 %v61, %v62
  %v64 = shl i32 %v46, 8
  %v65 = add nsw i32 %v63, %v64
  %v66 = shl i32 %v49, 9
  %v67 = add nsw i32 %v65, %v66
  %v68 = shl i32 %v46, 10
  %v69 = add nsw i32 %v67, %v68
  %v70 = shl i32 %v49, 11
  %v71 = add nsw i32 %v69, %v70
  catchret from %v13 to label %b13
b13:
  br label %b14
b14:
  %v74 = phi i32 [ %v71, %b13 ], [ %v10, %b5 ]
  ret i32 %v74
b15:
  %v76 = cleanuppad within none []
  cleanupret from %v76 unwind to caller
}

define dso_local noundef i32 @main() #2 {
b0:
  %v1 = alloca [4 x i32], align 16
  store <2 x i64> <i64 21474836483, i64 47244640263>, ptr %v1, align 16
  br label %b1
b1:
  %v4 = phi i32 [ 0, %b0 ], [ %v16, %b1 ]
  %v5 = phi i32 [ 0, %b0 ], [ %v17, %b1 ]
  %v6 = add nsw i32 %v5, 2
  %v7 = and i32 %v6, 3
  %v8 = zext i32 %v7 to i64
  %v9 = getelementptr inbounds [4 x i32], ptr %v1, i64 0, i64 %v8
  %v10 = load i32, ptr %v9, align 4
  %v11 = mul nsw i32 %v5, %v10
  %v12 = sitofp i32 %v5 to double
  %v13 = fmul double %v12, 0x3FF8000000000000
  %v14 = fptosi double %v13 to i32
  %v15 = add nsw i32 %v11, %v14
  %v16 = add nsw i32 %v4, %v15
  %v17 = add nsw i32 %v5, 1
  %v18 = icmp slt i32 %v17, 40
  br i1 %v18, label %b1, label %b2
b2:
  br label %b3
b3:
  %v21 = phi i32 [ %v16, %b2 ], [ %v29, %b3 ]
  %v22 = phi i32 [ 0, %b2 ], [ %v30, %b3 ]
  %v23 = shl i32 %v22, 1
  %v24 = and i32 %v23, 3
  %v25 = zext i32 %v24 to i64
  %v26 = getelementptr inbounds [4 x i32], ptr %v1, i64 0, i64 %v25
  %v27 = load i32, ptr %v26, align 4
  %v28 = add nsw i32 %v22, %v27
  %v29 = xor i32 %v21, %v28
  %v30 = add nsw i32 %v22, 1
  %v31 = icmp slt i32 %v30, 40
  br i1 %v31, label %b3, label %b4
b4:
  %v33 = call noundef i32 @"?sum@@YAHHPEBHNH@Z"(i32 noundef 9, ptr noundef %v1, double noundef 0x3FF8000000000000, i32 noundef 2) #5
  %v34 = add nsw i32 %v29, 9
  %v35 = icmp ne i32 %v33, %v34
  br i1 %v35, label %b5, label %b6
b5:
  br label %b9
b6:
  %v38 = call noundef i32 @"?sum@@YAHHPEBHNH@Z"(i32 noundef 0, ptr noundef %v1, double noundef 0x3FF8000000000000, i32 noundef 2) #5
  %v39 = icmp ne i32 %v38, 1
  br i1 %v39, label %b7, label %b8
b7:
  br label %b9
b8:
  %v42 = load i32, ptr %v1, align 4
  %v43 = mul nsw i32 %v42, 9
  %v44 = getelementptr inbounds i8, ptr %v1, i64 4
  %v45 = load i32, ptr %v44, align 4
  %v46 = mul nsw i32 %v45, 9
  %v47 = add nsw i32 %v43, %v46
  %v48 = getelementptr inbounds i8, ptr %v1, i64 8
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul nsw i32 %v49, 9
  %v51 = add nsw i32 %v47, %v50
  %v52 = getelementptr inbounds i8, ptr %v1, i64 12
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul nsw i32 %v53, 9
  %v55 = add nsw i32 %v51, %v54
  %v56 = add nsw i32 %v43, %v55
  %v57 = add nsw i32 %v46, %v56
  %v58 = add nsw i32 %v50, %v57
  %v59 = add nsw i32 %v54, %v58
  %v60 = add nsw i32 %v43, %v59
  %v61 = add nsw i32 %v46, %v60
  %v62 = add nsw i32 %v50, %v61
  %v63 = add nsw i32 %v54, %v62
  %v64 = add nsw i32 %v42, %v63
  %v65 = shl i32 %v45, 1
  %v66 = add nsw i32 %v64, %v65
  %v67 = shl i32 %v42, 2
  %v68 = add nsw i32 %v66, %v67
  %v69 = shl i32 %v45, 3
  %v70 = add nsw i32 %v68, %v69
  %v71 = shl i32 %v42, 4
  %v72 = add nsw i32 %v70, %v71
  %v73 = shl i32 %v45, 5
  %v74 = add nsw i32 %v72, %v73
  %v75 = shl i32 %v42, 6
  %v76 = add nsw i32 %v74, %v75
  %v77 = shl i32 %v45, 7
  %v78 = add nsw i32 %v76, %v77
  %v79 = shl i32 %v42, 8
  %v80 = add nsw i32 %v78, %v79
  %v81 = shl i32 %v45, 9
  %v82 = add nsw i32 %v80, %v81
  %v83 = shl i32 %v42, 10
  %v84 = add nsw i32 %v82, %v83
  %v85 = shl i32 %v45, 11
  %v86 = add nsw i32 %v84, %v85
  %v87 = call noundef i32 @"?inner@@YAHPEBHH@Z"(ptr noundef %v1, i32 noundef 4) #5
  %v88 = icmp eq i32 %v87, %v86
  %v89 = select i1 %v88, i32 0, i32 3
  br label %b9
b9:
  %v91 = phi i32 [ 1, %b5 ], [ 2, %b7 ], [ %v89, %b8 ]
  ret i32 %v91
}

declare dso_local void @_CxxThrowException(ptr, ptr) 
declare dso_local i32 @__CxxFrameHandler3(...) 
declare void @llvm.lifetime.end.p0(i64, ptr) #1 
declare void @llvm.lifetime.start.p0(i64, ptr) #1 
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1) #3 

attributes #0 = { mustprogress noinline "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { noreturn }
attributes #5 = { nobuiltin "no-builtins" }
attributes #6 = { nounwind }
!llvm.linker.options = !{}
!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}
!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 1, !"MaxTLSAlign", i32 65536}
!3 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
