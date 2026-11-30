.class public Lapp/hisabat/Skin;
.super Ljava/lang/Object;
.source "Skin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Skin$Mag;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static BG()I
    .locals 2

    const v0, -0xc0907

    const v1, -0xeee9e4

    .line 28
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static HEAD1()I
    .locals 2

    const v0, -0xf08992

    const v1, -0xf4b5bb

    .line 34
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static HEAD2()I
    .locals 2

    const v0, -0xeea1a7

    const v1, -0xf5cace

    .line 35
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static INK()I
    .locals 2

    const v0, -0xf0e8d6

    const v1, -0x171310

    .line 30
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static LINE()I
    .locals 2

    const v0, -0x1a1510

    const v1, -0xd9cec4

    .line 32
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static MUTED()I
    .locals 2

    const v0, -0x9b8b75

    const v1, -0x6c5e50

    .line 31
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static OWE()I
    .locals 2

    const v0, -0xea7fc3

    const v1, -0xb52180

    .line 37
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static OWED()I
    .locals 2

    const v0, -0x3dbef4

    const v1, -0x46dc4

    .line 36
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static SURF()I
    .locals 2

    const/4 v0, -0x1

    const v1, -0xe5ddd5

    .line 29
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method static TEAL()I
    .locals 2

    const v0, -0xf08992

    const v1, -0xd22b41

    .line 33
    invoke-static {v0, v1}, Lapp/hisabat/Skin;->c(II)I

    move-result v0

    return v0
.end method

