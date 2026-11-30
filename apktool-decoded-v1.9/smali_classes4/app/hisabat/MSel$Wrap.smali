.class Lapp/hisabat/MSel$Wrap;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/MSel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Wrap"
.end annotation


# instance fields
.field final d:Landroid/widget/ListAdapter;

.field final obs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/database/DataSetObserver;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lapp/hisabat/MSel;


# direct methods
.method constructor <init>(Lapp/hisabat/MSel;Landroid/widget/ListAdapter;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lapp/hisabat/MSel$Wrap;->obs:Ljava/util/List;

    .line 206
    iput-object p2, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    .line 207
    new-instance p1, Lapp/hisabat/MSel$Wrap$1;

    invoke-direct {p1, p0}, Lapp/hisabat/MSel$Wrap$1;-><init>(Lapp/hisabat/MSel$Wrap;)V

    invoke-interface {p2, p1}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .line 217
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result v0

    return v0
.end method

.method changed()V
    .locals 2

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lapp/hisabat/MSel$Wrap;->obs:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/database/DataSetObserver;

    invoke-virtual {v1}, Landroid/database/DataSetObserver;->onChanged()V

    goto :goto_0
.end method

.method public getCount()I
    .locals 1

    .line 219
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 220
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 221
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 223
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 230
    iget-object p2, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0, p3}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 231
    iget-object p3, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    iget-boolean p3, p3, Lapp/hisabat/MSel;->mode:Z

    if-eqz p3, :cond_2

    instance-of p3, p2, Landroid/widget/FrameLayout;

    if-eqz p3, :cond_2

    .line 232
    iget-object p3, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    iget-object p3, p3, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {v0, p1}, Lapp/hisabat/MSel;->idAt(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    .line 233
    move-object p3, p2

    check-cast p3, Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    .line 234
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 236
    iget-object v2, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-virtual {v2, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v2

    invoke-static {v1, v2}, Lapp/hisabat/MSel;->padEnd(Landroid/view/View;I)V

    .line 238
    :cond_0
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    iget-object v2, v2, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x11

    .line 239
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 240
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, -0x1

    .line 241
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 242
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v3, 0x1

    .line 243
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p1, :cond_1

    const p1, -0xf08992

    .line 245
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const-string p1, "\u2713"

    .line 246
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const v3, 0x330f766e

    invoke-direct {p1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p3, p1}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 249
    :cond_1
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 250
    iget-object p1, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {p1, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result p1

    const v3, -0x655a4f

    invoke-virtual {v2, p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const-string p1, ""

    .line 251
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 254
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v2, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v2

    iget-object v4, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {v4, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v3

    invoke-direct {p1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v2, 0x800015

    .line 255
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 256
    iget-object v2, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v2

    iget-object v4, p0, Lapp/hisabat/MSel$Wrap;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {v4, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v0, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 257
    invoke-virtual {p3, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-object p2
.end method

.method public getViewTypeCount()I
    .locals 1

    .line 224
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getViewTypeCount()I

    move-result v0

    return v0
.end method

.method public hasStableIds()Z
    .locals 1

    .line 222
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->hasStableIds()Z

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 225
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 218
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->d:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result p1

    return p1
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 226
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->obs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap;->obs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
