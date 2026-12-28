; Stores next to each other that one store does, and those that must stay apart because something between them may be the same memory.
; want: store <2 x i64> zeroinitializer
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%struct.Str = type { ptr, i32, i32 }
%struct.Big = type { double, float, float, i8, i8, i16, i32, i64 }

@"?seen@@3HA" = dso_local local_unnamed_addr global i32 0, align 4
@"?global@@3UStr@@A" = dso_local local_unnamed_addr global %struct.Str zeroinitializer, align 8
@__const.main.four = private unnamed_addr constant [6 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5, i32 6], align 16
@__const.main.q = private unnamed_addr constant [4 x i32] [i32 7, i32 7, i32 7, i32 7], align 16
@__const.main.c = private unnamed_addr constant [3 x i32] [i32 1, i32 2, i32 3], align 4

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none) uwtable
define dso_local void @"?look@@YAXPEAUStr@@@Z"(ptr nocapture noundef readonly %0) local_unnamed_addr #0 {
  %2 = load i32, ptr @"?seen@@3HA", align 4
  %3 = mul nsw i32 %2, 31
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i32, ptr %4, align 8
  %6 = mul nsw i32 %5, 7
  %7 = add nsw i32 %6, %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %9 = load i32, ptr %8, align 4
  %10 = add nsw i32 %7, %9
  %11 = load ptr, ptr %0, align 8
  %12 = icmp eq ptr %11, null
  %13 = select i1 %12, i32 3, i32 5
  %14 = add nsw i32 %10, %13
  store i32 %14, ptr @"?seen@@3HA", align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @"?clear@@YAXPEAUStr@@@Z"(ptr nocapture noundef writeonly initializes((0, 16)) %0) local_unnamed_addr #1 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @"?fresh@@YAXH@Z"(i32 noundef %0) local_unnamed_addr #2 {
  %2 = alloca %struct.Str, align 8
  %3 = alloca %struct.Str, align 8
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #10
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #10
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  %4 = icmp eq i32 %0, 0
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, i8 0, i64 16, i1 false)
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 %0, ptr %6, align 8
  br label %7

