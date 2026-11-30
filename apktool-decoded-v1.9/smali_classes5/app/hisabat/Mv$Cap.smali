.class Lapp/hisabat/Mv$Cap;
.super Landroid/widget/LinearLayout;
.source "Mv.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Mv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Cap"
.end annotation


# instance fields
.field final max:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 203
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lapp/hisabat/Mv$Cap;->max:I

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 205
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 206
    iget v0, p0, Lapp/hisabat/Mv$Cap;->max:I

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
