.class public Lapp/hisabat/Xl;
.super Ljava/lang/Object;
.source "Xl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Xl$Sh;
    }
.end annotation


# static fields
.field static final MIME:Ljava/lang/String; = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

.field static final MONTHS:[Ljava/lang/String;

.field static final S_BALC:I = 0xa

.field static final S_BALD:I = 0xb

.field static final S_CRE:I = 0x9

.field static final S_CTR:I = 0x6

.field static final S_DASH:I = 0xc

.field static final S_DEB:I = 0x8

.field static final S_GRAY:I = 0x2

.field static final S_HEAD:I = 0x5

.field static final S_LABEL:I = 0x3

.field static final S_NAME:I = 0x12

.field static final S_NOTE:I = 0x7

.field static final S_TBALC:I = 0x10

.field static final S_TBALD:I = 0x11

.field static final S_TCRE:I = 0xf

.field static final S_TDEB:I = 0xe

.field static final S_TITLE:I = 0x1

.field static final S_TLAB:I = 0xd

.field static final S_VAL:I = 0x4

.field static final T_STMT:Ljava/lang/String; = "\u0643\u0634\u0641 \u062d\u0633\u0627\u0628 \u0627\u0644\u0639\u0645\u064a\u0644"


# direct methods
.method static constructor <clinit>()V
    .locals 3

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

    .line 29
    sput-object v0, Lapp/hisabat/Xl;->MONTHS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Ljava/io/File;Ljava/util/List;Ljava/util/List;J)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Customer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Tx;",
            ">;>;J)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-wide/from16 v1, p3

    const-string v3, "<sheet name=\""

    .line 86
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 87
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    const-string v6, "\u0645\u0644\u062e\u0635"

    .line 89
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 90
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    if-nez v8, :cond_4

    .line 104
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    const/4 v7, 0x1

    add-int/2addr v5, v7

    .line 105
    new-instance v8, Ljava/util/zip/ZipOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    move-object/from16 v11, p0

    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 107
    :try_start_0
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\"><Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/><Default Extension=\"xml\" ContentType=\"application/xml\"/><Override PartName=\"/xl/workbook.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml\"/><Override PartName=\"/xl/styles.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml\"/>"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v11, v7

    :goto_1
    if-le v11, v5, :cond_3

    const-string v11, "</Types>"

    .line 110
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "[Content_Types].xml"

    .line 111
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v11, v10}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "_rels/.rels"

    const-string v11, "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\"><Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument\" Target=\"xl/workbook.xml\"/></Relationships>"

    .line 112
    invoke-static {v8, v10, v11}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><workbook xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\" xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\"><bookViews><workbookView activeTab=\"0\"/></bookViews><sheets>"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v6}, Lapp/hisabat/Xl;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "\" sheetId=\"1\" r:id=\"rId1\"/>"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v9

    .line 115
    :goto_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v11

    if-lt v6, v11, :cond_2

    const-string v3, "</sheets></workbook>"

    .line 117
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "xl/workbook.xml"

    .line 118
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v3, v4}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, v7

    :goto_3
    const-string v6, "<Relationship Id=\"rId"

    if-le v4, v5, :cond_1

    .line 122
    :try_start_1
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/2addr v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles\" Target=\"styles.xml\"/></Relationships>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "xl/_rels/workbook.xml.rels"

    .line 123
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v4, v3}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "xl/styles.xml"

    .line 124
    invoke-static {}, Lapp/hisabat/Xl;->styles()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v3, v4}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "xl/worksheets/sheet1.xml"

    .line 125
    invoke-static {v0, v1, v2}, Lapp/hisabat/Xl;->summary(Ljava/util/List;J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v3, v4}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lt v9, v3, :cond_0

    .line 129
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V

    return-void

    .line 127
    :cond_0
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "xl/worksheets/sheet"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, v9, 0x2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/hisabat/Db$Customer;

    move-object/from16 v12, p2

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v4, v5, v1, v2}, Lapp/hisabat/Xl;->sheet(Lapp/hisabat/Db$Customer;Ljava/util/List;J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v3, v4}, Lapp/hisabat/Xl;->put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_1
    move-object/from16 v12, p2

    .line 121
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, "\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet\" Target=\"worksheets/sheet"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, ".xml\"/>"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    :cond_2
    move-object/from16 v12, p2

    .line 116
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Lapp/hisabat/Xl;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "\" sheetId=\""

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    add-int/lit8 v13, v6, 0x2

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "\" r:id=\"rId"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "\"/>"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    :cond_3
    move-object/from16 v12, p2

    const-string v13, "<Override PartName=\"/xl/worksheets/sheet"

    .line 109
    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml\"/>"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    .line 129
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 130
    throw v0

    :cond_4
    move-object/from16 v11, p0

    move-object/from16 v12, p2

    .line 90
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/hisabat/Db$Customer;

    .line 91
    iget-object v10, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    const/16 v13, 0x64

    invoke-static {v10, v13}, Lapp/hisabat/Nm;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    const-string v13, "[\\[\\]:*?/\\\\]"

    const-string v14, " "

    invoke-virtual {v10, v13, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 92
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x1f

    if-le v13, v14, :cond_5

    invoke-virtual {v10, v9, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 93
    :cond_5
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v13, "\u0639\u0645\u064a\u0644 "

    invoke-direct {v10, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v14, v8, Lapp/hisabat/Db$Customer;->id:J

    invoke-virtual {v10, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :cond_6
    const/4 v8, 0x2

    move-object v14, v10

    .line 96
    :goto_5
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v5, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_7

    .line 101
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 102
    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 97
    :cond_7
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, " ("

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ")"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 98
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v16

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v17

    add-int v13, v16, v17

    const/16 v9, 0x1f

    if-le v13, v9, :cond_8

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v13

    rsub-int/lit8 v13, v13, 0x1f

    const/4 v9, 0x0

    invoke-virtual {v10, v9, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    move-object v13, v10

    :goto_6
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v8, v8, 0x1

    goto :goto_5
.end method

.method public static chip(Landroid/app/Activity;)Landroid/view/View;
    .locals 6

    const/4 v0, -0x1

    const/4 v1, 0x1

    const-string v2, "Excel"

    const/high16 v3, 0x41500000    # 13.0f

    .line 33
    invoke-static {p0, v2, v3, v0, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 34
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0x26ffffff

    .line 35
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 36
    invoke-static {p0, v2}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 37
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 38
    invoke-static {p0, v1}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 39
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 40
    invoke-static {p0, v3}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {p0, v3}, Lapp/hisabat/Xl;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 41
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    new-instance v1, Lapp/hisabat/Xl$1;

    invoke-direct {v1, p0}, Lapp/hisabat/Xl$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static varargs cols([D)Ljava/lang/String;
    .locals 6

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<cols>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 238
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    const-string p0, "</cols>"

    .line 240
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v2, "<col min=\""

    .line 239
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\" max=\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\" width=\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v4, p0, v1

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" customWidth=\"1\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v3

    goto :goto_0
.end method

.method static d2(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static date(J)Ljava/lang/String;
    .locals 3

    .line 324
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 325
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 326
    new-instance p0, Ljava/lang/StringBuilder;

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-static {v1}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 49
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

.method static esc(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 344
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 353
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 345
    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x26

    if-ne v2, v3, :cond_1

    const-string v2, "&amp;"

    .line 346
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/16 v3, 0x3c

    if-ne v2, v3, :cond_2

    const-string v2, "&lt;"

    .line 347
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v3, 0x3e

    if-ne v2, v3, :cond_3

    const-string v2, "&gt;"

    .line 348
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const/16 v3, 0x22

    if-ne v2, v3, :cond_4

    const-string v2, "&quot;"

    .line 349
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    const/16 v3, 0x20

    if-ge v2, v3, :cond_5

    const/16 v4, 0xa

    if-eq v2, v4, :cond_5

    const/16 v4, 0x9

    if-eq v2, v4, :cond_5

    .line 350
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 351
    :cond_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static font(IZLjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<font>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "<b/>"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "<sz val=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\"/><color rgb=\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\"/><name val=\"Arial\"/><family val=\"2\"/></font>"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static info(Lapp/hisabat/Xl$Sh;ILjava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p0, p1, v0}, Lapp/hisabat/Xl$Sh;->row(II)V

    .line 284
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "A"

    const/4 v0, 0x3

    invoke-virtual {p0, p2, p1, v0}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    const-string p1, "B"

    invoke-virtual {p0, p1, v0}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {p0, p2, p1}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "C"

    .line 285
    invoke-virtual {p0, p1, p3, p4}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    const-string p2, "D"

    invoke-virtual {p0, p2, p4}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {p0, p1, p2}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static infoNum(Lapp/hisabat/Xl$Sh;ILjava/lang/String;DI)V
    .locals 1

    const/4 v0, 0x0

    .line 289
    invoke-virtual {p0, p1, v0}, Lapp/hisabat/Xl$Sh;->row(II)V

    .line 290
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "A"

    const/4 v0, 0x3

    invoke-virtual {p0, p2, p1, v0}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    const-string p1, "B"

    invoke-virtual {p0, p1, v0}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {p0, p2, p1}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "C"

    .line 291
    invoke-virtual {p0, p1, p3, p4, p5}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    return-void
.end method

.method static longDate(J)Ljava/lang/String;
    .locals 3

    .line 330
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 331
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 332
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

    sget-object v1, Lapp/hisabat/Xl;->MONTHS:[Ljava/lang/String;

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

    const-string p1, "  "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xc

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static make(Landroid/content/Context;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    const-string v1, ""

    .line 71
    invoke-virtual {v0, v1}, Lapp/hisabat/Db;->customers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 72
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 74
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "shared"

    invoke-direct {v0, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 76
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const-string v3, ".xlsx"

    if-eqz p0, :cond_2

    .line 77
    array-length v4, p0

    const/4 v5, 0x0

    :goto_1
    if-lt v5, v4, :cond_0

    goto :goto_2

    :cond_0
    aget-object v6, p0, v5

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 78
    :cond_2
    :goto_2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    .line 79
    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "-"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/2addr v7, v5

    invoke-static {v7}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x5

    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Lapp/hisabat/Xl;->d2(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 80
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u062d\u0633\u0627\u0628\u0627\u062a \u0627\u0644\u0639\u0645\u0644\u0627\u0621 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v4, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v4, v1, v2, v5, v6}, Lapp/hisabat/Xl;->build(Ljava/io/File;Ljava/util/List;Ljava/util/List;J)V

    return-object v4

    .line 73
    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/hisabat/Db$Customer;

    iget-wide v4, v4, Lapp/hisabat/Db$Customer;->id:J

    invoke-virtual {v0, v4, v5}, Lapp/hisabat/Db;->txs(J)Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method static num(D)Ljava/lang/String;
    .locals 3

    .line 338
    new-instance v0, Ljava/text/DecimalFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v1

    const-string v2, "0.##"

    invoke-direct {v0, v2, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 339
    invoke-virtual {v0, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static put(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 357
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    const-string p1, "UTF-8"

    .line 358
    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 359
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method public static share(Landroid/app/Activity;)V
    .locals 6

    const/4 v0, 0x1

    .line 54
    :try_start_0
    invoke-static {p0}, Lapp/hisabat/Xl;->make(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "content://app.hisabat.files/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 56
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

    .line 57
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "android.intent.extra.STREAM"

    .line 58
    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v4, "android.intent.extra.SUBJECT"

    const-string v5, "\u062d\u0633\u0627\u0628\u0627\u062a \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    .line 59
    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 61
    invoke-virtual {v3, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "\u062a\u0635\u062f\u064a\u0631 \u0625\u0643\u0633\u0644 (Excel)"

    .line 62
    invoke-static {v3, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 Excel"

    .line 64
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method static sheet(Lapp/hisabat/Db$Customer;Ljava/util/List;J)Ljava/lang/String;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/hisabat/Db$Customer;",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Tx;",
            ">;J)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 244
    new-instance v6, Lapp/hisabat/Xl$Sh;

    invoke-direct {v6}, Lapp/hisabat/Xl$Sh;-><init>()V

    const/16 v1, 0x22

    const/4 v7, 0x1

    .line 245
    invoke-virtual {v6, v7, v1}, Lapp/hisabat/Xl$Sh;->row(II)V

    const-string v1, "\u0643\u0634\u0641 \u062d\u0633\u0627\u0628 \u0627\u0644\u0639\u0645\u064a\u0644"

    const-string v8, "A"

    invoke-virtual {v6, v8, v1, v7}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v9, 0x5

    new-array v1, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "B"

    aput-object v11, v1, v10

    const-string v12, "C"

    aput-object v12, v1, v7

    const/4 v13, 0x2

    const-string v14, "D"

    aput-object v14, v1, v13

    const/4 v15, 0x3

    const-string v5, "E"

    aput-object v5, v1, v15

    const/4 v3, 0x4

    const-string v4, "F"

    aput-object v4, v1, v3

    move v2, v10

    :goto_0
    if-lt v2, v9, :cond_f

    invoke-virtual {v6, v8, v4}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    invoke-virtual {v6, v13, v10}, Lapp/hisabat/Xl$Sh;->row(II)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u062a\u0642\u0631\u064a\u0631 \u0641\u064a: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p2 .. p3}, Lapp/hisabat/Xl;->longDate(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v8, v1, v13}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    new-array v1, v9, [Ljava/lang/String;

    aput-object v11, v1, v10

    aput-object v12, v1, v7

    aput-object v14, v1, v13

    aput-object v5, v1, v15

    aput-object v4, v1, v3

    move v2, v10

    :goto_1
    if-lt v2, v9, :cond_e

    invoke-virtual {v6, v8, v4}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const-wide/16 v17, 0x0

    move-object/from16 v20, v14

    move-wide/from16 v1, v17

    move-wide v13, v1

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-nez v21, :cond_c

    move-object/from16 v22, v8

    sub-long v7, v1, v13

    .line 250
    iget-object v15, v0, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    const-string v24, ""

    if-nez v15, :cond_0

    move-object/from16 v15, v24

    goto :goto_3

    :cond_0
    iget-object v15, v0, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    :goto_3
    const/16 v10, 0x12

    const-string v9, "\u0627\u0644\u0639\u0645\u064a\u0644"

    invoke-static {v6, v3, v9, v15, v10}, Lapp/hisabat/Xl;->info(Lapp/hisabat/Xl$Sh;ILjava/lang/String;Ljava/lang/String;I)V

    .line 251
    iget-object v9, v0, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    if-nez v9, :cond_1

    move-object/from16 v0, v24

    goto :goto_4

    :cond_1
    iget-object v0, v0, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    :goto_4
    const-string v9, "\u0631\u0642\u0645 \u0627\u0644\u0647\u0627\u062a\u0641"

    const/4 v10, 0x5

    invoke-static {v6, v10, v9, v0, v3}, Lapp/hisabat/Xl;->info(Lapp/hisabat/Xl$Sh;ILjava/lang/String;Ljava/lang/String;I)V

    .line 252
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x6

    const-string v10, "\u0639\u062f\u062f \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    invoke-static {v6, v9, v10, v0, v3}, Lapp/hisabat/Xl;->info(Lapp/hisabat/Xl$Sh;ILjava/lang/String;Ljava/lang/String;I)V

    const/4 v10, 0x7

    const-string v15, "\u0625\u062c\u0645\u0627\u0644\u064a \u0639\u0644\u064a\u0647"

    long-to-double v13, v13

    const-wide/high16 v27, 0x4059000000000000L    # 100.0

    div-double v13, v13, v27

    const/16 v16, 0x8

    move-object v0, v6

    move-wide/from16 v29, v1

    move v1, v10

    move-object v2, v15

    move v10, v3

    move-object v15, v4

    move-wide v3, v13

    move-object/from16 v31, v5

    move/from16 v5, v16

    .line 253
    invoke-static/range {v0 .. v5}, Lapp/hisabat/Xl;->infoNum(Lapp/hisabat/Xl$Sh;ILjava/lang/String;DI)V

    const/16 v1, 0x8

    const-string v2, "\u0625\u062c\u0645\u0627\u0644\u064a \u0644\u0647"

    move-wide/from16 v3, v29

    long-to-double v3, v3

    div-double v3, v3, v27

    const/16 v5, 0x9

    move-wide/from16 p2, v3

    .line 254
    invoke-static/range {v0 .. v5}, Lapp/hisabat/Xl;->infoNum(Lapp/hisabat/Xl$Sh;ILjava/lang/String;DI)V

    const/16 v1, 0x9

    const-string v2, "\u0627\u0644\u0631\u0635\u064a\u062f"

    long-to-double v3, v7

    div-double v3, v3, v27

    cmp-long v7, v7, v17

    const/16 v5, 0xb

    if-gez v7, :cond_2

    move/from16 v16, v5

    goto :goto_5

    :cond_2
    const/16 v16, 0xa

    :goto_5
    move-object v0, v6

    move-wide/from16 v29, v3

    move v8, v5

    move/from16 v5, v16

    .line 255
    invoke-static/range {v0 .. v5}, Lapp/hisabat/Xl;->infoNum(Lapp/hisabat/Xl$Sh;ILjava/lang/String;DI)V

    const/16 v1, 0x18

    .line 257
    invoke-virtual {v6, v8, v1}, Lapp/hisabat/Xl$Sh;->row(II)V

    new-array v2, v9, [Ljava/lang/String;

    const-string v0, "#"

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e"

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const-string v0, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0629"

    const/4 v4, 0x2

    aput-object v0, v2, v4

    const-string v0, "\u0639\u0644\u064a\u0647"

    const/4 v5, 0x3

    aput-object v0, v2, v5

    const-string v0, "\u0644\u0647"

    aput-object v0, v2, v10

    const-string v0, "\u0627\u0644\u0631\u0635\u064a\u062f"

    const/16 v16, 0x5

    aput-object v0, v2, v16

    new-array v0, v9, [Ljava/lang/String;

    const/16 v23, 0x0

    aput-object v22, v0, v23

    aput-object v11, v0, v3

    aput-object v12, v0, v4

    aput-object v20, v0, v5

    move-object/from16 v4, v31

    aput-object v4, v0, v10

    aput-object v15, v0, v16

    move/from16 v5, v23

    :goto_6
    if-lt v5, v9, :cond_b

    .line 263
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move v5, v8

    move-wide/from16 v25, v17

    move/from16 v0, v23

    :goto_7
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    add-int/2addr v5, v3

    .line 276
    invoke-virtual {v6, v5, v1}, Lapp/hisabat/Xl$Sh;->row(II)V

    const-string v0, "\u0627\u0644\u0625\u062c\u0645\u0627\u0644\u064a"

    const/16 v1, 0xd

    move-object/from16 v3, v22

    .line 277
    invoke-virtual {v6, v3, v0, v1}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v6, v11, v1}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {v6, v12, v1}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {v6, v3, v12}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xe

    move-object/from16 v2, v20

    .line 278
    invoke-virtual {v6, v2, v13, v14, v0}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    const/16 v0, 0xf

    move-wide/from16 v1, p2

    invoke-virtual {v6, v4, v1, v2, v0}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    if-gez v7, :cond_3

    const/16 v0, 0x11

    goto :goto_8

    :cond_3
    const/16 v0, 0x10

    :goto_8
    move-wide/from16 v1, v29

    invoke-virtual {v6, v15, v1, v2, v0}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    new-array v0, v9, [D

    .line 279
    fill-array-data v0, :array_0

    invoke-static {v0}, Lapp/hisabat/Xl;->cols([D)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v6, v5, v15, v0, v1}, Lapp/hisabat/Xl$Sh;->xml(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    move v1, v3

    move-object/from16 v2, v20

    move-object/from16 v3, v22

    move-wide/from16 v32, v29

    move-wide/from16 v29, p2

    .line 263
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v8, v19

    check-cast v8, Lapp/hisabat/Db$Tx;

    add-int/2addr v0, v1

    add-int/lit8 v5, v5, 0x1

    .line 265
    iget v9, v8, Lapp/hisabat/Db$Tx;->type:I

    move-object/from16 v22, v11

    iget-wide v10, v8, Lapp/hisabat/Db$Tx;->amount:J

    if-ne v9, v1, :cond_5

    goto :goto_9

    :cond_5
    neg-long v10, v10

    :goto_9
    add-long v10, v25, v10

    .line 266
    iget-object v1, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    if-nez v1, :cond_6

    const/4 v1, 0x1

    goto :goto_a

    :cond_6
    iget-object v1, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x29

    div-int/lit8 v1, v1, 0x2a

    :goto_a
    const/4 v9, 0x1

    if-le v1, v9, :cond_7

    mul-int/lit8 v1, v1, 0x10

    const/4 v9, 0x4

    add-int/2addr v1, v9

    goto :goto_b

    :cond_7
    const/4 v9, 0x4

    move/from16 v1, v23

    .line 267
    :goto_b
    invoke-virtual {v6, v5, v1}, Lapp/hisabat/Xl$Sh;->row(II)V

    move-wide/from16 p0, v10

    int-to-double v9, v0

    const/4 v1, 0x6

    .line 268
    invoke-virtual {v6, v3, v9, v10, v1}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    .line 269
    iget-wide v9, v8, Lapp/hisabat/Db$Tx;->ts:J

    invoke-static {v9, v10}, Lapp/hisabat/Xl;->date(J)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v10, v22

    invoke-virtual {v6, v10, v9, v1}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    .line 270
    iget-object v9, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    if-nez v9, :cond_8

    move-object/from16 v9, v24

    goto :goto_c

    :cond_8
    iget-object v9, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    :goto_c
    const/4 v1, 0x7

    invoke-virtual {v6, v12, v9, v1}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    .line 271
    iget v1, v8, Lapp/hisabat/Db$Tx;->type:I

    const-string v9, "-"

    const/4 v11, 0x1

    if-ne v1, v11, :cond_9

    const/16 v1, 0xc

    invoke-virtual {v6, v2, v9, v1}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    iget-wide v8, v8, Lapp/hisabat/Db$Tx;->amount:J

    long-to-double v8, v8

    div-double v8, v8, v27

    const/16 v1, 0x9

    invoke-virtual {v6, v4, v8, v9, v1}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    move v11, v0

    goto :goto_d

    :cond_9
    move v11, v0

    .line 272
    iget-wide v0, v8, Lapp/hisabat/Db$Tx;->amount:J

    long-to-double v0, v0

    div-double v0, v0, v27

    const/16 v8, 0x8

    invoke-virtual {v6, v2, v0, v1, v8}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    const/16 v0, 0xc

    invoke-virtual {v6, v4, v9, v0}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    :goto_d
    move-wide/from16 v0, p0

    long-to-double v8, v0

    div-double v8, v8, v27

    cmp-long v19, v0, v17

    move-wide/from16 p0, v0

    if-gez v19, :cond_a

    const/16 v0, 0xb

    goto :goto_e

    :cond_a
    const/16 v0, 0xa

    .line 273
    :goto_e
    invoke-virtual {v6, v15, v8, v9, v0}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    move-wide/from16 v25, p0

    move-object/from16 v20, v2

    move-object/from16 v22, v3

    move v0, v11

    move-wide/from16 p2, v29

    move-wide/from16 v29, v32

    const/16 v1, 0x18

    const/4 v3, 0x1

    const/16 v8, 0xb

    const/4 v9, 0x6

    move-object v11, v10

    const/4 v10, 0x4

    goto/16 :goto_7

    :cond_b
    move-object v10, v11

    move-object/from16 v8, v20

    move-object/from16 v3, v22

    move-wide/from16 v32, v29

    move-wide/from16 v29, p2

    .line 260
    aget-object v1, v0, v5

    aget-object v9, v2, v5

    const/4 v11, 0x5

    invoke-virtual {v6, v1, v9, v11}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    add-int/lit8 v5, v5, 0x1

    move-object v11, v10

    move-wide/from16 v29, v32

    const/16 v1, 0x18

    const/4 v3, 0x1

    const/16 v8, 0xb

    const/4 v9, 0x6

    const/4 v10, 0x4

    goto/16 :goto_6

    :cond_c
    move-object/from16 v31, v5

    move/from16 v23, v10

    move-object v10, v11

    move v5, v15

    move-object v15, v4

    move v11, v9

    move-wide v3, v1

    move-object v9, v8

    move-object/from16 v8, v20

    .line 248
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/hisabat/Db$Tx;

    iget v2, v1, Lapp/hisabat/Db$Tx;->type:I

    const/4 v7, 0x1

    if-ne v2, v7, :cond_d

    iget-wide v1, v1, Lapp/hisabat/Db$Tx;->amount:J

    add-long/2addr v1, v3

    goto :goto_f

    :cond_d
    iget-wide v1, v1, Lapp/hisabat/Db$Tx;->amount:J

    add-long/2addr v13, v1

    move-wide v1, v3

    :goto_f
    move-object/from16 v20, v8

    move-object v8, v9

    move v9, v11

    move-object v4, v15

    const/4 v3, 0x4

    const/4 v7, 0x1

    move v15, v5

    move-object v11, v10

    move/from16 v10, v23

    move-object/from16 v5, v31

    goto/16 :goto_2

    :cond_e
    move-object/from16 v31, v5

    move/from16 v23, v10

    move-object v10, v11

    move v5, v15

    move-object v15, v4

    move v11, v9

    move-object v9, v8

    move-object v8, v14

    .line 246
    aget-object v3, v1, v2

    const/4 v4, 0x2

    invoke-virtual {v6, v3, v4}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    add-int/lit8 v2, v2, 0x1

    move v13, v4

    move-object v8, v9

    move v9, v11

    move-object v4, v15

    const/4 v3, 0x4

    const/4 v7, 0x1

    move v15, v5

    move-object v11, v10

    move/from16 v10, v23

    move-object/from16 v5, v31

    goto/16 :goto_1

    :cond_f
    move-object/from16 v31, v5

    move/from16 v23, v10

    move-object v10, v11

    move v5, v15

    move-object v15, v4

    move v11, v9

    move v4, v13

    move-object v9, v8

    move-object v8, v14

    .line 245
    aget-object v3, v1, v2

    const/4 v7, 0x1

    invoke-virtual {v6, v3, v7}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    add-int/lit8 v2, v2, 0x1

    move-object v8, v9

    move v9, v11

    move-object v4, v15

    const/4 v3, 0x4

    move v15, v5

    move-object v11, v10

    move/from16 v10, v23

    move-object/from16 v5, v31

    goto/16 :goto_0

    :array_0
    .array-data 8
        0x4018000000000000L    # 6.0
        0x402c000000000000L    # 14.0
        0x4046000000000000L    # 44.0
        0x402c000000000000L    # 14.0
        0x402c000000000000L    # 14.0
        0x4032000000000000L    # 18.0
    .end array-data
.end method

.method static styles()Ljava/lang/String;
    .locals 11

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?><styleSheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\"><numFmts count=\"2\"><numFmt numFmtId=\"164\" formatCode=\"#,##0.00\"/><numFmt numFmtId=\"165\" formatCode=\"#,##0.00&quot; \u0644\u0647&quot;;#,##0.00&quot; \u0639\u0644\u064a\u0647&quot;;0.00\"/></numFmts><fonts count=\"8\">"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xb

    const/4 v2, 0x0

    const-string v3, "FF1F2937"

    .line 142
    invoke-static {v1, v2, v3}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "FF0F766E"

    const/16 v6, 0x14

    const/4 v7, 0x1

    invoke-static {v6, v7, v5}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    const-string v6, "FF7A8A99"

    invoke-static {v5, v2, v6}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1, v7, v3}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "FFC2410C"

    .line 143
    invoke-static {v1, v7, v3}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "FF15803D"

    invoke-static {v1, v7, v5}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1, v2, v3}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1, v2, v5}, Lapp/hisabat/Xl;->font(IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</fonts><fills count=\"3\"><fill><patternFill patternType=\"none\"/></fill><fill><patternFill patternType=\"gray125\"/></fill><fill><patternFill patternType=\"solid\"><fgColor rgb=\"FFE8F3F2\"/><bgColor indexed=\"64\"/></patternFill></fill></fills><borders count=\"2\"><border><left/><right/><top/><bottom/><diagonal/></border><border><left style=\"thin\"><color rgb=\"FFD5DEE4\"/></left><right style=\"thin\"><color rgb=\"FFD5DEE4\"/></right><top style=\"thin\"><color rgb=\"FFD5DEE4\"/></top><bottom style=\"thin\"><color rgb=\"FFD5DEE4\"/></bottom><diagonal/></border></borders><cellStyleXfs count=\"1\"><xf numFmtId=\"0\" fontId=\"0\" fillId=\"0\" borderId=\"0\"/></cellStyleXfs><cellXfs count=\"19\">"

    .line 144
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    .line 150
    invoke-static {v2, v2, v2, v2, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "center"

    .line 151
    invoke-static {v2, v7, v2, v2, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    .line 152
    invoke-static {v2, v3, v2, v2, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    const-string v5, "right"

    .line 153
    invoke-static {v2, v4, v2, v2, v5}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-static {v2, v2, v2, v2, v5}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    invoke-static {v2, v4, v3, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-static {v2, v2, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "right wrap"

    .line 157
    invoke-static {v2, v2, v2, v7, v6}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa4

    const/4 v8, 0x6

    .line 158
    invoke-static {v6, v8, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x7

    .line 159
    invoke-static {v6, v9, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xa5

    .line 160
    invoke-static {v10, v9, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-static {v10, v8, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    invoke-static {v2, v3, v2, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-static {v2, v4, v3, v7, v5}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x4

    .line 164
    invoke-static {v6, v8, v3, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    .line 165
    invoke-static {v6, v9, v3, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    invoke-static {v10, v9, v3, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-static {v10, v8, v3, v7, v1}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-static {v2, v4, v2, v2, v5}, Lapp/hisabat/Xl;->xf(IIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</cellXfs><cellStyles count=\"1\"><cellStyle name=\"Normal\" xfId=\"0\" builtinId=\"0\"/></cellStyles></styleSheet>"

    .line 169
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static summary(Ljava/util/List;J)Ljava/lang/String;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Customer;",
            ">;J)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 295
    new-instance v0, Lapp/hisabat/Xl$Sh;

    invoke-direct {v0}, Lapp/hisabat/Xl$Sh;-><init>()V

    const/16 v1, 0x22

    const/4 v2, 0x1

    .line 296
    invoke-virtual {v0, v2, v1}, Lapp/hisabat/Xl$Sh;->row(II)V

    const-string v1, "\u0645\u0644\u062e\u0635 \u062d\u0633\u0627\u0628\u0627\u062a \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    const-string v3, "A"

    invoke-virtual {v0, v3, v1, v2}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v1, 0x4

    new-array v4, v1, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "B"

    aput-object v6, v4, v5

    const-string v7, "C"

    aput-object v7, v4, v2

    const/4 v8, 0x2

    const-string v9, "D"

    aput-object v9, v4, v8

    const/4 v10, 0x3

    const-string v11, "E"

    aput-object v11, v4, v10

    move v12, v5

    :goto_0
    if-lt v12, v1, :cond_7

    invoke-virtual {v0, v3, v11}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0, v8, v5}, Lapp/hisabat/Xl$Sh;->row(II)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v12, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u062a\u0642\u0631\u064a\u0631 \u0641\u064a: "

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p2}, Lapp/hisabat/Xl;->longDate(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4, v8}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    new-array v13, v1, [Ljava/lang/String;

    aput-object v6, v13, v5

    aput-object v7, v13, v2

    aput-object v9, v13, v8

    aput-object v11, v13, v10

    move v4, v5

    :goto_1
    if-lt v4, v1, :cond_6

    invoke-virtual {v0, v3, v11}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x18

    .line 299
    invoke-virtual {v0, v1, v12}, Lapp/hisabat/Xl$Sh;->row(II)V

    const/4 v14, 0x5

    new-array v15, v14, [Ljava/lang/String;

    const-string v4, "#"

    aput-object v4, v15, v5

    const-string v4, "\u0627\u0644\u0639\u0645\u064a\u0644"

    aput-object v4, v15, v2

    const-string v4, "\u0631\u0642\u0645 \u0627\u0644\u0647\u0627\u062a\u0641"

    aput-object v4, v15, v8

    const-string v4, "\u0639\u062f\u062f \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    aput-object v4, v15, v10

    const-string v4, "\u0627\u0644\u0631\u0635\u064a\u062f"

    aput-object v4, v15, v1

    new-array v4, v14, [Ljava/lang/String;

    aput-object v3, v4, v5

    aput-object v6, v4, v2

    aput-object v7, v4, v8

    aput-object v9, v4, v10

    aput-object v11, v4, v1

    move v8, v5

    :goto_2
    if-lt v8, v14, :cond_5

    .line 305
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const-wide/16 v16, 0x0

    move v4, v5

    move-wide/from16 v14, v16

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-wide/high16 v18, 0x4059000000000000L    # 100.0

    if-nez v8, :cond_1

    add-int/2addr v1, v2

    .line 316
    invoke-virtual {v0, v1, v12}, Lapp/hisabat/Xl$Sh;->row(II)V

    const-string v4, "\u0627\u0644\u0625\u062c\u0645\u0627\u0644\u064a"

    const/16 v5, 0xd

    .line 317
    invoke-virtual {v0, v3, v4, v5}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v6, v5}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {v0, v7, v5}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {v0, v9, v5}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    invoke-virtual {v0, v3, v9}, Lapp/hisabat/Xl$Sh;->merge(Ljava/lang/String;Ljava/lang/String;)V

    long-to-double v3, v14

    div-double v3, v3, v18

    cmp-long v5, v14, v16

    if-gez v5, :cond_0

    const/16 v5, 0x11

    goto :goto_4

    :cond_0
    const/16 v5, 0x10

    .line 318
    :goto_4
    invoke-virtual {v0, v11, v3, v4, v5}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    const/4 v3, 0x5

    new-array v3, v3, [D

    .line 319
    fill-array-data v3, :array_0

    invoke-static {v3}, Lapp/hisabat/Xl;->cols([D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v11, v3, v2}, Lapp/hisabat/Xl$Sh;->xml(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 305
    :cond_1
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/hisabat/Db$Customer;

    add-int/2addr v4, v2

    add-int/lit8 v1, v1, 0x1

    .line 307
    iget-wide v12, v8, Lapp/hisabat/Db$Customer;->balance:J

    add-long/2addr v14, v12

    .line 308
    invoke-virtual {v0, v1, v5}, Lapp/hisabat/Xl$Sh;->row(II)V

    int-to-double v12, v4

    const/4 v5, 0x6

    .line 309
    invoke-virtual {v0, v3, v12, v13, v5}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    .line 310
    iget-object v12, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    const-string v13, ""

    if-nez v12, :cond_2

    move-object v12, v13

    goto :goto_5

    :cond_2
    iget-object v12, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    :goto_5
    const/4 v2, 0x7

    invoke-virtual {v0, v6, v12, v2}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    .line 311
    iget-object v2, v8, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_6

    :cond_3
    iget-object v13, v8, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    :goto_6
    invoke-virtual {v0, v7, v13, v5}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    .line 312
    iget v2, v8, Lapp/hisabat/Db$Customer;->count:I

    int-to-double v12, v2

    invoke-virtual {v0, v9, v12, v13, v5}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    .line 313
    iget-wide v12, v8, Lapp/hisabat/Db$Customer;->balance:J

    long-to-double v12, v12

    div-double v12, v12, v18

    move/from16 p0, v1

    iget-wide v1, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v1, v1, v16

    if-gez v1, :cond_4

    const/16 v1, 0xb

    goto :goto_7

    :cond_4
    const/16 v1, 0xa

    :goto_7
    invoke-virtual {v0, v11, v12, v13, v1}, Lapp/hisabat/Xl$Sh;->num(Ljava/lang/String;DI)V

    move/from16 v1, p0

    const/4 v2, 0x1

    const/4 v5, 0x0

    const/16 v12, 0x18

    goto/16 :goto_3

    .line 302
    :cond_5
    aget-object v2, v4, v8

    aget-object v5, v15, v8

    const/4 v12, 0x5

    invoke-virtual {v0, v2, v5, v12}, Lapp/hisabat/Xl$Sh;->str(Ljava/lang/String;Ljava/lang/String;I)V

    add-int/lit8 v8, v8, 0x1

    move v14, v12

    const/4 v2, 0x1

    const/4 v5, 0x0

    const/16 v12, 0x18

    goto/16 :goto_2

    .line 297
    :cond_6
    aget-object v2, v13, v4

    invoke-virtual {v0, v2, v8}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto/16 :goto_1

    .line 296
    :cond_7
    aget-object v2, v4, v12

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v5}, Lapp/hisabat/Xl$Sh;->blank(Ljava/lang/String;I)V

    add-int/lit8 v12, v12, 0x1

    move v2, v5

    const/4 v5, 0x0

    goto/16 :goto_0

    nop

    :array_0
    .array-data 8
        0x4018000000000000L    # 6.0
        0x4041000000000000L    # 34.0
        0x4032000000000000L    # 18.0
        0x4030000000000000L    # 16.0
        0x4032000000000000L    # 18.0
    .end array-data
.end method

.method static xf(IIIILjava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 179
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-lez v0, :cond_2

    const-string v0, "center"

    .line 180
    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "right"

    .line 181
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "<alignment horizontal=\""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" vertical=\"center\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "wrap"

    invoke-virtual {p4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_1

    const-string v1, " wrapText=\"1\""

    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, " readingOrder=\"2\"/>"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 183
    :cond_2
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "<xf numFmtId=\""

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, "\" fontId=\""

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" fillId=\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" borderId=\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" xfId=\"0\" applyNumberFormat=\"1\" applyFont=\"1\" applyFill=\"1\" applyBorder=\"1\" applyAlignment=\"1\">"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "</xf>"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
