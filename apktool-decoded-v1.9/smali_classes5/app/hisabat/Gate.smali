.class public Lapp/hisabat/Gate;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Gate$Str;
    }
.end annotation


# static fields
.field static final CHOOSE_AGAIN:J = 0x1b7740L

.field static final GRACE:J = 0x7530L

.field static authing:Z

.field static final choosers:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static chosen:Z

.field static inited:Z

.field static lastHome:J

.field static leftAt:J

.field static locked:Z

.field static final locks:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static started:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/hisabat/Gate;->locks:Ljava/util/WeakHashMap;

    .line 32
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/hisabat/Gate;->choosers:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attach(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    const v0, 0x1020002

    .line 133
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 134
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method static choose(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 330
    sput-boolean v0, Lapp/hisabat/Gate;->chosen:Z

    .line 331
    invoke-static {p0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 332
    invoke-static {p0, p1}, Lapp/hisabat/Acc;->setCur(Landroid/content/Context;Ljava/lang/String;)V

    .line 333
    sget-object p1, Lapp/hisabat/Gate;->choosers:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    .line 334
    invoke-static {p0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lapp/hisabat/Drawer;->install(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method static detach(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 140
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 111
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static goHome(Landroid/app/Activity;)V
    .locals 6

    .line 101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 102
    sget-wide v2, Lapp/hisabat/Gate;->lastHome:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 103
    :cond_0
    sput-wide v0, Lapp/hisabat/Gate;->lastHome:J

    .line 104
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/hisabat/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 106
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 108
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 38
    :try_start_0
    sget-boolean v0, Lapp/hisabat/Gate;->inited:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 40
    instance-of v0, p0, Landroid/app/Application;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 41
    sput-boolean v0, Lapp/hisabat/Gate;->inited:Z

    .line 42
    invoke-static {p0}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Lapp/hisabat/Gate;->locked:Z

    const/4 v0, 0x0

    .line 43
    sput-boolean v0, Lapp/hisabat/Gate;->chosen:Z

    .line 44
    check-cast p0, Landroid/app/Application;

    new-instance v0, Lapp/hisabat/Gate;

    invoke-direct {v0}, Lapp/hisabat/Gate;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method static nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V
    .locals 4

    .line 340
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 341
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    const v3, -0xe0d6cd

    .line 342
    invoke-static {p0, p1, v2, v3, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u0627\u0633\u0645 \u0627\u0644\u062d\u0633\u0627\u0628"

    const/16 v1, 0x2001

    .line 343
    invoke-static {p0, p1, v1}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    .line 344
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 345
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 346
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 347
    invoke-static {p0, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 348
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string p2, "\u062d\u0641\u0638"

    const v3, -0xf08992

    .line 349
    invoke-static {p0, p2, v3, v1}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object p2

    .line 350
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 351
    invoke-static {p0, v1}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 352
    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    invoke-static {p0, v0}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    .line 354
    new-instance v1, Lapp/hisabat/Gate$9;

    invoke-direct {v1, p1, p0, v0, p3}, Lapp/hisabat/Gate$9;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;Lapp/hisabat/Gate$Str;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static present(Landroid/app/Activity;)V
    .locals 1

    .line 86
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 87
    :cond_0
    sget-boolean v0, Lapp/hisabat/Gate;->locked:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lapp/hisabat/Gate;->showLock(Landroid/app/Activity;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 88
    sput-boolean v0, Lapp/hisabat/Gate;->locked:Z

    .line 89
    instance-of v0, p0, Lapp/hisabat/MainActivity;

    if-eqz v0, :cond_3

    .line 90
    sget-boolean v0, Lapp/hisabat/Gate;->chosen:Z

    if-nez v0, :cond_2

    invoke-static {p0}, Lapp/hisabat/Gate;->showChooser(Landroid/app/Activity;)V

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lapp/hisabat/Drawer;->install(Landroid/app/Activity;)V

    goto :goto_0

    .line 91
    :cond_3
    sget-boolean v0, Lapp/hisabat/Gate;->chosen:Z

    if-nez v0, :cond_4

    .line 92
    invoke-static {p0}, Lapp/hisabat/Gate;->goHome(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_0
    return-void
.end method

.method static shell(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;
    .locals 1

    .line 114
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const p0, -0x110e0c

    .line 115
    invoke-static {p0}, Lapp/hisabat/Th;->bg(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 p0, 0x1

    .line 116
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 117
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 118
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    .line 119
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 120
    new-instance p0, Lapp/hisabat/Gate$1;

    invoke-direct {p0, p1}, Lapp/hisabat/Gate$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-object v0
.end method

.method static showChooser(Landroid/app/Activity;)V
    .locals 19

    move-object/from16 v0, p0

    .line 205
    sget-object v1, Lapp/hisabat/Gate;->choosers:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 206
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 207
    :cond_0
    new-instance v1, Lapp/hisabat/Gate$5;

    invoke-direct {v1, v0}, Lapp/hisabat/Gate$5;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1}, Lapp/hisabat/Gate;->shell(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v1

    .line 208
    invoke-static {}, Lapp/hisabat/Skin;->BG()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 209
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 210
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v4, 0x0

    .line 211
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 212
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 213
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x11

    .line 214
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41b00000    # 22.0f

    .line 215
    invoke-static {v0, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41e00000    # 28.0f

    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v5, v8, v10, v7, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 216
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v8, 0x42300000    # 44.0f

    .line 217
    invoke-static {v0, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    sub-int/2addr v7, v8

    const/high16 v8, 0x43d20000    # 420.0f

    invoke-static {v0, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const-string v8, "\u062d"

    const/high16 v10, 0x42080000    # 34.0f

    const/4 v11, -0x1

    .line 218
    invoke-static {v0, v8, v10, v11, v3}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 219
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v10, 0x4

    .line 220
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    const v12, -0xf08992

    const v13, -0xeb475a

    .line 221
    invoke-static {v12, v13}, Lapp/hisabat/Skin;->c(II)I

    move-result v14

    const v15, -0xecb1b6

    invoke-static {v15, v12}, Lapp/hisabat/Skin;->c(II)I

    move-result v15

    const/high16 v12, 0x41d00000    # 26.0f

    invoke-static {v14, v15, v12, v0}, Lapp/hisabat/Skin;->grad(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    sget-boolean v14, Lapp/hisabat/Th;->dark:Z

    const/high16 v15, 0x40c00000    # 6.0f

    if-eqz v14, :cond_1

    const/4 v14, 0x0

    goto :goto_0

    :cond_1
    invoke-static {v0, v15}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    :goto_0
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setElevation(F)V

    .line 223
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x42980000    # 76.0f

    invoke-static {v0, v15}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v15}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v14, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41800000    # 16.0f

    .line 224
    invoke-static {v0, v13}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 225
    invoke-virtual {v5, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v8, "\u062d\u0633\u0627\u0628\u0627\u062a"

    .line 226
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v14

    invoke-static {v0, v8, v9, v14, v3}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 227
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 228
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Acc;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v8, "\u0623\u0646\u0634\u0626 \u062d\u0633\u0627\u0628\u0643 \u0627\u0644\u0623\u0648\u0644"

    goto :goto_1

    :cond_2
    const-string v8, "\u0634\u0648 \u0628\u062f\u0643 \u062a\u0641\u062a\u062d\u061f"

    :goto_1
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v9

    const/high16 v15, 0x41700000    # 15.0f

    invoke-static {v0, v8, v15, v9, v4}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 230
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 231
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 232
    invoke-static {v0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 233
    invoke-static {v0, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 234
    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 236
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Acc;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    .line 237
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/high16 v12, 0x41900000    # 18.0f

    const/high16 v14, 0x41a00000    # 20.0f

    const/high16 v15, 0x41600000    # 14.0f

    if-nez v9, :cond_9

    const-string v4, "+  \u0625\u0646\u0634\u0627\u0621 \u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    .line 277
    invoke-static {v0, v4, v13, v11, v3}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 278
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 279
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    const v8, -0xf08992

    const v9, -0xeb475a

    .line 280
    invoke-static {v8, v9}, Lapp/hisabat/Skin;->c(II)I

    move-result v9

    const v13, -0xf26b78

    invoke-static {v13, v8}, Lapp/hisabat/Skin;->c(II)I

    move-result v8

    invoke-static {v9, v8, v14, v0}, Lapp/hisabat/Skin;->grad(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    sget-boolean v8, Lapp/hisabat/Th;->dark:Z

    if-eqz v8, :cond_3

    const/4 v8, 0x0

    goto :goto_3

    :cond_3
    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v0, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    :goto_3
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setElevation(F)V

    .line 282
    invoke-static {v0, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41700000    # 15.0f

    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v4, v8, v13, v12, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 283
    new-instance v8, Lapp/hisabat/Gate$7;

    invoke-direct {v8, v0}, Lapp/hisabat/Gate$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 291
    invoke-static {v0, v12}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 292
    invoke-virtual {v5, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 293
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v8

    const-string v12, "\u0627\u0644\u0645\u0638\u0647\u0631"

    invoke-static {v0, v12, v4, v8, v3}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 294
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 295
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 296
    invoke-static {v0, v14}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v9, 0x41000000    # 8.0f

    .line 297
    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 298
    invoke-virtual {v5, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 300
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v9, 0x3

    new-array v9, v9, [I

    aput v3, v9, v8

    const/4 v12, 0x2

    aput v12, v9, v3

    const-string v12, "\u062f\u0627\u0643\u0646"

    const-string v13, "\u062a\u0644\u0642\u0627\u0626\u064a"

    const-string v14, "\u0641\u0627\u062a\u062d"

    .line 302
    filled-new-array {v14, v12, v13}, [Ljava/lang/String;

    move-result-object v16

    const-string v12, "hisabat_theme"

    .line 303
    invoke-virtual {v0, v12, v8}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    const-string v13, "mode"

    invoke-interface {v12, v13, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    const/4 v8, 0x0

    :goto_4
    const/4 v13, 0x3

    if-lt v8, v13, :cond_4

    .line 322
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    sget-object v2, Lapp/hisabat/Gate;->choosers:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    invoke-static {v0, v1}, Lapp/hisabat/Gate;->attach(Landroid/app/Activity;Landroid/view/View;)V

    return-void

    .line 305
    :cond_4
    aget v13, v9, v8

    if-ne v12, v13, :cond_5

    move v14, v3

    goto :goto_5

    :cond_5
    const/4 v14, 0x0

    .line 307
    :goto_5
    aget-object v11, v16, v8

    if-eqz v14, :cond_6

    const/4 v3, -0x1

    goto :goto_6

    :cond_6
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v17

    move/from16 v3, v17

    :goto_6
    invoke-static {v0, v11, v15, v3, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 308
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 309
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 310
    invoke-static {v0, v11}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v0, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v18, v1

    invoke-static {v0, v11}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v10, v15, v1, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v14, :cond_7

    .line 311
    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v1

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v1, v6, v0}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_7
    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v1

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v1, v10, v6, v11, v0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    :goto_7
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 312
    new-instance v1, Lapp/hisabat/Gate$8;

    invoke-direct {v1, v0, v13}, Lapp/hisabat/Gate$8;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 318
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/4 v10, -0x2

    invoke-direct {v1, v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v8, :cond_8

    const/high16 v6, 0x41000000    # 8.0f

    .line 319
    invoke-static {v0, v6}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 320
    :cond_8
    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, v18

    const/4 v3, 0x1

    const/16 v6, 0x11

    const/4 v10, 0x4

    const/4 v11, -0x1

    const/high16 v15, 0x41600000    # 14.0f

    goto/16 :goto_4

    :cond_9
    move-object/from16 v18, v1

    const v9, -0xeb475a

    const/high16 v10, 0x41700000    # 15.0f

    const v11, -0xf08992

    .line 237
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/hisabat/Acc$A;

    .line 238
    iget-object v3, v1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 239
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v15, 0x10

    .line 240
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v3, :cond_a

    .line 241
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v15

    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v9

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-static {v15, v9, v14, v10, v0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    goto :goto_8

    :cond_a
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v9

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v10

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v9, v10, v14, v15, v0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    :goto_8
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    sget-boolean v9, Lapp/hisabat/Th;->dark:Z

    if-eqz v9, :cond_b

    const/4 v9, 0x0

    goto :goto_9

    :cond_b
    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    :goto_9
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 243
    invoke-static {v0, v13}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v0, v10}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v13}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v10}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v6, v9, v14, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 244
    iget-object v9, v1, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-static {v9}, Lapp/hisabat/Skin;->initial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x41980000    # 19.0f

    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v11

    const/4 v14, 0x1

    invoke-static {v0, v9, v10, v11, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0x11

    .line 245
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v11, 0x4

    .line 246
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 247
    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v11

    sget-boolean v14, Lapp/hisabat/Th;->dark:Z

    if-eqz v14, :cond_c

    const/16 v14, 0x33

    goto :goto_a

    :cond_c
    const/16 v14, 0x1f

    :goto_a
    invoke-static {v11, v14}, Lapp/hisabat/Skin;->tint(II)I

    move-result v11

    invoke-static {v11}, Lapp/hisabat/Skin;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42380000    # 46.0f

    invoke-static {v0, v14}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v15, 0x42380000    # 46.0f

    invoke-static {v0, v15}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 250
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    iget-object v14, v1, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v15

    invoke-static {v0, v14, v12, v15, v11}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    iget-object v11, v1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-static {v0, v11}, Lapp/hisabat/Acc;->customers(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    if-gez v11, :cond_d

    const-string v11, ""

    goto :goto_b

    .line 253
    :cond_d
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, " \u0639\u0645\u064a\u0644"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 254
    :goto_b
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_e

    .line 255
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40000000    # 2.0f

    .line 256
    invoke-static {v0, v15}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v15, 0x41500000    # 13.0f

    .line 257
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v10

    const/4 v13, 0x0

    invoke-static {v0, v11, v15, v10, v13}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c

    :cond_e
    const/4 v13, 0x0

    const/4 v14, -0x2

    .line 259
    :goto_c
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v13, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 260
    invoke-static {v0, v11}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 261
    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v3, :cond_10

    const/high16 v3, 0x41300000    # 11.0f

    .line 263
    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v9

    const-string v10, "\u0622\u062e\u0631 \u062d\u0633\u0627\u0628"

    const/4 v11, 0x1

    invoke-static {v0, v10, v3, v9, v11}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v9, 0x4

    .line 264
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 265
    invoke-static {}, Lapp/hisabat/Skin;->TEAL()I

    move-result v10

    sget-boolean v12, Lapp/hisabat/Th;->dark:Z

    if-eqz v12, :cond_f

    const/16 v12, 0x33

    goto :goto_d

    :cond_f
    const/16 v12, 0x1f

    :goto_d
    invoke-static {v10, v12}, Lapp/hisabat/Skin;->tint(II)I

    move-result v10

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v10, v12, v0}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v10, 0x41100000    # 9.0f

    .line 266
    invoke-static {v0, v10}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x40400000    # 3.0f

    invoke-static {v0, v13}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v10}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v0, v14}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v3, v12, v13, v10, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 267
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 268
    invoke-static {v0, v13}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 269
    invoke-virtual {v6, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e

    :cond_10
    const/4 v9, 0x4

    const/4 v11, 0x1

    const/4 v12, -0x2

    :goto_e
    const-string v3, "\u2039"

    .line 271
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v10

    const/high16 v13, 0x41d00000    # 26.0f

    const/4 v14, 0x0

    invoke-static {v0, v3, v13, v10, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v3, Lapp/hisabat/Gate$6;

    invoke-direct {v3, v0, v1}, Lapp/hisabat/Gate$6;-><init>(Landroid/app/Activity;Lapp/hisabat/Acc$A;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 274
    invoke-static {v0, v3}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 275
    invoke-virtual {v5, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v10, v9

    move v3, v11

    move v14, v12

    move v12, v13

    move-object/from16 v1, v18

    const/16 v6, 0x11

    const/4 v11, -0x1

    const/high16 v13, 0x41800000    # 16.0f

    const/high16 v15, 0x41700000    # 15.0f

    goto/16 :goto_2
.end method

.method static showLock(Landroid/app/Activity;)V
    .locals 12

    .line 148
    sget-object v0, Lapp/hisabat/Gate;->locks:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 149
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 150
    :cond_0
    new-instance v1, Lapp/hisabat/Gate$2;

    invoke-direct {v1, p0}, Lapp/hisabat/Gate$2;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v1}, Lapp/hisabat/Gate;->shell(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v1

    .line 151
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 152
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x11

    .line 153
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41e00000    # 28.0f

    .line 154
    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v2, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v6, 0x42600000    # 56.0f

    const v7, -0xe0d6cd

    const-string v8, "\ud83d\udd12"

    const/4 v9, 0x0

    .line 155
    invoke-static {p0, v8, v6, v7, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 156
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 157
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "\u062d\u0633\u0627\u0628\u0627\u062a"

    const v7, -0xf08992

    .line 158
    invoke-static {p0, v6, v5, v7, v3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 159
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 160
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41700000    # 15.0f

    const v6, -0x84786c

    const-string v11, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0645\u0642\u0641\u0644"

    .line 161
    invoke-static {p0, v11, v3, v6, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 162
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 163
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u0641\u062a\u062d \u0628\u0627\u0644\u0628\u0635\u0645\u0629"

    .line 164
    invoke-static {p0, v3, v7, v8}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v3

    .line 165
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 166
    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 167
    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v5, Lapp/hisabat/Gate$3;

    invoke-direct {v5, p0}, Lapp/hisabat/Gate$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v8, v10, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    invoke-static {p0, v1}, Lapp/hisabat/Gate;->attach(Landroid/app/Activity;Landroid/view/View;)V

    .line 172
    invoke-static {p0}, Lapp/hisabat/Gate;->startAuth(Landroid/app/Activity;)V

    return-void
.end method

.method static startAuth(Landroid/app/Activity;)V
    .locals 2

    .line 176
    sget-boolean v0, Lapp/hisabat/Gate;->authing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 177
    sput-boolean v0, Lapp/hisabat/Gate;->authing:Z

    .line 178
    new-instance v0, Lapp/hisabat/Gate$4;

    invoke-direct {v0, p0}, Lapp/hisabat/Gate$4;-><init>(Landroid/app/Activity;)V

    const-string v1, "\u0641\u062a\u062d \u062d\u0633\u0627\u0628\u0627\u062a"

    invoke-static {p0, v1, v0}, Lapp/hisabat/Bio;->auth(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 51
    :try_start_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p2, v0, :cond_0

    invoke-static {p1}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Activity;->setRecentsScreenshotEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 68
    invoke-static {p1}, Lapp/hisabat/Gate;->present(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 6

    .line 58
    :try_start_0
    sget v0, Lapp/hisabat/Gate;->started:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lapp/hisabat/Gate;->started:I

    if-ne v0, v1, :cond_1

    .line 59
    sget-wide v2, Lapp/hisabat/Gate;->leftAt:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lapp/hisabat/Gate;->leftAt:J

    sub-long/2addr v2, v4

    .line 61
    invoke-static {p1}, Lapp/hisabat/Acc;->lockOn(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v4, 0x7530

    cmp-long p1, v2, v4

    if-lez p1, :cond_0

    sput-boolean v1, Lapp/hisabat/Gate;->locked:Z

    :cond_0
    const-wide/32 v0, 0x1b7740

    cmp-long p1, v2, v0

    if-lez p1, :cond_1

    const/4 p1, 0x0

    .line 62
    sput-boolean p1, Lapp/hisabat/Gate;->chosen:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 2

    .line 73
    :try_start_0
    sget p1, Lapp/hisabat/Gate;->started:I

    add-int/lit8 p1, p1, -0x1

    sput p1, Lapp/hisabat/Gate;->started:I

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    .line 74
    sput p1, Lapp/hisabat/Gate;->started:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lapp/hisabat/Gate;->leftAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
