; not interpreted: it throws
; A check in a loop of a function with clean-ups: its code goes after the function's and before its funclets, and the last block of
; the loop before the first. The calls in it may throw, with one more object to destroy than the call after the loop has, which is
; before them now: whichever throws, what is destroyed is what there was.
; bytes 1: 413bdf7f
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%rtti.TypeDescriptor2 = type { ptr, ptr, [3 x i8] }
%eh.CatchableType = type { i32, i32, i32, i32, i32, i32, i32 }
%eh.CatchableTypeArray.1 = type { i32, [1 x i32] }
%eh.ThrowInfo = type { i32, i32, i32, i32 }
%D = type { i32 }

$"??1D@@QEAA@XZ" = comdat any

$"??_R0H@8" = comdat any

$"_CT??_R0H@84" = comdat any

$_CTA1H = comdat any

$_TI1H = comdat any

@"??_7type_info@@6B@" = external constant ptr
@"??_R0H@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat
@__ImageBase = external constant i8
@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant %eh.CatchableType { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat
@_CTA1H = linkonce_odr unnamed_addr constant %eh.CatchableTypeArray.1 { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat
@_TI1H = linkonce_odr unnamed_addr constant %eh.ThrowInfo { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @_CTA1H to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat
@seen = internal global i32 0, align 4
@"?t@?1??main@@9@4QBHB" = internal constant [8 x i32] [i32 5, i32 9, i32 2, i32 11, i32 3, i32 70, i32 8, i32 1], align 16
@gone = internal unnamed_addr global i32 0, align 4

define noundef zeroext i1 @"?report@@YA_NH@Z"(i32 noundef %0) local_unnamed_addr noinline {
  %2 = alloca i32, align 4
  %3 = icmp sgt i32 %0, 50
  br i1 %3, label %4, label %5

4:
  store i32 %0, ptr %2, align 4
  call void @_CxxThrowException(ptr nonnull %2, ptr nonnull @_TI1H) noreturn
  unreachable

5:
  %6 = load i32, ptr @seen, align 4
  %7 = add nsw i32 %6, %0
  store i32 %7, ptr @seen, align 4
  %8 = icmp slt i32 %0, -1000
  ret i1 %8
}

declare void @_CxxThrowException(ptr, ptr) local_unnamed_addr

define noundef i32 @"?sum@@YAHPEBHHH@Z"(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr noinline personality ptr @__CxxFrameHandler3 {
  %4 = alloca %D, align 4
  %5 = alloca %D, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) nounwind
  store i32 1000, ptr %4, align 4
  %6 = icmp sgt i32 %1, 0
  br i1 %6, label %7, label %9

7:
  %8 = zext nneg i32 %1 to i64
  br label %12

9:
  %10 = phi i32 [ 0, %3 ], [ %33, %32 ]
  %11 = invoke noundef zeroext i1 @"?report@@YA_NH@Z"(i32 noundef %10)
          to label %36 unwind label %37

12:
  %13 = phi i64 [ 0, %7 ], [ %34, %32 ]
  %14 = phi i32 [ 0, %7 ], [ %33, %32 ]
  %15 = getelementptr inbounds nuw i32, ptr %0, i64 %13
  %16 = load atomic volatile i32, ptr %15 acquire, align 4
  %17 = icmp sgt i32 %16, %2
  br i1 %17, label %18, label %25

18:
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) nounwind
  store i32 1, ptr %5, align 4
  %19 = invoke noundef zeroext i1 @"?report@@YA_NH@Z"(i32 noundef %16)
          to label %20 unwind label %23

20:
  br i1 %19, label %21, label %22

21:
  call void @llvm.debugtrap()
  br label %22

22:
  call void @"??1D@@QEAA@XZ"(ptr noundef nonnull align 4 dereferenceable(4) %5) nounwind
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) nounwind
  br label %25

23:
  %24 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr noundef nonnull align 4 dereferenceable(4) %5) nounwind [ "funclet"(token %24) ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) nounwind
  cleanupret from %24 unwind label %37

25:
  %26 = and i32 %16, 1
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %32, label %28

28:
  %29 = load i32, ptr @seen, align 4
  %30 = mul nsw i32 %16, 3
  %31 = add nsw i32 %29, %30
  store atomic volatile i32 %31, ptr @seen release, align 4
  br label %32

32:
  %33 = add nsw i32 %16, %14
  %34 = add nuw nsw i64 %13, 1
  %35 = icmp eq i64 %34, %8
  br i1 %35, label %9, label %12

36:
  call void @"??1D@@QEAA@XZ"(ptr noundef nonnull align 4 dereferenceable(4) %4) nounwind
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) nounwind
  ret i32 %10