7:                                                ; preds = %5, %1
  call void @"?look@@YAXPEAUStr@@@Z"(ptr noundef nonnull %2)
  call void @"?look@@YAXPEAUStr@@@Z"(ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #10
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #10
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #3

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?moved@@YAXPEAUStr@@0@Z"(ptr nocapture noundef writeonly initializes((0, 16)) %0, ptr nocapture noundef %1) local_unnamed_addr #4 {
  %3 = load ptr, ptr %1, align 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %5 = load i32, ptr %4, align 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %7 = load i32, ptr %6, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1, i8 0, i64 16, i1 false)
  store i32 %7, ptr %8, align 4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i32 %5, ptr %9, align 8
  store ptr %3, ptr %0, align 8
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?copied@@YAXPEAUStr@@PEBU1@@Z"(ptr nocapture noundef writeonly initializes((8, 16)) %0, ptr nocapture noundef readonly %1) local_unnamed_addr #4 {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = load i32, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %7 = load i32, ptr %6, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 %7, ptr %8, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @"?bytes@@YAXPEAUBig@@@Z"(ptr nocapture noundef writeonly initializes((0, 32)) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i8 1, ptr %2, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 17
  store i8 2, ptr %3, align 1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 18
  store i16 772, ptr %4, align 2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 20
  store i32 -1, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 -1, ptr %6, align 8
  store double 0.000000e+00, ptr %0, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store float 0.000000e+00, ptr %7, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store float 1.500000e+00, ptr %8, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @"?between@@YAHPEAH0@Z"(ptr nocapture noundef writeonly initializes((0, 16)) %0, ptr nocapture noundef initializes((4, 8)) %1) local_unnamed_addr #4 {
  store i32 1, ptr %0, align 4
  %3 = load i32, ptr %1, align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 2, ptr %4, align 4
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i32 9, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i32 3, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 4, ptr %7, align 4
  ret i32 %3
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?crossed@@YAXPEAH@Z"(ptr nocapture noundef initializes((8, 12)) %0) local_unnamed_addr #4 {
  %2 = load i32, ptr %0, align 4
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  store i32 %2, ptr %3, align 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?swapped@@YAXPEAH@Z"(ptr nocapture noundef %0) local_unnamed_addr #4 {
  %2 = load i32, ptr %0, align 4
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  store i32 %4, ptr %0, align 4
  store i32 %2, ptr %3, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @"?kept@@YAHPEAUStr@@0@Z"(ptr nocapture noundef writeonly initializes((8, 16)) %0, ptr nocapture noundef readonly %1) local_unnamed_addr #4 {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = load i32, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i32 %4, ptr %5, align 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %7 = load i32, ptr %6, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  store i32 %7, ptr %8, align 4
  ret i32 %4
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: read, inaccessiblemem: none) uwtable
define dso_local void @"?to_global@@YAXPEBUStr@@@Z"(ptr nocapture noundef readonly %0) local_unnamed_addr #6 {
  %2 = load ptr, ptr %0, align 8
  store ptr %2, ptr @"?global@@3UStr@@A", align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i32, ptr %3, align 8
  store i32 %4, ptr getelementptr inbounds nuw (i8, ptr @"?global@@3UStr@@A", i64 8), align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %6 = load i32, ptr %5, align 4
  store i32 %6, ptr getelementptr inbounds nuw (i8, ptr @"?global@@3UStr@@A", i64 12), align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define dso_local void @"?in_steps@@YAXPECHPEAH@Z"(ptr noundef %0, ptr nocapture noundef writeonly initializes((0, 8)) %1) local_unnamed_addr #7 {
  store i32 0, ptr %1, align 4
  store atomic volatile i32 0, ptr %0 release, align 4
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i32 0, ptr %3, align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store atomic volatile i32 0, ptr %4 release, align 4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef range(i32 0, 15) i32 @main() local_unnamed_addr #8 {
  %1 = alloca [2 x i16], align 4
  %2 = alloca %struct.Str, align 8
  %3 = alloca %struct.Str, align 8
  %4 = alloca [6 x i32], align 16
  %5 = alloca %struct.Big, align 8
  %6 = alloca [4 x i32], align 16
  %7 = alloca [4 x i32], align 16
  %8 = alloca [3 x i32], align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #10
  store i32 0, ptr %1, align 4
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #10
  store ptr %1, ptr %2, align 8
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i32 5, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 12
  store i32 6, ptr %10, align 4
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #10
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, i8 0, i64 16, i1 false)
  call void @"?clear@@YAXPEAUStr@@@Z"(ptr noundef nonnull %3)
  %11 = load ptr, ptr %3, align 8
  %12 = icmp ne ptr %11, null
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %14 = load i32, ptr %13, align 8
  %15 = icmp ne i32 %14, 0
  %16 = select i1 %12, i1 true, i1 %15
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %18 = load i32, ptr %17, align 4
  %19 = icmp ne i32 %18, 0
  %20 = select i1 %16, i1 true, i1 %19
  br i1 %20, label %189, label %21

21:                                               ; preds = %0
  call void @"?fresh@@YAXH@Z"(i32 noundef 4)
  call void @"?fresh@@YAXH@Z"(i32 noundef 0)
  %22 = load i32, ptr @"?seen@@3HA", align 4
  %23 = icmp eq i32 %22, 926500
  br i1 %23, label %24, label %189

24:                                               ; preds = %21
  call void @"?moved@@YAXPEAUStr@@0@Z"(ptr noundef nonnull %3, ptr noundef nonnull %2)
  %25 = load ptr, ptr %3, align 8
  %26 = icmp ne ptr %25, %1
  %27 = load i32, ptr %13, align 8
  %28 = icmp ne i32 %27, 5
  %29 = select i1 %26, i1 true, i1 %28
  %30 = load i32, ptr %17, align 4
  %31 = icmp ne i32 %30, 6
  %32 = select i1 %29, i1 true, i1 %31
  %33 = load ptr, ptr %2, align 8
  %34 = icmp ne ptr %33, null
  %35 = select i1 %32, i1 true, i1 %34
  %36 = load i32, ptr %9, align 8
  %37 = icmp ne i32 %36, 0
  %38 = select i1 %35, i1 true, i1 %37
  %39 = load i32, ptr %10, align 4
  %40 = icmp ne i32 %39, 0
  %41 = select i1 %38, i1 true, i1 %40
  br i1 %41, label %189, label %42

42:                                               ; preds = %24
  call void @"?moved@@YAXPEAUStr@@0@Z"(ptr noundef nonnull %3, ptr noundef nonnull %3)
  %43 = load ptr, ptr %3, align 8
  %44 = icmp eq ptr %43, %1
  %45 = load i32, ptr %13, align 8
  %46 = icmp eq i32 %45, 5
  %47 = select i1 %44, i1 %46, i1 false
  %48 = load i32, ptr %17, align 4
  %49 = icmp eq i32 %48, 6
  %50 = select i1 %47, i1 %49, i1 false
  br i1 %50, label %51, label %189

