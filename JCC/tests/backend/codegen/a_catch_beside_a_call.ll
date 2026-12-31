; not interpreted: it throws
; What the program seldom comes to is taken out of the way, and a loop's last block goes before its first. Then a call may return to where a call
; of another state starts, or an epilogue does. An exception from it would be taken for one of the other call, or for one of a function that is
; done, so the jump between them stays, as one to the next bytes: once before a call, once before an epilogue, and once in a loop.
; optimized bytes 3: eb00
; optimized bytes 1: eb004881c428000000c3
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%rtti.TypeDescriptor2 = type { ptr, ptr, [3 x i8] }
%eh.CatchableType = type { i32, i32, i32, i32, i32, i32, i32 }
%eh.CatchableTypeArray.1 = type { i32, [1 x i32] }
%eh.ThrowInfo = type { i32, i32, i32, i32 }
%struct.Vec = type { double, double }

$"??_R0H@8" = comdat any

$"_CT??_R0H@84" = comdat any

$_CTA1H = comdat any

$_TI1H = comdat any

$"??_R0N@8" = comdat any

$"_CT??_R0N@88" = comdat any

$_CTA1N = comdat any

$_TI1N = comdat any

@"?seen@@3HC" = dso_local global i32 0, align 4
@"?left@@3HC" = dso_local global i32 3, align 4
@"?bad@@3HC" = dso_local global i32 1, align 4
@"??_7type_info@@6B@" = external constant ptr
@"??_R0H@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat
@__ImageBase = external dso_local constant i8
@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant %eh.CatchableType { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat
@_CTA1H = linkonce_odr unnamed_addr constant %eh.CatchableTypeArray.1 { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat
@_TI1H = linkonce_odr unnamed_addr constant %eh.ThrowInfo { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @_CTA1H to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat
@"??_R0N@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".N\00" }, comdat
@"_CT??_R0N@88" = linkonce_odr unnamed_addr constant %eh.CatchableType { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0N@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat
@_CTA1N = linkonce_odr unnamed_addr constant %eh.CatchableTypeArray.1 { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0N@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat
@_TI1N = linkonce_odr unnamed_addr constant %eh.ThrowInfo { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @_CTA1N to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

; Function Attrs: mustprogress noinline
define dso_local void @"?raise@@YAXH@Z"(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca double, align 8
  store i32 %0, ptr %2, align 4
  %5 = load i32, ptr %2, align 4
  %6 = load atomic volatile i32, ptr @"?bad@@3HC" acquire, align 4
  %7 = icmp eq i32 %5, %6
  br i1 %7, label %8, label %10

8:                                                ; preds = %1
  %9 = load i32, ptr %2, align 4
  store i32 %9, ptr %3, align 4
  call void @_CxxThrowException(ptr %3, ptr @_TI1H) #4
  unreachable

10:                                               ; preds = %1
  %11 = load i32, ptr %2, align 4
  %12 = icmp eq i32 %11, 7
  br i1 %12, label %13, label %14

13:                                               ; preds = %10
  store double 1.500000e+00, ptr %4, align 8
  call void @_CxxThrowException(ptr %4, ptr @_TI1N) #4
  unreachable

14:                                               ; preds = %10
  %15 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %16 = add nsw i32 %15, 1
  store atomic volatile i32 %16, ptr @"?seen@@3HC" release, align 4
  ret void
}

declare dso_local void @_CxxThrowException(ptr, ptr)

; Function Attrs: mustprogress noinline
define dso_local void @"?other@@YAXXZ"() #0 {
  %1 = alloca double, align 8
  %2 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %3 = add nsw i32 %2, 10
  store atomic volatile i32 %3, ptr @"?seen@@3HC" release, align 4
  %4 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %5 = icmp eq i32 %4, 7
  br i1 %5, label %6, label %7

6:                                                ; preds = %0
  store double 2.500000e+00, ptr %1, align 8
  call void @_CxxThrowException(ptr %1, ptr @_TI1N) #4
  unreachable

7:                                                ; preds = %0
  ret void
}

; Function Attrs: mustprogress noinline
define dso_local noundef zeroext i1 @"?more@@YA_NXZ"() #0 {
  %1 = alloca i32, align 4
  %2 = alloca double, align 8
  %3 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %4 = add nsw i32 %3, 100
  store atomic volatile i32 %4, ptr @"?seen@@3HC" release, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr %1) #5
  %5 = load atomic volatile i32, ptr @"?left@@3HC" acquire, align 4
  store i32 %5, ptr %1, align 4
  %6 = load i32, ptr %1, align 4
  %7 = sub nsw i32 %6, 1
  store atomic volatile i32 %7, ptr @"?left@@3HC" release, align 4
  %8 = load i32, ptr %1, align 4
  %9 = icmp eq i32 %8, 77
  br i1 %9, label %10, label %11

10:                                               ; preds = %0
  store double 3.500000e+00, ptr %2, align 8
  call void @_CxxThrowException(ptr %2, ptr @_TI1N) #4
  unreachable

11:                                               ; preds = %0
  %12 = load i32, ptr %1, align 4
  %13 = icmp sgt i32 %12, 0
  call void @llvm.lifetime.end.p0(i64 4, ptr %1) #5
  ret i1 %13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress noinline
define dso_local noundef double @"?before_a_call@@YANNN@Z"(double noundef %0, double noundef %1) #0 personality ptr @__CxxFrameHandler3 {
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca %struct.Vec, align 8
  store double %1, ptr %3, align 8
  store double %0, ptr %4, align 8
  invoke void @"?raise@@YAXH@Z"(i32 noundef 1) #6
          to label %18 unwind label %6

6:                                                ; preds = %2
  %7 = catchswitch within none [label %8, label %15] unwind to caller

8:                                                ; preds = %6
  %9 = catchpad within %7 [ptr @"??_R0N@8", i32 0, ptr null]
  %10 = load double, ptr %3, align 8
  store double %10, ptr %4, align 8
  catchret from %9 to label %11

11:                                               ; preds = %8
  br label %12

12:                                               ; preds = %11, %17, %18
  call void @"?other@@YAXXZ"() #6
  call void @llvm.lifetime.start.p0(i64 16, ptr %5) #5
  call void @llvm.memset.p0.i64(ptr align 8 %5, i8 0, i64 16, i1 false)
  %13 = load double, ptr %4, align 8
  %14 = getelementptr inbounds nuw %struct.Vec, ptr %5, i32 0, i32 0
  store double %13, ptr %14, align 8
  call void @llvm.lifetime.end.p0(i64 16, ptr %5) #5
  ret double 0.000000e+00

15:                                               ; preds = %6
  %16 = catchpad within %7 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %16 to label %17

17:                                               ; preds = %15
  br label %12

18:                                               ; preds = %2
  br label %12
}

declare dso_local i32 @__CxxFrameHandler3(...)

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: mustprogress noinline
define dso_local void @"?before_the_end@@YAXNN@Z"(double noundef %0, double noundef %1) #0 personality ptr @__CxxFrameHandler3 {
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca %struct.Vec, align 8
  store double %1, ptr %3, align 8
  store double %0, ptr %4, align 8
  invoke void @"?raise@@YAXH@Z"(i32 noundef 1) #6
          to label %18 unwind label %6

6:                                                ; preds = %2
  %7 = catchswitch within none [label %8, label %15] unwind to caller

8:                                                ; preds = %6
  %9 = catchpad within %7 [ptr @"??_R0N@8", i32 0, ptr null]
  %10 = load double, ptr %3, align 8
  store double %10, ptr %4, align 8
  catchret from %9 to label %11

11:                                               ; preds = %8
  br label %12

12:                                               ; preds = %11, %17, %18
  call void @llvm.lifetime.start.p0(i64 16, ptr %5) #5
  call void @llvm.memset.p0.i64(ptr align 8 %5, i8 0, i64 16, i1 false)
  %13 = load double, ptr %4, align 8
  %14 = getelementptr inbounds nuw %struct.Vec, ptr %5, i32 0, i32 0
  store double %13, ptr %14, align 8
  call void @llvm.lifetime.end.p0(i64 16, ptr %5) #5
  ret void

15:                                               ; preds = %6
  %16 = catchpad within %7 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %16 to label %17

17:                                               ; preds = %15
  br label %12

18:                                               ; preds = %2
  br label %12
}

; Function Attrs: mustprogress noinline
define dso_local void @"?in_a_loop@@YAXXZ"() #0 personality ptr @__CxxFrameHandler3 {
  br label %1

1:                                                ; preds = %11, %0
  %2 = call noundef zeroext i1 @"?more@@YA_NXZ"() #6
  br i1 %2, label %3, label %13

3:                                                ; preds = %1
  invoke void @"?raise@@YAXH@Z"(i32 noundef 1) #6
          to label %12 unwind label %4

4:                                                ; preds = %3
  %5 = catchswitch within none [label %6] unwind to caller

6:                                                ; preds = %4
  %7 = catchpad within %5 [ptr @"??_R0H@8", i32 0, ptr null]
  %8 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %9 = add nsw i32 %8, 1000
  store atomic volatile i32 %9, ptr @"?seen@@3HC" release, align 4
  catchret from %7 to label %10

10:                                               ; preds = %6
  br label %11

11:                                               ; preds = %10, %12
  br label %1

12:                                               ; preds = %3
  br label %11

13:                                               ; preds = %1
  ret void
}

; Function Attrs: mustprogress
define dso_local noundef i32 @main() #3 personality ptr @__CxxFrameHandler3 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = invoke noundef double @"?before_a_call@@YANNN@Z"(double noundef 1.000000e+00, double noundef 2.000000e+00) #6
          to label %3 unwind label %5

3:                                                ; preds = %0
  invoke void @"?before_the_end@@YAXNN@Z"(double noundef 1.000000e+00, double noundef 2.000000e+00) #6
          to label %4 unwind label %5

4:                                                ; preds = %3
  invoke void @"?in_a_loop@@YAXXZ"() #6
          to label %9 unwind label %5

5:                                                ; preds = %4, %3, %0
  %6 = catchswitch within none [label %7] unwind to caller

7:                                                ; preds = %5
  %8 = catchpad within %6 [ptr null, i32 64, ptr null]
  store i32 2, ptr %1, align 4
  catchret from %8 to label %14

9:                                                ; preds = %4
  %10 = load atomic volatile i32, ptr @"?seen@@3HC" acquire, align 4
  %11 = icmp eq i32 %10, 3410
  %12 = zext i1 %11 to i64
  %13 = select i1 %11, i32 0, i32 1
  store i32 %13, ptr %1, align 4
  br label %15

14:                                               ; preds = %7
  br label %15

15:                                               ; preds = %9, %14
  %16 = load i32, ptr %1, align 4
  ret i32 %16
}

attributes #0 = { mustprogress noinline "no-builtins" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress "no-builtins" }
attributes #4 = { noreturn }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin "no-builtins" }
