.class Lapp/hisabat/Sel$Wrap;
.super Ljava/lang/Object;
.source "Sel.java"

# interfaces
.implements Landroid/widget/WrapperListAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Sel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Wrap"
.end annotation


# instance fields
.field final d:Landroid/widget/ListAdapter;

.field final obs:Landroid/database/DataSetObservable;

.field final synthetic this$0:Lapp/hisabat/Sel;


# direct methods
.method constructor <init>(Lapp/hisabat/Sel;Landroid/widget/ListAdapter;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    new-instance p1, Landroid/database/DataSetObservable;

    invoke-direct {p1}, Landroid/database/DataSetObservable;-><init>()V

    iput-object p1, p0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    .line 226
    iput-object p2, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    .line 227
    new-instance p1, Lapp/hisabat/Sel$Wrap$1;

    invoke-direct {p1, p0}, Lapp/hisabat/Sel$Wrap$1;-><init>(Lapp/hisabat/Sel$Wrap;)V

    invoke-interface {p2, p1}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .line 234
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result v0

    return v0
.end method

.method changed()V
    .locals 1

    .line 232
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    invoke-virtual {v0}, Landroid/database/DataSetObservable;->notifyChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 238
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 239
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 240
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 242
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 246
    iget-object p2, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0, p3}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 247
    iget-object p3, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    iget-boolean p3, p3, Lapp/hisabat/Sel;->mode:Z

    if-eqz p3, :cond_2

    instance-of p3, p2, Landroid/widget/FrameLayout;

    if-eqz p3, :cond_2

    .line 248
    iget-object p3, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    iget-object p3, p3, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {v0, p1}, Lapp/hisabat/Sel;->idAt(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    .line 249
    move-object p3, p2

    check-cast p3, Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    iget-object v5, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-virtual {v5, v6}, Lapp/hisabat/Sel;->dp(F)I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPaddingRelative(IIII)V

    .line 250
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    iget-object v1, v1, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 251
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 252
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, -0x1

    .line 253
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    .line 255
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    const p1, -0xf08992

    .line 257
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const-string p1, "\u2713"

    .line 258
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const v3, 0x330f766e

    invoke-direct {p1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p3, p1}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 261
    :cond_1
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 262
    iget-object p1, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {p1, v3}, Lapp/hisabat/Sel;->dp(F)I

    move-result p1

    const v3, -0x655a4f

    invoke-virtual {v1, p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const-string p1, ""

    .line 263
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 266
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v1, v3}, Lapp/hisabat/Sel;->dp(F)I

    move-result v1

    iget-object v4, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {v4, v3}, Lapp/hisabat/Sel;->dp(F)I

    move-result v3

    invoke-direct {p1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v1, 0x800015

    .line 267
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 268
    iget-object v1, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Lapp/hisabat/Sel;->dp(F)I

    move-result v1

    iget-object v4, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Lapp/hisabat/Sel;->dp(F)I

    move-result v4

    iget-object v5, p0, Lapp/hisabat/Sel$Wrap;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {v5, v3}, Lapp/hisabat/Sel;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 269
    invoke-virtual {p3, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-object p2
.end method

.method public getViewTypeCount()I
    .locals 1

    .line 243
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getViewTypeCount()I

    move-result v0

    return v0
.end method

.method public getWrappedAdapter()Landroid/widget/ListAdapter;
    .locals 1

    .line 233
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public hasStableIds()Z
    .locals 1

    .line 241
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->hasStableIds()Z

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 244
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 235
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result p1

    return p1
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 236
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    invoke-virtual {v0, p1}, Landroid/database/DataSetObservable;->registerObserver(Ljava/lang/Object;)V

    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 237
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    invoke-virtual {v0, p1}, Landroid/database/DataSetObservable;->unregisterObserver(Ljava/lang/Object;)V

    return-void
.end method