37:
  %38 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr noundef nonnull align 4 dereferenceable(4) %4) nounwind [ "funclet"(token %38) ]
  cleanupret from %38 unwind to caller
}

declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture)

declare i32 @__CxxFrameHandler3(...)

declare void @llvm.debugtrap()

define linkonce_odr void @"??1D@@QEAA@XZ"(ptr noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr comdat align 2 {
  %2 = load i32, ptr %0, align 4
  %3 = load i32, ptr @gone, align 4
  %4 = add nsw i32 %3, %2
  store i32 %4, ptr @gone, align 4
  ret void
}

declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture)

define noundef range(i32 0, 4) i32 @main() local_unnamed_addr personality ptr @__CxxFrameHandler3 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  %5 = invoke noundef i32 @"?sum@@YAHPEBHHH@Z"(ptr noundef nonnull @"?t@?1??main@@9@4QBHB", i32 noundef 3, i32 noundef 8)
          to label %12 unwind label %6

6:
  %7 = catchswitch within none [label %8] unwind to caller

8:
  %9 = catchpad within %7 [ptr @"??_R0H@8", i32 0, ptr %4]
  %10 = load i32, ptr %4, align 4
  %11 = sub nsw i32 0, %10
  catchret from %9 to label %12

12:
  %13 = phi i32 [ %11, %8 ], [ %5, %0 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4)
  %14 = icmp ne i32 %13, 16
  %15 = load i32, ptr @gone, align 4
  %16 = icmp ne i32 %15, 1001
  %17 = select i1 %14, i1 true, i1 %16
  %18 = load i32, ptr @seen, align 4
  %19 = icmp ne i32 %18, 67
  %20 = select i1 %17, i1 true, i1 %19
  br i1 %20, label %64, label %21

21:
  store i32 0, ptr @seen, align 4
  store i32 0, ptr @gone, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  %22 = invoke noundef i32 @"?sum@@YAHPEBHHH@Z"(ptr noundef nonnull @"?t@?1??main@@9@4QBHB", i32 noundef 8, i32 noundef 8)
          to label %29 unwind label %23

23:
  %24 = catchswitch within none [label %25] unwind to caller

25:
  %26 = catchpad within %24 [ptr @"??_R0H@8", i32 0, ptr %3]
  %27 = load i32, ptr %3, align 4
  %28 = sub nsw i32 0, %27
  catchret from %26 to label %29

29:
  %30 = phi i32 [ %28, %25 ], [ %22, %21 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3)
  %31 = icmp ne i32 %30, -70
  %32 = load i32, ptr @gone, align 4
  %33 = icmp ne i32 %32, 1003
  %34 = select i1 %31, i1 true, i1 %33
  %35 = load i32, ptr @seen, align 4
  %36 = icmp ne i32 %35, 104
  %37 = select i1 %34, i1 true, i1 %36
  br i1 %37, label %64, label %38

38:
  store i32 0, ptr @seen, align 4
  store i32 0, ptr @gone, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2)
  %39 = invoke noundef i32 @"?sum@@YAHPEBHHH@Z"(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @"?t@?1??main@@9@4QBHB", i64 24), i32 noundef 2, i32 noundef 100)
          to label %46 unwind label %40

40:
  %41 = catchswitch within none [label %42] unwind to caller

42:
  %43 = catchpad within %41 [ptr @"??_R0H@8", i32 0, ptr %2]
  %44 = load i32, ptr %2, align 4
  %45 = sub nsw i32 0, %44
  catchret from %43 to label %46

46:
  %47 = phi i32 [ %45, %42 ], [ %39, %38 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2)
  %48 = icmp eq i32 %47, 9
  br i1 %48, label %49, label %64

49:
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1)
  %50 = invoke noundef i32 @"?sum@@YAHPEBHHH@Z"(ptr noundef nonnull @"?t@?1??main@@9@4QBHB", i32 noundef 7, i32 noundef 100)
          to label %57 unwind label %51

51:
  %52 = catchswitch within none [label %53] unwind to caller

53:
  %54 = catchpad within %52 [ptr @"??_R0H@8", i32 0, ptr %1]
  %55 = load i32, ptr %1, align 4
  %56 = sub nsw i32 0, %55
  catchret from %54 to label %57

57:
  %58 = phi i32 [ %56, %53 ], [ %50, %49 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1)
  %59 = icmp ne i32 %58, -108
  %60 = load i32, ptr @gone, align 4
  %61 = icmp ne i32 %60, 2000
  %62 = select i1 %59, i1 true, i1 %61
  %63 = select i1 %62, i32 3, i32 0
  br label %64

64:
  %65 = phi i32 [ 1, %12 ], [ 2, %29 ], [ 3, %46 ], [ %63, %57 ]
  ret i32 %65
}
