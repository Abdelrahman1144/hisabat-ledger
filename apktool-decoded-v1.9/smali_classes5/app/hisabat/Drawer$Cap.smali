.class Lapp/hisabat/Drawer$Cap;
.super Landroid/widget/LinearLayout;
.source "Drawer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Drawer;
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

    .line 81
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lapp/hisabat/Drawer$Cap;->max:I

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 83
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 84
    iget v0, p0, Lapp/hisabat/Drawer$Cap;->max:I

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