51:                                               ; preds = %42
  store i32 5, ptr %13, align 8
  store i32 6, ptr %17, align 4
  store ptr %1, ptr %3, align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__const.main.four, i64 24, i1 false)
  %52 = getelementptr inbounds nuw i8, ptr %4, i64 4
  call void @"?copied@@YAXPEAUStr@@PEBU1@@Z"(ptr noundef nonnull %52, ptr noundef nonnull %4)
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %54 = load i32, ptr %53, align 4
  %55 = icmp eq i32 %54, 3
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %57 = load i32, ptr %56, align 16
  %58 = icmp eq i32 %57, 3
  %59 = select i1 %55, i1 %58, i1 false
  br i1 %59, label %60, label %187

60:                                               ; preds = %51
  call void @"?copied@@YAXPEAUStr@@PEBU1@@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %61 = load i32, ptr %9, align 8
  %62 = icmp eq i32 %61, 5
  %63 = load i32, ptr %10, align 4
  %64 = icmp eq i32 %63, 6
  %65 = select i1 %62, i1 %64, i1 false
  br i1 %65, label %66, label %187

66:                                               ; preds = %60
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %5) #10
  call void @"?bytes@@YAXPEAUBig@@@Z"(ptr noundef nonnull %5)
  %67 = load double, ptr %5, align 8
  %68 = fcmp oeq double %67, 0.000000e+00
  %69 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %70 = load float, ptr %69, align 8
  %71 = fcmp oeq float %70, 0.000000e+00
  %72 = select i1 %68, i1 %71, i1 false
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %74 = load float, ptr %73, align 4
  %75 = fcmp oeq float %74, 1.500000e+00
  %76 = select i1 %72, i1 %75, i1 false
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %78 = load i8, ptr %77, align 8
  %79 = icmp eq i8 %78, 1
  %80 = select i1 %76, i1 %79, i1 false
  %81 = getelementptr inbounds nuw i8, ptr %5, i64 17
  %82 = load i8, ptr %81, align 1
  %83 = icmp eq i8 %82, 2
  %84 = select i1 %80, i1 %83, i1 false
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 18
  %86 = load i16, ptr %85, align 2
  %87 = icmp eq i16 %86, 772
  %88 = select i1 %84, i1 %87, i1 false
  %89 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %90 = load i32, ptr %89, align 4
  %91 = icmp eq i32 %90, -1
  %92 = select i1 %88, i1 %91, i1 false
  %93 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %94 = load i64, ptr %93, align 8
  %95 = icmp eq i64 %94, -1
  %96 = select i1 %92, i1 %95, i1 false
  br i1 %96, label %97, label %185

97:                                               ; preds = %66
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %6) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @__const.main.q, i64 16, i1 false)
  %98 = call noundef i32 @"?between@@YAHPEAH0@Z"(ptr noundef nonnull %6, ptr noundef nonnull %6)
  %99 = icmp eq i32 %98, 1
  %100 = load i32, ptr %6, align 16
  %101 = icmp eq i32 %100, 1
  %102 = select i1 %99, i1 %101, i1 false
  %103 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %104 = load i32, ptr %103, align 4
  %105 = icmp eq i32 %104, 9
  %106 = select i1 %102, i1 %105, i1 false
  %107 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %108 = load i32, ptr %107, align 8
  %109 = icmp eq i32 %108, 3
  %110 = select i1 %106, i1 %109, i1 false
  %111 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %112 = load i32, ptr %111, align 4
  %113 = icmp eq i32 %112, 4
  %114 = select i1 %110, i1 %113, i1 false
  br i1 %114, label %115, label %183

115:                                              ; preds = %97
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %7) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) @__const.main.q, i64 16, i1 false)
  %116 = call noundef i32 @"?between@@YAHPEAH0@Z"(ptr noundef nonnull %7, ptr noundef nonnull %6)
  %117 = icmp eq i32 %116, 1
  %118 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %119 = load i32, ptr %118, align 4
  %120 = icmp eq i32 %119, 2
  %121 = select i1 %117, i1 %120, i1 false
  %122 = load i32, ptr %103, align 4
  %123 = icmp eq i32 %122, 9
  %124 = select i1 %121, i1 %123, i1 false
  br i1 %124, label %125, label %181

