.class public Lapp/hisabat/Mv;
.super Ljava/lang/Object;
.source "Mv.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Mv$Act;,
        Lapp/hisabat/Mv$Cap;,
        Lapp/hisabat/Mv$Dlg;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static all(Landroid/app/Activity;)V
    .locals 4

    .line 39
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v1

    invoke-virtual {v1}, Lapp/hisabat/Db;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT id FROM customers"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 42
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 44
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 46
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0639\u0645\u0644\u0627\u0621 \u0641\u064a \u0647\u0630\u0627 \u0627\u0644\u062d\u0633\u0627\u0628"

    .line 47
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 50
    :cond_0
    invoke-static {p0, v0}, Lapp/hisabat/Mv;->pickTarget(Landroid/app/Activity;Ljava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 42
    :cond_1
    :try_start_3
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 44
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 45
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method static confirm(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lapp/hisabat/Acc$A;",
            "Z)V"
        }
    .end annotation

    .line 100
    invoke-static {p0}, Lapp/hisabat/Acc;->cur(Landroid/content/Context;)Lapp/hisabat/Acc$A;

    move-result-object v0

    iget-object v0, v0, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    const-string v1, " \u0639\u0645\u064a\u0644 \u0648\u0643\u0644 \u0645\u0639\u0627\u0645\u0644\u0627\u062a\u0647\u0645 \u0625\u0644\u0649 \u00ab"

    if-eqz p3, :cond_0

    .line 102
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0646\u0642\u0644 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb \u0648\u062d\u0630\u0641\u0647\u0645 \u0645\u0646 \u00ab"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb\u061f"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 103
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0646\u0633\u062e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb\u061f \u0633\u064a\u0628\u0642\u0648\u0646 \u0641\u064a \u00ab"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz p3, :cond_1

    const-string v1, "\u062a\u0623\u0643\u064a\u062f \u0627\u0644\u0646\u0642\u0644"

    goto :goto_1

    :cond_1
    const-string v1, "\u062a\u0623\u0643\u064a\u062f \u0627\u0644\u0646\u0633\u062e"

    :goto_1
    if-eqz p3, :cond_2

    const-string v2, "\u0646\u0642\u0644"

    goto :goto_2

    :cond_2
    const-string v2, "\u0646\u0633\u062e"

    .line 104
    :goto_2
    new-instance v3, Lapp/hisabat/Mv$6;

    invoke-direct {v3, p0, p1, p2, p3}, Lapp/hisabat/Mv$6;-><init>(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V

    invoke-static {p0, v1, v0, v2, v3}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    return-void
.end method

.method static dlg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Lapp/hisabat/Mv$Dlg;
    .locals 10

    .line 211
    new-instance v0, Lapp/hisabat/Mv$Dlg;

    invoke-direct {v0}, Lapp/hisabat/Mv$Dlg;-><init>()V

    .line 212
    new-instance v1, Lapp/hisabat/Mv$7;

    invoke-direct {v1, v0}, Lapp/hisabat/Mv$7;-><init>(Lapp/hisabat/Mv$Dlg;)V

    invoke-static {p0, v1}, Lapp/hisabat/Gate;->shell(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v1

    .line 213
    iput-object v1, v0, Lapp/hisabat/Mv$Dlg;->root:Landroid/widget/FrameLayout;

    const/high16 v2, 0x59000000

    .line 214
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 215
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 216
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v4, 0x42300000    # 44.0f

    .line 217
    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v2, v4

    const/high16 v4, 0x43d20000    # 420.0f

    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 218
    new-instance v4, Lapp/hisabat/Mv$Cap;

    int-to-float v3, v3

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    invoke-direct {v4, p0, v3}, Lapp/hisabat/Mv$Cap;-><init>(Landroid/content/Context;I)V

    const/4 v3, 0x1

    .line 219
    invoke-virtual {v4, v3}, Lapp/hisabat/Mv$Cap;->setOrientation(I)V

    .line 220
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v5

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v6

    const/high16 v7, 0x41b00000    # 22.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v5, v6, v7, v8, p0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Lapp/hisabat/Mv$Cap;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 221
    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lapp/hisabat/Mv$Cap;->setElevation(F)V

    .line 222
    invoke-virtual {v4, v3}, Lapp/hisabat/Mv$Cap;->setClickable(Z)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 223
    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {p0, v7}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {p0, v9}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v4, v6, v7, v8, v9}, Lapp/hisabat/Mv$Cap;->setPadding(IIII)V

    .line 224
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v6

    invoke-static {p0, p1, v5, v6, v3}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 225
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, v5}, Lapp/hisabat/Mv$Cap;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    const/high16 v5, 0x41500000    # 13.0f

    .line 227
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result v8

    invoke-static {p0, p2, v5, v8, p1}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 228
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40400000    # 3.0f

    .line 229
    invoke-static {p0, v8}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 230
    invoke-virtual {v4, p2, v5}, Lapp/hisabat/Mv$Cap;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 234
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 235
    invoke-static {p0, v5}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 236
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {v5, p1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 238
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    invoke-virtual {v4, v5, v3}, Lapp/hisabat/Mv$Cap;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    iput-object p2, v0, Lapp/hisabat/Mv$Dlg;->body:Landroid/widget/LinearLayout;

    .line 241
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p2, 0x11

    invoke-direct {p1, v2, v7, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    invoke-static {p0, v1}, Lapp/hisabat/Gate;->attach(Landroid/app/Activity;Landroid/view/View;)V

    return-object v0
.end method

.method static exec(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lapp/hisabat/Acc$A;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 115
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v5, "0"

    .line 116
    iget-object v6, v2, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "hisabat.db"

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "hisabat_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v2, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".db"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 117
    :goto_0
    invoke-virtual {v0, v5}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v5, 0x0

    .line 118
    invoke-static {v0, v5}, Landroid/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    :try_start_1
    const-string v0, "CREATE TABLE IF NOT EXISTS customers(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, phone TEXT, created INTEGER)"

    .line 120
    invoke-virtual {v6, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "CREATE TABLE IF NOT EXISTS tx(id INTEGER PRIMARY KEY AUTOINCREMENT, customer_id INTEGER NOT NULL, type INTEGER NOT NULL, amount INTEGER NOT NULL, note TEXT, ts INTEGER NOT NULL)"

    .line 121
    invoke-virtual {v6, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "CREATE INDEX IF NOT EXISTS tx_c ON tx(customer_id)"

    .line 122
    invoke-virtual {v6, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 123
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    invoke-virtual {v0}, Lapp/hisabat/Db;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 124
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 126
    :try_start_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move v8, v4

    :goto_1
    :try_start_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_2

    if-eqz v8, :cond_1

    .line 157
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 159
    :try_start_4
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 161
    :try_start_5
    invoke-virtual {v6, v3}, Landroid/database/sqlite/SQLiteDatabase;->setVersion(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 163
    :catchall_0
    :try_start_6
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move v0, v3

    goto/16 :goto_7

    .line 156
    :cond_1
    :try_start_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v5, "nothing to copy"

    invoke-direct {v0, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    .line 127
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 128
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "SELECT name, phone, created FROM customers WHERE id="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 130
    :try_start_8
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v12
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-nez v12, :cond_3

    .line 153
    :goto_2
    :try_start_9
    invoke-interface {v11}, Landroid/database/Cursor;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_1

    .line 131
    :cond_3
    :try_start_a
    new-instance v12, Landroid/content/ContentValues;

    invoke-direct {v12}, Landroid/content/ContentValues;-><init>()V

    const-string v13, "name"

    .line 132
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-interface {v11, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-nez v13, :cond_4

    const-string v13, "phone"

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const-string v13, "created"

    const/4 v14, 0x2

    .line 134
    invoke-interface {v11, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    goto :goto_3

    :cond_5
    invoke-interface {v11, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    :goto_3
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v12, v13, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v13, "customers"

    .line 135
    invoke-virtual {v6, v13, v5, v12}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v12

    const-wide/16 v15, 0x0

    cmp-long v17, v12, v15

    if-ltz v17, :cond_9

    .line 137
    new-instance v15, Ljava/lang/StringBuilder;

    const-string v14, "SELECT type, amount, note, ts FROM tx WHERE customer_id="

    invoke-direct {v15, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " ORDER BY id"

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 139
    :goto_4
    :try_start_b
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    if-nez v10, :cond_6

    .line 149
    :try_start_c
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 140
    :cond_6
    :try_start_d
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    const-string v14, "customer_id"

    .line 141
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v10, v14, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v14, "type"

    .line 142
    invoke-interface {v9, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v10, v14, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v14, "amount"

    .line 143
    invoke-interface {v9, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v10, v14, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 v14, 0x2

    .line 144
    invoke-interface {v9, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-nez v15, :cond_7

    const-string v15, "note"

    invoke-interface {v9, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v15, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const-string v4, "ts"

    const/4 v15, 0x3

    .line 145
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v10, v4, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v4, "tx"

    .line 146
    invoke-virtual {v6, v4, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v19

    const-wide/16 v17, 0x0

    cmp-long v4, v19, v17

    if-ltz v4, :cond_8

    const/4 v4, 0x0

    goto :goto_4

    :cond_8
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v4, "insert tx failed"

    invoke-direct {v0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :catchall_1
    move-exception v0

    .line 149
    :try_start_e
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 150
    throw v0

    .line 136
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v4, "insert customer failed"

    invoke-direct {v0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :catchall_2
    move-exception v0

    .line 153
    :try_start_f
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 154
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    :catchall_3
    move-exception v0

    goto :goto_5

    :catchall_4
    move-exception v0

    const/4 v8, 0x0

    .line 159
    :goto_5
    :try_start_10
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 160
    throw v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_6

    :catchall_6
    move-exception v0

    const/4 v8, 0x0

    .line 163
    :goto_6
    :try_start_11
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 164
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_7
    const/4 v8, 0x0

    :catchall_8
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_a

    const-string v0, "\u0641\u0634\u0644\u062a \u0627\u0644\u0639\u0645\u0644\u064a\u0629 \u0648\u0644\u0645 \u064a\u062a\u0645 \u0623\u064a \u062a\u063a\u064a\u064a\u0631"

    .line 170
    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_a
    if-eqz p3, :cond_c

    .line 176
    :try_start_12
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    .line 177
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    const/16 v16, 0x0

    :catchall_9
    :goto_8
    :try_start_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_b

    :catchall_a
    move/from16 v4, v16

    goto :goto_9

    :cond_b
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .line 178
    :try_start_14
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lapp/hisabat/Db;->deleteCustomer(J)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    add-int/lit8 v16, v16, 0x1

    goto :goto_8

    :catchall_b
    :cond_c
    const/4 v4, 0x0

    .line 183
    :goto_9
    instance-of v0, v1, Lapp/hisabat/MainActivity;

    if-eqz v0, :cond_d

    .line 184
    :try_start_15
    move-object v0, v1

    check-cast v0, Lapp/hisabat/MainActivity;

    invoke-virtual {v0}, Lapp/hisabat/MainActivity;->reload()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    .line 186
    :catchall_c
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz p3, :cond_e

    const-string v5, "\u062a\u0645 \u0646\u0642\u0644 "

    goto :goto_a

    :cond_e
    const-string v5, "\u062a\u0645 \u0646\u0633\u062e "

    :goto_a
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u0639\u0645\u064a\u0644 \u0625\u0644\u0649 \u00ab"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p3, :cond_f

    if-ge v4, v8, :cond_f

    .line 187
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " (\u0628\u0639\u0636\u0647\u0645 \u0628\u0642\u064a \u0641\u064a \u0627\u0644\u062d\u0633\u0627\u0628 \u0627\u0644\u062d\u0627\u0644\u064a \u0623\u064a\u0636\u0627\u064b)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 188
    :cond_f
    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static pickKind(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lapp/hisabat/Acc$A;",
            ")V"
        }
    .end annotation

    .line 89
    invoke-static {p0}, Lapp/hisabat/Acc;->cur(Landroid/content/Context;)Lapp/hisabat/Acc$A;

    move-result-object v0

    iget-object v0, v0, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u0639\u0645\u064a\u0644 \u0625\u0644\u0649 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\u0646\u0642\u0644 \u0623\u0645 \u0646\u0633\u062e\u061f"

    invoke-static {p0, v3, v1}, Lapp/hisabat/Mv;->dlg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Lapp/hisabat/Mv$Dlg;

    move-result-object v1

    .line 91
    iget-object v3, v1, Lapp/hisabat/Mv$Dlg;->body:Landroid/widget/LinearLayout;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u064a\u064f\u062d\u0630\u0641\u0648\u0646 \u0645\u0646 \u00ab"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lapp/hisabat/Mv$4;

    invoke-direct {v4, v1, p0, p1, p2}, Lapp/hisabat/Mv$4;-><init>(Lapp/hisabat/Mv$Dlg;Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V

    const-string v5, "\u0646\u0642\u0644"

    invoke-static {p0, v5, v2, v4}, Lapp/hisabat/Mv;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    iget-object v2, v1, Lapp/hisabat/Mv$Dlg;->body:Landroid/widget/LinearLayout;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u064a\u0628\u0642\u0648\u0646 \u0641\u064a \u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0623\u064a\u0636\u0627\u064b"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lapp/hisabat/Mv$5;

    invoke-direct {v3, v1, p0, p1, p2}, Lapp/hisabat/Mv$5;-><init>(Lapp/hisabat/Mv$Dlg;Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V

    const-string p1, "\u0646\u0633\u062e"

    invoke-static {p0, p1, v0, v3}, Lapp/hisabat/Mv;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static pickTarget(Landroid/app/Activity;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-static {p0}, Lapp/hisabat/Acc;->curId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 60
    invoke-static {p0}, Lapp/hisabat/Acc;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 61
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    new-instance v0, Lapp/hisabat/Mv$1;

    invoke-direct {v0, p0, p1}, Lapp/hisabat/Mv$1;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    const-string p1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062d\u0633\u0627\u0628 \u0622\u062e\u0631"

    const-string v1, "\u0623\u0646\u0634\u0626 \u062d\u0633\u0627\u0628\u0627\u064b \u062c\u062f\u064a\u062f\u0627\u064b \u0644\u0646\u0642\u0644 \u0623\u0648 \u0646\u0633\u062e \u0627\u0644\u0639\u0645\u0644\u0627\u0621 \u0625\u0644\u064a\u0647\u061f"

    const-string v2, "\u0625\u0646\u0634\u0627\u0621"

    invoke-static {p0, p1, v1, v2, v0}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    return-void

    .line 71
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u0639\u0645\u064a\u0644 \u0645\u062d\u062f\u062f \u2014 \u0627\u062e\u062a\u0631 \u0627\u0644\u062d\u0633\u0627\u0628:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u0646\u0642\u0644 / \u0646\u0633\u062e \u0639\u0645\u0644\u0627\u0621"

    invoke-static {p0, v2, v0}, Lapp/hisabat/Mv;->dlg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Lapp/hisabat/Mv$Dlg;

    move-result-object v3

    .line 72
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 78
    iget-object v0, v3, Lapp/hisabat/Mv$Dlg;->body:Landroid/widget/LinearLayout;

    new-instance v2, Lapp/hisabat/Mv$3;

    invoke-direct {v2, v3, p0, p1}, Lapp/hisabat/Mv$3;-><init>(Lapp/hisabat/Mv$Dlg;Landroid/app/Activity;Ljava/util/List;)V

    const-string p1, "+  \u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    invoke-static {p0, p1, v1, v2}, Lapp/hisabat/Mv;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 72
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/hisabat/Acc$A;

    .line 73
    iget-object v2, v0, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-static {p0, v2}, Lapp/hisabat/Acc;->customers(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 74
    iget-object v5, v3, Lapp/hisabat/Mv$Dlg;->body:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    if-gez v2, :cond_3

    goto :goto_2

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u0639\u0645\u064a\u0644"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    new-instance v2, Lapp/hisabat/Mv$2;

    invoke-direct {v2, v3, p0, p1, v0}, Lapp/hisabat/Mv$2;-><init>(Lapp/hisabat/Mv$Dlg;Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V

    invoke-static {p0, v6, v1, v2}, Lapp/hisabat/Mv;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 60
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/hisabat/Acc$A;

    iget-object v4, v3, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method static row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;
    .locals 7

    .line 247
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 249
    invoke-static {p0, v2}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 250
    invoke-static {}, Lapp/hisabat/Skin;->SURF()I

    move-result v3

    invoke-static {}, Lapp/hisabat/Skin;->LINE()I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v3, v4, v5, v6, p0}, Lapp/hisabat/Skin;->rrs(IIFFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 251
    invoke-static {}, Lapp/hisabat/Skin;->INK()I

    move-result v4

    invoke-static {p0, p1, v3, v4, v1}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_0

    .line 253
    invoke-static {}, Lapp/hisabat/Skin;->MUTED()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {p0, p2, v2, p1, v1}, Lapp/hisabat/Skin;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 254
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 255
    invoke-static {p0, v1}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 256
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    :cond_0
    new-instance p1, Lapp/hisabat/Mv$8;

    invoke-direct {p1, p3}, Lapp/hisabat/Mv$8;-><init>(Lapp/hisabat/Mv$Act;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 260
    invoke-static {p0, p2}, Lapp/hisabat/Gate;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 261
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static start(Lapp/hisabat/MainActivity;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/hisabat/MainActivity;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 30
    :try_start_0
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p0, v0}, Lapp/hisabat/Mv;->pickTarget(Landroid/app/Activity;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
