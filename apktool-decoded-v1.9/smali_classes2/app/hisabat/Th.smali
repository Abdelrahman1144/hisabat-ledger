.class public Lapp/hisabat/Th;
.super Ljava/lang/Object;
.source "Th.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Th$AGfx;,
        Lapp/hisabat/Th$Swiper;
    }
.end annotation


# static fields
.field static final GREEN:I = -0xea7fc3

.field static final INK:I = -0xe0d6cd

.field static final MUTED:I = -0x84786c

.field static final RED:I = -0x3dbef4

.field static final TEAL:I = -0xf08992

.field static final TEAL_DARK:I = -0xf4a2aa

.field public static dark:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .locals 5

    .line 53
    invoke-static {p0}, Lapp/hisabat/Th;->mode(Landroid/content/Context;)I

    move-result v0

    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    if-nez v0, :cond_1

    if-nez v1, :cond_2

    :cond_1
    move v3, v4

    .line 55
    :cond_2
    sput-boolean v3, Lapp/hisabat/Th;->dark:Z

    if-eqz v3, :cond_3

    .line 57
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 58
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0xeee9e4

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, -0xf4b5bb

    .line 60
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 61
    invoke-virtual {p0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static bg(I)I
    .locals 1

    .line 68
    sget-boolean v0, Lapp/hisabat/Th;->dark:Z

    if-nez v0, :cond_0

    return p0

    :cond_0
    sparse-switch p0, :sswitch_data_0

    return p0

    :sswitch_0
    const p0, -0xe1d9d0

    return p0

    :sswitch_1
    const p0, -0xc4dbe8

    return p0

    :sswitch_2
    const p0, -0xd5cbbf

    return p0

    :sswitch_3
    const p0, -0xc8beb3

    return p0

    :sswitch_4
    const p0, -0xe9c7d6

    return p0

    :sswitch_5
    const p0, -0xebbfc4

    return p0

    :sswitch_6
    const p0, -0xe0a3aa

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x481b22 -> :sswitch_6
        -0x2c1016 -> :sswitch_5
        -0x1c0b18 -> :sswitch_4
        -0x1b1815 -> :sswitch_3
        -0x110e0c -> :sswitch_2
        -0x2131d -> :sswitch_1
        -0x1 -> :sswitch_0
    .end sparse-switch
.end method

.method public static chip(Landroid/app/Activity;)Landroid/view/View;
    .locals 6

    const/4 v0, -0x1

    const/4 v1, 0x1

    const-string v2, "\u0627\u0644\u0645\u0638\u0647\u0631"

    const/high16 v3, 0x41500000    # 13.0f

    .line 104
    invoke-static {p0, v2, v3, v0, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 105
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0x26ffffff

    .line 106
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 107
    invoke-static {p0, v2}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 108
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 109
    invoke-static {p0, v1}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 111
    invoke-static {p0, v3}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {p0, v3}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 112
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v1, Lapp/hisabat/Th$1;

    invoke-direct {v1, p0}, Lapp/hisabat/Th$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static chooser(Landroid/app/Activity;)V
    .locals 15

    .line 120
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 121
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "\u0627\u0644\u0645\u0638\u0647\u0631"

    const/high16 v3, 0x41a00000    # 20.0f

    const v4, -0xe0d6cd

    .line 122
    invoke-static {p0, v2, v3, v4, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0641\u0627\u062a\u062d"

    const-string v3, "\u062f\u0627\u0643\u0646"

    const-string v5, "\u062d\u0633\u0628 \u0627\u0644\u0646\u0638\u0627\u0645 (\u062a\u0644\u0642\u0627\u0626\u064a)"

    .line 123
    filled-new-array {v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Landroid/app/Dialog;

    .line 125
    invoke-static {p0}, Lapp/hisabat/Th;->mode(Landroid/content/Context;)I

    move-result v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x3

    if-lt v6, v7, :cond_0

    .line 140
    invoke-static {p0, v0}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p0

    aput-object p0, v1, v5

    .line 141
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    .line 128
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    if-ne v6, v3, :cond_1

    const-string v8, "\u2713  "

    goto :goto_1

    :cond_1
    const-string v8, ""

    :goto_1
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v8, v2, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-ne v6, v3, :cond_2

    const v8, -0xf08992

    goto :goto_2

    :cond_2
    const v8, -0x110e0c

    :goto_2
    if-ne v6, v3, :cond_3

    const/4 v9, -0x1

    goto :goto_3

    :cond_3
    move v9, v4

    .line 129
    :goto_3
    invoke-static {p0, v7, v8, v9}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v7

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v11, 0x0

    if-nez v6, :cond_4

    const/16 v10, 0xe

    goto :goto_4

    :cond_4
    const/16 v10, 0x8

    :goto_4
    move v12, v10

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v10, p0

    .line 130
    invoke-static/range {v8 .. v14}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 131
    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v8, Lapp/hisabat/Th$2;

    invoke-direct {v8, p0, v6, v1}, Lapp/hisabat/Th$2;-><init>(Landroid/app/Activity;I[Landroid/app/Dialog;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0
.end method

.method static copy(Ljava/io/File;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 260
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p0, 0x2000

    :try_start_0
    new-array p0, p0, [B

    .line 263
    :goto_0
    invoke-virtual {v0, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v1, :cond_0

    .line 264
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 263
    :try_start_1
    invoke-virtual {p1, p0, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 264
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    throw p0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 100
    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static dpTheme()I
    .locals 1

    .line 97
    sget-boolean v0, Lapp/hisabat/Th;->dark:Z

    if-eqz v0, :cond_0

    const v0, 0x1030226

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static exportPdf(Landroid/app/Activity;Lapp/hisabat/Db$Customer;Ljava/util/List;)V
    .locals 3

    const/4 v0, 0x1

    .line 235
    :try_start_0
    invoke-static {p0, p1, p2}, Lapp/hisabat/Th;->makePdf(Landroid/content/Context;Lapp/hisabat/Db$Customer;Ljava/util/List;)Ljava/io/File;

    move-result-object p1

    .line 237
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p2, v1, :cond_0

    .line 238
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "_display_name"

    .line 239
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "mime_type"

    const-string v2, "application/pdf"

    .line 240
    invoke-virtual {p2, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "relative_path"

    .line 241
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 243
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 244
    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p2

    .line 245
    invoke-static {p1, p2}, Lapp/hisabat/Th;->copy(Ljava/io/File;Ljava/io/OutputStream;)V

    const-string p1, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 248
    invoke-virtual {p0, p2}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 249
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {p1, p2}, Lapp/hisabat/Th;->copy(Ljava/io/File;Ljava/io/OutputStream;)V

    .line 251
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    .line 253
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0643\u0634\u0641 PDF \u0641\u064a "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const-string p1, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0645\u0644\u0641 PDF"

    .line 255
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method public static makePdf(Landroid/content/Context;Lapp/hisabat/Db$Customer;Ljava/util/List;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 194
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz p2, :cond_1

    .line 195
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 196
    check-cast v0, Lapp/hisabat/Db$Tx;

    .line 197
    new-instance v1, Lapp/hisabat/Stmt$Row;

    invoke-direct {v1}, Lapp/hisabat/Stmt$Row;-><init>()V

    .line 198
    iget-wide v4, v0, Lapp/hisabat/Db$Tx;->ts:J

    iput-wide v4, v1, Lapp/hisabat/Stmt$Row;->ts:J

    iget v2, v0, Lapp/hisabat/Db$Tx;->type:I

    iput v2, v1, Lapp/hisabat/Stmt$Row;->type:I

    iget-wide v4, v0, Lapp/hisabat/Db$Tx;->amount:J

    iput-wide v4, v1, Lapp/hisabat/Stmt$Row;->amt:J

    iget-object v0, v0, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    iput-object v0, v1, Lapp/hisabat/Stmt$Row;->note:Ljava/lang/String;

    .line 199
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 201
    :cond_1
    :goto_1
    new-instance p2, Lapp/hisabat/Th$AGfx;

    invoke-direct {p2}, Lapp/hisabat/Th$AGfx;-><init>()V

    .line 202
    iget-object v1, p1, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    iget-object v2, p1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lapp/hisabat/Stmt;->render(Lapp/hisabat/Gfx;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;J)I

    .line 203
    invoke-virtual {p2}, Lapp/hisabat/Th$AGfx;->finish()V

    .line 204
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "shared"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 206
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const-string v1, ".pdf"

    if-eqz p0, :cond_4

    .line 207
    array-length v2, p0

    const/4 v3, 0x0

    :goto_2
    if-lt v3, v2, :cond_2

    goto :goto_3

    :cond_2
    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 208
    :cond_4
    :goto_3
    invoke-static {p1, v1}, Lapp/hisabat/Nm;->file(Lapp/hisabat/Db$Customer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 213
    :try_start_0
    iget-object p1, p2, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    invoke-virtual {p1, p0}, Landroid/graphics/pdf/PdfDocument;->writeTo(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    iget-object p0, p2, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    invoke-virtual {p0}, Landroid/graphics/pdf/PdfDocument;->close()V

    return-object v4

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    iget-object p0, p2, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    invoke-virtual {p0}, Landroid/graphics/pdf/PdfDocument;->close()V

    throw p1
.end method

.method public static mime(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string v0, "application/json"

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    const-string v0, "application/json"

    return-object v0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".pdf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "application/pdf"

    return-object v0

    :cond_2
    const-string v0, ".xlsx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

    return-object v0

    :cond_3
    const-string v0, "application/json"

    return-object v0
.end method

.method static mode(Landroid/content/Context;)I
    .locals 2

    const-string v0, "hisabat_theme"

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "mode"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 186
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 190
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 187
    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_1

    const/16 v3, 0x7a

    if-le v2, v3, :cond_3

    :cond_1
    const/16 v3, 0x41

    if-lt v2, v3, :cond_2

    const/16 v3, 0x5a

    if-le v2, v3, :cond_3

    :cond_2
    const/16 v3, 0x30

    if-lt v2, v3, :cond_4

    const/16 v3, 0x39

    if-gt v2, v3, :cond_4

    .line 188
    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static sharePdf(Landroid/app/Activity;Lapp/hisabat/Db$Customer;Ljava/util/List;)V
    .locals 6

    const/4 v0, 0x1

    .line 219
    :try_start_0
    invoke-static {p0, p1, p2}, Lapp/hisabat/Th;->makePdf(Landroid/content/Context;Lapp/hisabat/Db$Customer;Ljava/util/List;)Ljava/io/File;

    move-result-object p2

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content://app.hisabat.files/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 221
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "application/pdf"

    .line 222
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    .line 223
    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.SUBJECT"

    .line 224
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0643\u0634\u0641 \u062d\u0633\u0627\u0628 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 225
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 226
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p1, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0643\u0634\u0641 \u0627\u0644\u062d\u0633\u0627\u0628 (PDF)"

    .line 227
    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 PDF"

    .line 229
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method public static swipe(Landroid/app/Activity;Landroid/widget/ListView;)V
    .locals 1

    .line 269
    new-instance v0, Lapp/hisabat/Th$Swiper;

    invoke-direct {v0, p0, p1}, Lapp/hisabat/Th$Swiper;-><init>(Landroid/app/Activity;Landroid/widget/ListView;)V

    .line 270
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 271
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method public static tx(I)I
    .locals 1

    .line 83
    sget-boolean v0, Lapp/hisabat/Th;->dark:Z

    if-nez v0, :cond_0

    return p0

    :cond_0
    const v0, -0xa1152c

    sparse-switch p0, :sswitch_data_0

    return p0

    :sswitch_0
    const p0, -0x46dc4

    return p0

    :sswitch_1
    const p0, -0x655a4f

    return p0

    :sswitch_2
    const p0, -0x191512

    return p0

    :sswitch_3
    const p0, -0xb52180

    return p0

    :sswitch_4
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0xf4a2aa -> :sswitch_4
        -0xf08992 -> :sswitch_4
        -0xea7fc3 -> :sswitch_3
        -0xe0d6cd -> :sswitch_2
        -0x84786c -> :sswitch_1
        -0x3dbef4 -> :sswitch_0
    .end sparse-switch
.end method