125:                                              ; preds = %115
  call void @llvm.lifetime.start.p0(i64 12, ptr nonnull %8) #10
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %8, ptr noundef nonnull align 4 dereferenceable(12) @__const.main.c, i64 12, i1 false)
  call void @"?crossed@@YAXPEAH@Z"(ptr noundef nonnull %8)
  %126 = load i32, ptr %8, align 4
  %127 = icmp eq i32 %126, 1
  %128 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %129 = load i32, ptr %128, align 4
  %130 = icmp eq i32 %129, 1
  %131 = select i1 %127, i1 %130, i1 false
  %132 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %133 = load i32, ptr %132, align 4
  %134 = icmp eq i32 %133, 2
  %135 = select i1 %131, i1 %134, i1 false
  br i1 %135, label %136, label %179

136:                                              ; preds = %125
  call void @"?swapped@@YAXPEAH@Z"(ptr noundef nonnull %8)
  call void @"?swapped@@YAXPEAH@Z"(ptr noundef nonnull %128)
  %137 = load i32, ptr %8, align 4
  %138 = icmp eq i32 %137, 1
  %139 = load i32, ptr %128, align 4
  %140 = icmp eq i32 %139, 2
  %141 = select i1 %138, i1 %140, i1 false
  %142 = load i32, ptr %132, align 4
  %143 = icmp eq i32 %142, 1
  %144 = select i1 %141, i1 %143, i1 false
  br i1 %144, label %145, label %179

145:                                              ; preds = %136
  %146 = call noundef i32 @"?kept@@YAHPEAUStr@@0@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %147 = icmp eq i32 %146, 5
  %148 = load i32, ptr %9, align 8
  %149 = icmp eq i32 %148, 5
  %150 = select i1 %147, i1 %149, i1 false
  %151 = load i32, ptr %10, align 4
  %152 = icmp eq i32 %151, 6
  %153 = select i1 %150, i1 %152, i1 false
  br i1 %153, label %154, label %179

154:                                              ; preds = %145
  call void @"?to_global@@YAXPEBUStr@@@Z"(ptr noundef nonnull %3)
  %155 = load ptr, ptr @"?global@@3UStr@@A", align 8
  %156 = icmp eq ptr %155, %1
  %157 = load i32, ptr getelementptr inbounds nuw (i8, ptr @"?global@@3UStr@@A", i64 8), align 8
  %158 = icmp eq i32 %157, 5
  %159 = select i1 %156, i1 %158, i1 false
  %160 = load i32, ptr getelementptr inbounds nuw (i8, ptr @"?global@@3UStr@@A", i64 12), align 4
  %161 = icmp eq i32 %160, 6
  %162 = select i1 %159, i1 %161, i1 false
  br i1 %162, label %163, label %179

163:                                              ; preds = %154
  call void @"?in_steps@@YAXPECHPEAH@Z"(ptr noundef nonnull %7, ptr noundef nonnull %6)
  %164 = load i32, ptr %7, align 16
  %165 = icmp eq i32 %164, 0
  %166 = load i32, ptr %118, align 4
  %167 = icmp eq i32 %166, 0
  %168 = select i1 %165, i1 %167, i1 false
  %169 = load i32, ptr %6, align 16
  %170 = icmp eq i32 %169, 0
  %171 = select i1 %168, i1 %170, i1 false
  %172 = load i32, ptr %103, align 4
  %173 = icmp eq i32 %172, 0
  %174 = select i1 %171, i1 %173, i1 false
  %175 = load i32, ptr %107, align 8
  %176 = icmp eq i32 %175, 3
  %177 = select i1 %174, i1 %176, i1 false
  %178 = select i1 %177, i32 0, i32 14
  br label %179

179:                                              ; preds = %163, %154, %145, %136, %125
  %180 = phi i32 [ 10, %125 ], [ 11, %136 ], [ 12, %145 ], [ 13, %154 ], [ %178, %163 ]
  call void @llvm.lifetime.end.p0(i64 12, ptr nonnull %8) #10
  br label %181

181:                                              ; preds = %115, %179
  %182 = phi i32 [ %180, %179 ], [ 9, %115 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %7) #10
  br label %183

183:                                              ; preds = %97, %181
  %184 = phi i32 [ %182, %181 ], [ 8, %97 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %6) #10
  br label %185

185:                                              ; preds = %66, %183
  %186 = phi i32 [ %184, %183 ], [ 7, %66 ]
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %5) #10
  br label %187

187:                                              ; preds = %60, %51, %185
  %188 = phi i32 [ %186, %185 ], [ 5, %51 ], [ 6, %60 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #10
  br label %189

189:                                              ; preds = %42, %24, %21, %0, %187
  %190 = phi i32 [ %188, %187 ], [ 1, %0 ], [ 2, %21 ], [ 3, %24 ], [ 4, %42 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #10
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #10
  ret i32 %190
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #9

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(write, argmem: read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noinline norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree norecurse nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #10 = { nounwind }


