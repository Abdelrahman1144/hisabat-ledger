.class public Lapp/hisabat/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Ui$DateCb;,
        Lapp/hisabat/Ui$Yes;
    }
.end annotation


# static fields
.field public static final CARD:I = -0x1

.field public static final GREEN:I = -0xea7fc3

.field public static final GREENBG:I = -0x1c0b18

.field public static final INK:I = -0xe0d6cd

.field public static final LINE:I = -0x1b1815

.field static final MONTHS:[Ljava/lang/String;

.field public static final MUTED:I = -0x84786c

.field public static final RED:I = -0x3dbef4

.field public static final REDBG:I = -0x2131d

.field public static final TEAL:I = -0xf08992

.field public static final TEAL_DARK:I = -0xf4a2aa


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 28
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u064a\u0646\u0627\u064a\u0631"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0641\u0628\u0631\u0627\u064a\u0631"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0645\u0627\u0631\u0633"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u0623\u0628\u0631\u064a\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u0645\u0627\u064a\u0648"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u064a\u0648\u0646\u064a\u0648"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u064a\u0648\u0644\u064a\u0648"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0623\u063a\u0633\u0637\u0633"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0633\u0628\u062a\u0645\u0628\u0631"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0623\u0643\u062a\u0648\u0628\u0631"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "\u0646\u0648\u0641\u0645\u0628\u0631"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "\u062f\u064a\u0633\u0645\u0628\u0631"

    aput-object v2, v0, v1

    sput-object v0, Lapp/hisabat/Ui;->MONTHS:[Ljava/lang/String;

    .line 33
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    invoke-static {p0}, Lapp/hisabat/Th;->bg(I)I

    move-result p0

    .line 50
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 51
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 52
    invoke-static {p2, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 53
    return-object v0
.end method

.method public static button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;
    .locals 3

    invoke-static {p3}, Lapp/hisabat/Th;->tx(I)I

    move-result p3

    .line 80
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 82
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 83
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 84
    const/4 p3, 0x0

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 85
    invoke-virtual {v0}, Landroid/widget/Button;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 86
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p2, v1, p0}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 88
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setMinHeight(I)V

    .line 89
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 90
    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, p3, p1, p0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 91
    return-object v0
.end method

.method public static confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V
    .locals 13

    .line 173
    move-object v7, p0

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 174
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 175
    const/high16 v1, 0x41980000    # 19.0f

    const v2, -0xe0d6cd

    move-object v3, p1

    invoke-static {p0, p1, v1, v2, v0}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    const/high16 v0, 0x41700000    # 15.0f

    const v1, -0x84786c

    const/4 v3, 0x0

    move-object v4, p2

    invoke-static {p0, p2, v0, v1, v3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 177
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 178
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 180
    const v0, -0x3dbef4

    const/4 v1, -0x1

    move-object/from16 v4, p3

    invoke-static {p0, v4, v0, v1}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v10

    .line 181
    const-string v0, "\u0625\u0644\u063a\u0627\u0621"

    const v1, -0x110e0c

    invoke-static {p0, v0, v1, v2}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v11

    .line 182
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v0, 0x0

    const/16 v3, 0xa

    const/4 v4, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-virtual {v11}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 185
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    invoke-static {p0, v8}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    .line 187
    new-instance v1, Lapp/hisabat/Ui$1;

    move-object/from16 v2, p4

    invoke-direct {v1, v0, v2}, Lapp/hisabat/Ui$1;-><init>(Landroid/app/Dialog;Lapp/hisabat/Ui$Yes;)V

    invoke-virtual {v10, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    new-instance v1, Lapp/hisabat/Ui$2;

    invoke-direct {v1, v0}, Lapp/hisabat/Ui$2;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v11, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 200
    return-void
.end method

.method public static date(J)Ljava/lang/String;
    .locals 3

    .line 120
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 121
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 122
    new-instance p0, Ljava/lang/StringBuilder;

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lapp/hisabat/Ui;->MONTHS:[Ljava/lang/String;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dateTime(J)Ljava/lang/String;
    .locals 4

    .line 126
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 127
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, " \u0633\u0627\u0639\u0629 "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    const-string v0, "%02d:%02d"

    invoke-static {p1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;
    .locals 7

    .line 156
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 157
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 158
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    const/4 v1, -0x1

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v1, v3, p0}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 162
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    invoke-static {v2}, Lapp/hisabat/Ui;->rtl(Landroid/view/View;)V

    .line 164
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 165
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 166
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 167
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr p0, v1

    float-to-int p0, p0

    invoke-virtual {p1, p0, v4}, Landroid/view/Window;->setLayout(II)V

    .line 168
    const/16 p0, 0x14

    invoke-virtual {p1, p0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 169
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 46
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

.method public static input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 95
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 98
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 99
    const p1, -0xe0d6cd

    invoke-static {p1}, Lapp/hisabat/Th;->tx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 100
    const p1, -0x84786c

    invoke-static {p1}, Lapp/hisabat/Th;->tx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 101
    const/4 p1, 0x4

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 102
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextAlignment(I)V

    .line 103
    const p1, 0x20001

    if-eq p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 104
    const p1, -0x110e0c

    const p2, -0x1b1815

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, p2, v1, p0}, Lapp/hisabat/Ui;->stroke(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, v2, p1, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 106
    return-object v0
.end method

.method public static lambda$confirm$0(Landroid/app/Dialog;Lapp/hisabat/Ui$Yes;Landroid/view/View;)V
    .locals 0

    .line 204
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 205
    invoke-interface {p1}, Lapp/hisabat/Ui$Yes;->run()V

    .line 206
    return-void
.end method

.method public static lambda$pickDate$2(JLapp/hisabat/Ui$DateCb;Landroid/widget/DatePicker;III)V
    .locals 0

    .line 221
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    .line 222
    invoke-virtual {p3, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 223
    invoke-virtual {p3, p4, p5, p6}, Ljava/util/Calendar;->set(III)V

    .line 224
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    invoke-interface {p2, p0, p1}, Lapp/hisabat/Ui$DateCb;->got(J)V

    .line 225
    return-void
.end method

.method public static lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 110
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 111
    int-to-float p0, p3

    invoke-static {p2, p0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p1, p4

    invoke-static {p2, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p3, p5

    invoke-static {p2, p3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    int-to-float p4, p6

    invoke-static {p2, p4}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p0, p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 112
    return-object v0
.end method

.method public static money(J)Ljava/lang/String;
    .locals 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/text/DecimalFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v2

    const-string v3, "#,##0.##"

    invoke-direct {v1, v3, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    long-to-double p0, p0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr p0, v2

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, " \u062c.\u0645"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseAmount(Ljava/lang/String;)J
    .locals 7

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_1

    .line 145
    const-wide/16 v1, -0x1

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 146
    const-wide/16 v5, 0x0

    cmpl-double p0, v3, v5

    if-lez p0, :cond_0

    const-wide v5, 0x42374876e8000000L    # 1.0E11

    cmpg-double p0, v3, v5

    if-gtz p0, :cond_0

    .line 147
    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 149
    :cond_0
    return-wide v1

    .line 150
    :catch_0
    move-exception p0

    .line 151
    return-wide v1

    .line 133
    :cond_1
    aget-char v3, p0, v2

    .line 134
    const/16 v4, 0x660

    if-lt v3, v4, :cond_2

    const/16 v5, 0x669

    if-gt v3, v5, :cond_2

    .line 135
    add-int/lit8 v3, v3, 0x30

    sub-int/2addr v3, v4

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 136
    goto :goto_2

    :cond_2
    const/16 v4, 0x6f0

    if-lt v3, v4, :cond_3

    const/16 v5, 0x6f9

    if-gt v3, v5, :cond_3

    .line 137
    add-int/lit8 v3, v3, 0x30

    sub-int/2addr v3, v4

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 138
    goto :goto_2

    :cond_3
    const/16 v4, 0x66b

    const/16 v5, 0x2e

    if-eq v3, v4, :cond_6

    const/16 v4, 0x2c

    if-eq v3, v4, :cond_6

    const/16 v4, 0x60c

    if-ne v3, v4, :cond_4

    goto :goto_1

    .line 140
    :cond_4
    if-eq v3, v5, :cond_5

    const/16 v4, 0x30

    if-lt v3, v4, :cond_7

    const/16 v4, 0x39

    if-gt v3, v4, :cond_7

    .line 141
    :cond_5
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 139
    :cond_6
    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 140
    :cond_7
    nop

    .line 133
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static pickDate(Landroid/app/Activity;JLapp/hisabat/Ui$DateCb;)V
    .locals 10

    .line 209
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 210
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 211
    new-instance v7, Landroid/app/DatePickerDialog;

    new-instance v3, Lapp/hisabat/Ui$3;

    invoke-direct {v3, p1, p2, p3}, Lapp/hisabat/Ui$3;-><init>(JLapp/hisabat/Ui$DateCb;)V

    .line 216
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 211
    move-object v2, v7

    move v9, v6

    move v8, v5

    move v6, v4

    move-object v5, v3

    invoke-static {}, Lapp/hisabat/Th;->dpTheme()I

    move-result v4

    move-object v3, p0

    move v7, v8

    move v8, v9

    invoke-direct/range {v2 .. v8}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;ILandroid/app/DatePickerDialog$OnDateSetListener;III)V

    .line 216
    invoke-virtual {v2}, Landroid/app/DatePickerDialog;->show()V

    .line 217
    return-void
.end method

.method public static rtl(Landroid/view/View;)V
    .locals 1

    .line 63
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutDirection(I)V

    .line 64
    return-void
.end method

.method public static stroke(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    invoke-static {p1}, Lapp/hisabat/Th;->bg(I)I

    move-result p1

    .line 57
    invoke-static {p0, p2, p3}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    .line 58
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 59
    return-object p0
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    invoke-static {p3}, Lapp/hisabat/Th;->tx(I)I

    move-result p3

    .line 67
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    const/4 p0, 0x4

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 72
    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 73
    if-eqz p4, :cond_0

    .line 74
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 76
    :cond_0
    return-object v0
.end method