.method public static apply(Lapp/hisabat/MainActivity;)V
    .locals 14

    .line 199
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    .line 200
    invoke-virtual {v0}, Landroid/widget/ListView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 201
    invoke-static {}, Lapp/hisabat/Skin;->BG()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/high16 v4, 0x41d00000    # 26.0f

    const/4 v5, 0x2

    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v8, 0x0

    .line 204
    :try_start_1
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 205
    invoke-static {p0, v6}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    .line 206
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v12, v5, [I

    invoke-static {}, Lapp/hisabat/Skin;->HEAD1()I

    move-result v13

    aput v13, v12, v8

    invoke-static {}, Lapp/hisabat/Skin;->HEAD2()I

    move-result v13

    aput v13, v12, v3

    invoke-direct {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v11, 0x8

    new-array v11, v11, [F

    const/4 v12, 0x0

    aput v12, v11, v8

    aput v12, v11, v3

    aput v12, v11, v5

    const/4 v13, 0x3

    aput v12, v11, v13

    const/4 v12, 0x4

    aput v9, v11, v12

    const/4 v12, 0x5

    aput v9, v11, v12

    const/4 v12, 0x6

    aput v9, v11, v12

    const/4 v12, 0x7

    aput v9, v11, v12

    .line 207
    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 208
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 209
    invoke-static {p0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v4}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41b00000    # 22.0f

    invoke-static {p0, v12}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v9, "\u062d\u0633\u0627\u0628\u0627\u062a"

    .line 210
    invoke-static {v1, v9}, Lapp/hisabat/Skin;->find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 211
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    const-string v9, "\u062f\u0641\u062a\u0631 \u062f\u064a\u0648\u0646 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    .line 212
    invoke-static {v1, v9}, Lapp/hisabat/Skin;->find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_1

    const v9, -0x33000001    # -1.3421772E8f

    .line 213
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    const/high16 v1, 0x41800000    # 16.0f

    .line 218
    :try_start_2
    iget-object v9, p0, Lapp/hisabat/MainActivity;->search:Landroid/widget/EditText;

    .line 219
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v10

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v10, v11, v4, v12, p0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41700000    # 15.0f

    .line 220
    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 221
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 222
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 223
    invoke-static {p0, v4}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {p0, v11}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v4}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v11}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v9, v10, v12, v4, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 224
    new-instance v4, Lapp/hisabat/Skin$Mag;

    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v10

    invoke-static {p0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v4, v10, v11}, Lapp/hisabat/Skin$Mag;-><init>(II)V

    .line 225
    invoke-static {p0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v4, v8, v8, v10, v7}, Lapp/hisabat/Skin$Mag;->setBounds(IIII)V

    const/4 v7, 0x0

    .line 226
    invoke-virtual {v9, v4, v7, v7, v7}, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 227
    invoke-static {p0, v4}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setCompoundDrawablePadding(I)V

    .line 228
    invoke-virtual {v9}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 229
    instance-of v7, v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v7, :cond_2

    .line 230
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 231
    invoke-static {p0, v1}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v1}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {p0, v12}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v7, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 232
    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 237
    :catchall_1
    :cond_2
    :try_start_3
    invoke-virtual {v0, v8}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 238
    invoke-virtual {v0, v5}, Landroid/widget/ListView;->setOverScrollMode(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    const v0, 0x1020002

    .line 243
    :try_start_4
    invoke-virtual {p0, v0}, Lapp/hisabat/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "+  \u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f"

    .line 244
    invoke-static {v0, v4}, Lapp/hisabat/Skin;->find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    const v4, -0xeb475a

    const v5, -0xf08992

    .line 246
    invoke-static {v5, v4}, Lapp/hisabat/Skin;->c(II)I

    move-result v4

    const v7, -0xf26b78

    invoke-static {v7, v5}, Lapp/hisabat/Skin;->c(II)I

    move-result v5

    invoke-static {v4, v5, v6, p0}, Lapp/hisabat/Skin;->grad(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 247
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 249
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 250
    invoke-static {p0, v1}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 251
    invoke-static {p0, v6}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 256
    :catchall_3
    :cond_3
    :try_start_5
    invoke-virtual {p0}, Lapp/hisabat/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {}, Lapp/hisabat/Skin;->HEAD1()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 257
    invoke-virtual {p0}, Lapp/hisabat/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-static {}, Lapp/hisabat/Skin;->BG()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    return-void
.end method

.method static c(II)I
    .locals 1

    .line 27
    sget-boolean v0, Lapp/hisabat/Th;->dark:Z

    if-eqz v0, :cond_0

    move p0, p1

    :cond_0
    return p0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 40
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

.method static find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 195
    invoke-static {p0, p1}, Lapp/hisabat/Drawer;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static grad(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 63
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p0, p1}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 64
    invoke-static {p3, p2}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static initial(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 80
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 82
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0

    :cond_1
    :goto_0
    const-string p0, "\u061f"

    return-object p0
.end method

.method static oval(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 56
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 57
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 58
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method public static row(Lapp/hisabat/MainActivity;Lapp/hisabat/Db$Customer;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 88
    :try_start_0
    iget-wide v2, v1, Lapp/hisabat/Db$Customer;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    invoke-static {}, Lapp/hisabat/Skin;->OWED()I

    move-result v2

    goto :goto_0

    :cond_0
    iget-wide v2, v1, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    invoke-static {}, Lapp/hisabat/Skin;->OWE()I

    move-result v2

    goto :goto_0

    :cond_1
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v2

    .line 89
    :goto_0
    sget-boolean v3, Lapp/hisabat/Th;->dark:Z

    if-eqz v3, :cond_2

    const/16 v3, 0x33

    goto :goto_1

    :cond_2
    const/16 v3, 0x1f

    :goto_1
    invoke-static {v2, v3}, Lapp/hisabat/Skin;->tint(II)I

    move-result v3

    .line 90
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x40800000    # 4.0f

    .line 91
    invoke-static {v0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v6, v10, v8, v10, v9}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 92
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    .line 93
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 94
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v9

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v11

    const/high16 v12, 0x41900000    # 18.0f

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v9, v11, v12, v13, v0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    sget-boolean v9, Lapp/hisabat/Th;->dark:Z

    if-eqz v9, :cond_3

    const/4 v9, 0x0

    goto :goto_2

    :cond_3
    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v0, v9}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    :goto_2
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setElevation(F)V

    const/high16 v9, 0x41600000    # 14.0f

    .line 96
    invoke-static {v0, v9}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v12}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v9}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v12}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v11, v14, v9, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    iget-object v9, v1, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-static {v9}, Lapp/hisabat/Skin;->initial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/high16 v11, 0x41980000    # 19.0f

    const/4 v14, 0x1

    invoke-static {v0, v9, v11, v2, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v11, 0x11

    .line 98
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v11, 0x4

    .line 99
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 100
    invoke-static {v3}, Lapp/hisabat/Skin;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 101
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42380000    # 46.0f

    invoke-static {v0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v7}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v15, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 104
    iget-object v9, v1, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v11

    const/high16 v15, 0x41840000    # 16.5f

    invoke-static {v0, v9, v15, v11, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 105
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 106
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 107
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    iget v9, v1, Lapp/hisabat/Db$Customer;->count:I

    if-nez v9, :cond_4

    const-string v9, "\u0628\u062f\u0648\u0646 \u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    goto :goto_3

    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "\u0622\u062e\u0631 \u062d\u0631\u0643\u0629 "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v1, Lapp/hisabat/Db$Customer;->lastTs:J

    invoke-static {v4, v5}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 109
    :goto_3
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v4

    invoke-static {v0, v9, v12, v4, v10}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 110
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 111
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 112
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v5, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40000000    # 2.0f

    .line 113
    invoke-static {v0, v11}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 114
    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 116
    invoke-static {v0, v12}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 117
    invoke-static {v0, v5}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 118
    invoke-virtual {v8, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    .line 121
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 122
    iget-wide v12, v1, Lapp/hisabat/Db$Customer;->balance:J

    invoke-static {v12, v13}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41840000    # 16.5f

    invoke-static {v0, v5, v7, v2, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x6

    .line 123
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 124
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v10, 0x4b000005    # 8388613.0f

    invoke-direct {v7, v9, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    iget-wide v12, v1, Lapp/hisabat/Db$Customer;->balance:J

    const-wide/16 v16, 0x0

    cmp-long v5, v12, v16

    if-lez v5, :cond_5

    const-string v1, "\u0639\u0644\u064a\u0647"

    goto :goto_4

    :cond_5
    iget-wide v12, v1, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v1, v12, v16

    if-gez v1, :cond_6

    const-string v1, "\u0644\u0647"

    goto :goto_4

    :cond_6
    const-string v1, "\u0645\u0633\u0648\u0651\u0649"

    :goto_4
    const/high16 v5, 0x41300000    # 11.0f

    .line 126
    invoke-static {v0, v1, v5, v2, v14}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    .line 127
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 128
    invoke-static {v3, v2, v0}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41100000    # 9.0f

    .line 129
    invoke-static {v0, v2}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v11}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v2}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v11}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v3, v5, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 131
    invoke-static {v0, v3}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 132
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v1, v9}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v6

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 43
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 44
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 45
    invoke-static {p2, p1}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 50
    invoke-static {p0, p2, p4}, Lapp/hisabat/Skin;->rr(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    const/4 p2, 0x1

    .line 51
    invoke-static {p4, p3}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object p0
.end method

.method public static sumCard(Lapp/hisabat/MainActivity;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 8

    :try_start_0
    const-string v0, "\u0644\u0643"

    .line 145
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 146
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 147
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x2affffff

    const v6, 0x3dffffff    # 0.12499999f

    .line 148
    invoke-static {v5, v6, v3, v4, p0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 149
    invoke-static {p0, v3}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {p0, v5}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 150
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 151
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_0

    const v0, -0x2458c

    goto :goto_0

    :cond_0
    const v0, -0x791054

    .line 153
    :goto_0
    invoke-static {v0}, Lapp/hisabat/Skin;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 154
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v0, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 155
    invoke-static {p0, v5}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 156
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, -0x19000001

    const/4 v4, 0x0

    .line 157
    invoke-static {p0, p1, v6, v0, v4}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string p1, "0"

    const/high16 v3, 0x41a00000    # 20.0f

    const/4 v4, -0x1

    .line 159
    invoke-static {p0, p1, v3, v4, v2}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 160
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMaxLines(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    :try_start_1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v3, v5, :cond_1

    const/16 v3, 0x14

    const/4 v5, 0x2

    const/16 v6, 0xb

    invoke-virtual {p1, v6, v3, v2, v5}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 165
    :catchall_0
    :cond_1
    :try_start_2
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 166
    invoke-static {p0, v0}, Lapp/hisabat/Skin;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 167
    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v1

    :catchall_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static tint(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method static tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 69
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 72
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x4

    .line 73
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 p0, 0x5

    .line 74
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextAlignment(I)V

    if-eqz p4, :cond_0

    .line 75
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object v0
.end method
