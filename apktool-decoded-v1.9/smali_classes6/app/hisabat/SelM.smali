.class public Lapp/hisabat/SelM;
.super Ljava/lang/Object;
.source "SelM.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Lapp/hisabat/MainActivity;)V
    .locals 6

    .line 13
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    if-eqz v0, :cond_1

    .line 14
    invoke-virtual {v0}, Landroid/widget/ListView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    .line 15
    sget-object v1, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    if-eqz v1, :cond_0

    sget-object v1, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    iget-object v1, v1, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    if-eq v1, p0, :cond_1

    .line 16
    :cond_0
    new-instance v1, Lapp/hisabat/MSel;

    invoke-direct {v1, p0, v0}, Lapp/hisabat/MSel;-><init>(Lapp/hisabat/MainActivity;Landroid/widget/ListView;)V

    .line 17
    sput-object v1, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    .line 18
    invoke-virtual {v0}, Landroid/widget/ListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Lapp/hisabat/MSel;->setup(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    const v0, 0x1020002

    .line 23
    :try_start_1
    invoke-virtual {p0, v0}, Lapp/hisabat/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a"

    .line 24
    invoke-static {v0, v1}, Lapp/hisabat/Drawer;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 25
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 26
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const-string v1, "\u062a\u062d\u062f\u064a\u062f"

    const/high16 v2, 0x41500000    # 13.0f

    const/4 v3, -0x1

    const/4 v4, 0x1

    .line 27
    invoke-static {p0, v1, v2, v3, v4}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x26ffffff

    const/high16 v3, 0x41900000    # 18.0f

    .line 28
    invoke-static {v2, v3, p0}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 29
    invoke-static {p0, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    .line 30
    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 31
    invoke-virtual {v1, v2, v5, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 32
    new-instance v2, Lapp/hisabat/SelM$1;

    invoke-direct {v2, p0}, Lapp/hisabat/SelM$1;-><init>(Lapp/hisabat/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 36
    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 37
    invoke-virtual {v0, v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    return-void
.end method
