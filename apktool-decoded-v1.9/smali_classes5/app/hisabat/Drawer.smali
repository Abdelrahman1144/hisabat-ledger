.class public Lapp/hisabat/Drawer;
.super Ljava/lang/Object;
.source "Drawer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Drawer$Cap;
    }
.end annotation


# static fields
.field static final BK:Ljava/lang/String; = "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a"

.field static final SUB:Ljava/lang/String; = "\u062f\u0641\u062a\u0631 \u062f\u064a\u0648\u0646 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

.field static final all:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lapp/hisabat/Drawer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final a:Landroid/app/Activity;

.field bk:Landroid/view/View;

.field body:Landroid/widget/LinearLayout;

.field root:Landroid/widget/FrameLayout;

.field sub:Landroid/widget/TextView;

.field theme:Landroid/view/View;

.field xl:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/hisabat/Drawer;->all:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    return-void
.end method

.method static findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 31
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 32
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 33
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 34
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_1

    .line 35
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lapp/hisabat/Drawer;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static install(Landroid/app/Activity;)V
    .locals 9

    .line 44
    :try_start_0
    sget-object v0, Lapp/hisabat/Drawer;->all:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const v1, 0x1020002

    .line 45
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a"

    .line 46
    invoke-static {v1, v2}, Lapp/hisabat/Drawer;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 47
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-nez v3, :cond_1

    goto/16 :goto_0

    .line 48
    :cond_1
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 49
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 50
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/lit8 v6, v4, 0x3

    if-ge v5, v6, :cond_2

    return-void

    .line 51
    :cond_2
    new-instance v5, Lapp/hisabat/Drawer;

    invoke-direct {v5, p0}, Lapp/hisabat/Drawer;-><init>(Landroid/app/Activity;)V

    .line 52
    iput-object v2, v5, Lapp/hisabat/Drawer;->bk:Landroid/view/View;

    add-int/lit8 v6, v4, 0x1

    .line 53
    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    iput-object v6, v5, Lapp/hisabat/Drawer;->theme:Landroid/view/View;

    add-int/lit8 v4, v4, 0x2

    .line 54
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v5, Lapp/hisabat/Drawer;->xl:Landroid/view/View;

    const/16 v4, 0x8

    .line 55
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 56
    iget-object v2, v5, Lapp/hisabat/Drawer;->theme:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 57
    iget-object v2, v5, Lapp/hisabat/Drawer;->xl:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    const-string v2, "\u2630"

    const/high16 v4, 0x41a00000    # 20.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    .line 58
    invoke-static {p0, v2, v4, v6, v7}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const v4, 0x26ffffff

    const/high16 v6, 0x41900000    # 18.0f

    .line 59
    invoke-static {v4, v6, p0}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 60
    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v6, v8, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 61
    new-instance v4, Lapp/hisabat/Drawer$1;

    invoke-direct {v4, p0}, Lapp/hisabat/Drawer$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 63
    invoke-static {p0, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 64
    invoke-virtual {v3, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u062f\u0641\u062a\u0631 \u062f\u064a\u0648\u0646 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    .line 65
    invoke-static {v1, v2}, Lapp/hisabat/Drawer;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v5, Lapp/hisabat/Drawer;->sub:Landroid/widget/TextView;

    .line 66
    invoke-virtual {v0, p0, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    invoke-virtual {v5}, Lapp/hisabat/Drawer;->updateSub()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method act(Landroid/view/View;)Ljava/lang/Runnable;
    .locals 1

    .line 220
    new-instance v0, Lapp/hisabat/Drawer$11;

    invoke-direct {v0, p0, p1}, Lapp/hisabat/Drawer$11;-><init>(Lapp/hisabat/Drawer;Landroid/view/View;)V

    return-object v0
.end method

.method close(Z)V
    .locals 4

    .line 139
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 142
    :try_start_0
    instance-of p1, v0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_1

    move-object p1, v0

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 v1, 0x1

    if-le p1, v1, :cond_1

    .line 143
    move-object p1, v0

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 144
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v2, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr p1, v2

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v1, 0xa0

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v1, Lapp/hisabat/Drawer$4;

    invoke-direct {v1, p0, v0}, Lapp/hisabat/Drawer$4;-><init>(Lapp/hisabat/Drawer;Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 147
    :cond_1
    invoke-static {v0}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 149
    :catchall_0
    invoke-static {v0}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    :goto_0
    const/4 p1, 0x0

    .line 151
    iput-object p1, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    return-void
.end method

.method fill()V
    .locals 11

    .line 174
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 175
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v1, "\u0627\u0644\u062d\u0633\u0627\u0628\u0627\u062a"

    invoke-virtual {p0, v1}, Lapp/hisabat/Drawer;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 177
    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v1}, Lapp/hisabat/Acc;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 178
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    if-nez v2, :cond_1

    .line 195
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v5, "+  \u0625\u0646\u0634\u0627\u0621 \u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    const/4 v6, 0x0

    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v7

    const/4 v8, 0x0

    new-instance v9, Lapp/hisabat/Drawer$8;

    invoke-direct {v9, p0}, Lapp/hisabat/Drawer$8;-><init>(Lapp/hisabat/Drawer;)V

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 203
    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 204
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 205
    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v2, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v5, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v5, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 206
    iget-object v2, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0634\u0627\u0634\u0629 \u0627\u0644\u0628\u062f\u0627\u064a\u0629"

    const/4 v3, 0x0

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    const/4 v5, 0x0

    new-instance v6, Lapp/hisabat/Drawer$14;

    invoke-direct {v6, p0}, Lapp/hisabat/Drawer$14;-><init>(Lapp/hisabat/Drawer;)V

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u062a\u0635\u062f\u064a\u0631 Excel"

    const/4 v3, 0x0

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    const/4 v5, 0x0

    iget-object v1, p0, Lapp/hisabat/Drawer;->xl:Landroid/view/View;

    invoke-virtual {p0, v1}, Lapp/hisabat/Drawer;->act(Landroid/view/View;)Ljava/lang/Runnable;

    move-result-object v6

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0646\u0642\u0644 / \u0646\u0633\u062e \u0643\u0644 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    new-instance v6, Lapp/hisabat/Drawer$9;

    invoke-direct {v6, p0}, Lapp/hisabat/Drawer$9;-><init>(Lapp/hisabat/Drawer;)V

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0627\u0644\u0645\u0638\u0647\u0631"

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    iget-object v1, p0, Lapp/hisabat/Drawer;->theme:Landroid/view/View;

    invoke-virtual {p0, v1}, Lapp/hisabat/Drawer;->act(Landroid/view/View;)Ljava/lang/Runnable;

    move-result-object v6

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a \u0648\u0627\u0633\u062a\u0631\u062c\u0627\u0639"

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    iget-object v1, p0, Lapp/hisabat/Drawer;->bk:Landroid/view/View;

    invoke-virtual {p0, v1}, Lapp/hisabat/Drawer;->act(Landroid/view/View;)Ljava/lang/Runnable;

    move-result-object v6

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a \u0644\u0643\u0644 \u0627\u0644\u062d\u0633\u0627\u0628\u0627\u062a"

    const/4 v3, 0x0

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    const/4 v5, 0x0

    new-instance v6, Lapp/hisabat/Drawer$15;

    invoke-direct {v6, p0}, Lapp/hisabat/Drawer$15;-><init>(Lapp/hisabat/Drawer;)V

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u0627\u0633\u062a\u0631\u062c\u0627\u0639 \u0643\u0644 \u0627\u0644\u062d\u0633\u0627\u0628\u0627\u062a"

    const/4 v3, 0x0

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    const/4 v5, 0x0

    new-instance v6, Lapp/hisabat/Drawer$16;

    invoke-direct {v6, p0}, Lapp/hisabat/Drawer$16;-><init>(Lapp/hisabat/Drawer;)V

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result v0

    .line 214
    iget-object v1, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    const-string v3, "\u0642\u0641\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0628\u0627\u0644\u0628\u0635\u0645\u0629"

    if-eqz v0, :cond_0

    const-string v0, "\u0645\u0641\u0639\u0651\u0644"

    goto :goto_1

    :cond_0
    const-string v0, "\u0645\u062a\u0648\u0642\u0641"

    :goto_1
    move-object v4, v0

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v5

    const/4 v6, 0x0

    new-instance v7, Lapp/hisabat/Drawer$10;

    invoke-direct {v7, p0}, Lapp/hisabat/Drawer$10;-><init>(Lapp/hisabat/Drawer;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 178
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/hisabat/Acc$A;

    .line 179
    iget-object v4, v2, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 180
    iget-object v6, v2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    const/4 v7, 0x0

    if-eqz v9, :cond_2

    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v4

    goto :goto_2

    :cond_2
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    :goto_2
    move v8, v4

    new-instance v10, Lapp/hisabat/Drawer$6;

    invoke-direct {v10, p0, v2}, Lapp/hisabat/Drawer$6;-><init>(Lapp/hisabat/Drawer;Lapp/hisabat/Acc$A;)V

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 183
    iget-object v5, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v6

    const/4 v7, 0x0

    const-string v8, "\u270e"

    const/high16 v9, 0x41880000    # 17.0f

    invoke-static {v5, v8, v9, v6, v7}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 184
    iget-object v6, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v6, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v8, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v9, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v5, v3, v6, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    new-instance v3, Lapp/hisabat/Drawer$7;

    invoke-direct {v3, p0, v2}, Lapp/hisabat/Drawer$7;-><init>(Lapp/hisabat/Drawer;Lapp/hisabat/Acc$A;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v2, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0
.end method

.method item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 8

    .line 161
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 162
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 163
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 164
    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v6, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v7, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 165
    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {v2, p1, v4, p3, p4}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 166
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p3, v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_0

    .line 167
    iget-object p1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result p3

    invoke-static {p1, p2, v3, p3, v1}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    if-eqz p4, :cond_2

    .line 168
    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result p1

    sget-boolean p2, Lapp/hisabat/Th;->dark:Z

    if-eqz p2, :cond_1

    const/16 p2, 0x33

    goto :goto_0

    :cond_1
    const/16 p2, 0x1a

    :goto_0
    invoke-static {p1, p2}, Lapp/hisabat/Skin;->tint(II)I

    move-result p1

    iget-object p2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {p1, v3, p2}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v1, v3, p1}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p5, :cond_3

    .line 169
    new-instance p1, Lapp/hisabat/Drawer$5;

    invoke-direct {p1, p0, p5}, Lapp/hisabat/Drawer$5;-><init>(Lapp/hisabat/Drawer;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    return-object v0
.end method

.method label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 155
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v1

    const/4 v2, 0x1

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v0, p1, v3, v1, v2}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 156
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v3, v1}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method open()V
    .locals 13

    .line 90
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 91
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    .line 92
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 93
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 94
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 95
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    .line 96
    iget-object v0, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    new-instance v3, Lapp/hisabat/Drawer$2;

    invoke-direct {v3, p0}, Lapp/hisabat/Drawer$2;-><init>(Lapp/hisabat/Drawer;)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 102
    new-instance v0, Landroid/view/View;

    iget-object v3, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x59000000

    .line 103
    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 104
    new-instance v3, Lapp/hisabat/Drawer$3;

    invoke-direct {v3, p0}, Lapp/hisabat/Drawer$3;-><init>(Lapp/hisabat/Drawer;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v3, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 107
    iget-object v3, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 108
    iget-object v4, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v6, 0x43860000    # 268.0f

    invoke-static {v4, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v0, v0

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v6

    float-to-int v0, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 109
    new-instance v4, Lapp/hisabat/Drawer$Cap;

    iget-object v6, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    int-to-float v3, v3

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-direct {v4, v6, v3}, Lapp/hisabat/Drawer$Cap;-><init>(Landroid/content/Context;I)V

    .line 110
    invoke-virtual {v4, v2}, Lapp/hisabat/Drawer$Cap;->setOrientation(I)V

    .line 111
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v3

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v6

    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v8, 0x41c00000    # 24.0f

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v3, v6, v8, v9, v7}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Lapp/hisabat/Drawer$Cap;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    iget-object v3, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v3, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Lapp/hisabat/Drawer$Cap;->setElevation(F)V

    .line 113
    invoke-virtual {v4, v2}, Lapp/hisabat/Drawer$Cap;->setClickable(Z)V

    .line 114
    invoke-virtual {v4, v2}, Lapp/hisabat/Drawer$Cap;->setLayoutDirection(I)V

    .line 115
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v7, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v9, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v9, v10}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v10, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v11, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v11, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 118
    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const-string v9, "\u062d\u0633\u0627\u0628\u0627\u062a"

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v10

    invoke-static {v7, v9, v8, v10, v2}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v7}, Lapp/hisabat/Drawer$Cap;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 122
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    .line 123
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    iget-object v2, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v7, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v10, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v11, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v11, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v7, v1, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    iget-object v1, p0, Lapp/hisabat/Drawer;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v5, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v1}, Lapp/hisabat/Drawer$Cap;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x13

    invoke-direct {v1, v0, v9, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 128
    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v2, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 129
    iget-object v2, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-virtual {p0}, Lapp/hisabat/Drawer;->fill()V

    .line 131
    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    iget-object v2, p0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    invoke-static {v1, v2}, Lapp/hisabat/Gate;->attach(Landroid/app/Activity;Landroid/view/View;)V

    .line 132
    iget-object v1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v1, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v4, v0}, Lapp/hisabat/Drawer$Cap;->setTranslationX(F)V

    .line 133
    invoke-virtual {v4}, Lapp/hisabat/Drawer$Cap;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method switchTo(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 229
    invoke-virtual {p0, v0}, Lapp/hisabat/Drawer;->close(Z)V

    .line 230
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 231
    :cond_0
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lapp/hisabat/Acc;->setCur(Landroid/content/Context;Ljava/lang/String;)V

    .line 232
    iget-object p1, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method toggleLock()V
    .locals 5

    .line 236
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    new-instance v1, Lapp/hisabat/Drawer$12;

    invoke-direct {v1, p0}, Lapp/hisabat/Drawer$12;-><init>(Lapp/hisabat/Drawer;)V

    const-string v2, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0642\u0641\u0644"

    const-string v3, "\u0625\u064a\u0642\u0627\u0641 \u0642\u0641\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0628\u0627\u0644\u0628\u0635\u0645\u0629\u061f"

    const-string v4, "\u0625\u064a\u0642\u0627\u0641"

    invoke-static {v0, v2, v3, v4, v1}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    return-void

    .line 242
    :cond_0
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Bio;->ready(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 243
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0628\u0635\u0645\u0629 \u0623\u0648 \u0642\u0641\u0644 \u0634\u0627\u0634\u0629 \u0645\u0641\u0639\u0651\u0644 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 246
    :cond_1
    iget-object v0, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    new-instance v1, Lapp/hisabat/Drawer$13;

    invoke-direct {v1, p0}, Lapp/hisabat/Drawer$13;-><init>(Lapp/hisabat/Drawer;)V

    const-string v2, "\u062a\u0641\u0639\u064a\u0644 \u0642\u0641\u0644 \u062d\u0633\u0627\u0628\u0627\u062a"

    invoke-static {v0, v2, v1}, Lapp/hisabat/Bio;->auth(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V

    return-void
.end method

.method updateSub()V
    .locals 3

    .line 74
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/Drawer;->sub:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062d\u0633\u0627\u0628: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v2}, Lapp/hisabat/Acc;->cur(Landroid/content/Context;)Lapp/hisabat/Acc$A;

    move-result-object v2

    iget-object v2, v2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
