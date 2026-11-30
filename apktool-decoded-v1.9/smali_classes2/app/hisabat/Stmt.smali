.class public Lapp/hisabat/Stmt;
.super Ljava/lang/Object;
.source "Stmt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Stmt$Row;
    }
.end annotation


# static fields
.field static final GREEN:I = -0xea7fc3

.field public static final H:I = 0x34a

.field static final HEAD:I = -0x150b0d

.field static final INK:I = -0xe0d6cd

.field static final LINE:I = -0x26211d

.field public static final M:I = 0x20

.field static final MONTHS:[Ljava/lang/String;

.field static final MUTED:I = -0x84786c

.field static final RED:I = -0x3dbef4

.field static final RLM:Ljava/lang/String; = "\u200f"

.field static final TEAL:I = -0xf08992

.field public static final W:I = 0x253


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const-string v0, "\u064a\u0646\u0627\u064a\u0631"

    const-string v1, "\u0641\u0628\u0631\u0627\u064a\u0631"

    const-string v2, "\u0645\u0627\u0631\u0633"

    const-string v3, "\u0623\u0628\u0631\u064a\u0644"

    const-string v4, "\u0645\u0627\u064a\u0648"

    const-string v5, "\u064a\u0648\u0646\u064a\u0648"

    const-string v6, "\u064a\u0648\u0644\u064a\u0648"

    const-string v7, "\u0623\u063a\u0633\u0637\u0633"

    const-string v8, "\u0633\u0628\u062a\u0645\u0628\u0631"

    const-string v9, "\u0623\u0643\u062a\u0648\u0628\u0631"

    const-string v10, "\u0646\u0648\u0641\u0645\u0628\u0631"

    const-string v11, "\u062f\u064a\u0633\u0645\u0628\u0631"

    .line 20
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    .line 18
    sput-object v0, Lapp/hisabat/Stmt;->MONTHS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static balColor(J)I
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-lez p0, :cond_0

    const p0, -0x3dbef4

    goto :goto_0

    :cond_0
    if-gez p0, :cond_1

    const p0, -0xea7fc3

    goto :goto_0

    :cond_1
    const p0, -0x84786c

    :goto_0
    return p0
.end method

.method static balLabel(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-lez p0, :cond_0

    const-string p0, "\u0639\u0644\u064a\u0647"

    goto :goto_0

    :cond_0
    if-gez p0, :cond_1

    const-string p0, "\u0644\u0647"

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static balText(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    const-string p0, "\u0645\u0633\u0648\u0651\u0649"

    goto :goto_0

    .line 39
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Lapp/hisabat/Stmt;->balLabel(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static d2(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    .line 27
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

    .line 29
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 30
    new-instance p0, Ljava/lang/StringBuilder;

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Stmt;->d2(I)Ljava/lang/String;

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

    invoke-static {v1}, Lapp/hisabat/Stmt;->d2(I)Ljava/lang/String;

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

.method static longDate(J)Ljava/lang/String;
    .locals 3

    .line 33
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 34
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

    sget-object v1, Lapp/hisabat/Stmt;->MONTHS:[Ljava/lang/String;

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

    .line 35
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Stmt;->d2(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xc

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Lapp/hisabat/Stmt;->d2(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 34
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static money(J)Ljava/lang/String;
    .locals 1

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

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

.method static num(J)Ljava/lang/String;
    .locals 3

    .line 23
    new-instance v0, Ljava/text/DecimalFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v1

    const-string v2, "#,##0.##"

    invoke-direct {v0, v2, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 24
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    long-to-double p0, p0

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    div-double/2addr p0, v1

    invoke-virtual {v0, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static render(Lapp/hisabat/Gfx;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;J)I
    .locals 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/hisabat/Gfx;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lapp/hisabat/Stmt$Row;",
            ">;J)I"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    .line 72
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v7, 0x1

    if-nez v1, :cond_1b

    sub-long v17, v13, v15

    .line 82
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v6

    .line 83
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 84
    new-array v4, v6, [F

    const/16 v19, 0x0

    move/from16 v0, v19

    :goto_1
    const/high16 v20, 0x41500000    # 13.0f

    if-lt v0, v6, :cond_1a

    .line 92
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v0, v7

    move/from16 v1, v19

    :goto_2
    const/high16 v21, 0x43830000    # 262.0f

    const/high16 v22, 0x42600000    # 56.0f

    if-eqz v0, :cond_0

    move/from16 v0, v21

    goto :goto_3

    :cond_0
    move/from16 v0, v22

    :goto_3
    const/high16 v23, 0x41d00000    # 26.0f

    add-float v0, v0, v23

    move v3, v1

    :goto_4
    const v25, 0x44478000    # 798.0f

    if-ge v3, v6, :cond_2

    .line 97
    aget v26, v4, v3

    add-float v27, v0, v26

    cmpg-float v27, v27, v25

    if-lez v27, :cond_1

    goto :goto_5

    :cond_1
    add-float v0, v0, v26

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_2
    :goto_5
    if-ge v3, v6, :cond_3

    if-ne v3, v1, :cond_3

    .line 98
    aget v26, v4, v3

    add-float v0, v0, v26

    add-int/lit8 v3, v3, 0x1

    :cond_3
    if-lt v3, v6, :cond_4

    move/from16 v26, v7

    goto :goto_6

    :cond_4
    move/from16 v26, v19

    :goto_6
    const/high16 v27, 0x41e00000    # 28.0f

    if-eqz v26, :cond_5

    add-float v0, v0, v27

    cmpl-float v0, v0, v25

    if-lez v0, :cond_5

    if-le v3, v1, :cond_5

    .line 101
    filled-new-array {v1, v3}, [I

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    filled-new-array {v3, v3}, [I

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 103
    :cond_5
    filled-new-array {v1, v3}, [I

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v26, :cond_19

    .line 107
    :goto_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    move/from16 v1, v19

    :goto_8
    if-lt v1, v3, :cond_6

    return v3

    .line 109
    :cond_6
    invoke-interface/range {p0 .. p0}, Lapp/hisabat/Gfx;->newPage()V

    .line 110
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v0, v0, v19

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, [I

    aget v11, v25, v7

    if-nez v1, :cond_7

    move v12, v7

    goto :goto_9

    :cond_7
    move/from16 v12, v19

    :goto_9
    add-int/lit8 v7, v3, -0x1

    if-ne v1, v7, :cond_8

    const/16 v26, 0x1

    goto :goto_a

    :cond_8
    move/from16 v26, v19

    :goto_a
    if-eqz v12, :cond_e

    const-string v7, "\u062d\u0633\u0627\u0628\u0627\u062a"

    const/high16 v30, 0x42300000    # 44.0f

    const/high16 v31, 0x41880000    # 17.0f

    const/16 v32, 0x1

    const v33, -0xf08992

    const/16 v34, 0x2

    const v35, 0x440cc000    # 563.0f

    move/from16 v36, v0

    move-object/from16 v0, p0

    move/from16 v37, v1

    move-object v1, v7

    move-object/from16 v38, v2

    move/from16 v2, v35

    move v7, v3

    move/from16 v3, v30

    move-object/from16 v24, v4

    move/from16 v4, v31

    move-object/from16 v40, v5

    move/from16 v5, v32

    move/from16 v41, v6

    move/from16 v6, v33

    move/from16 v25, v7

    const/4 v10, 0x1

    move/from16 v7, v34

    .line 114
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u062f\u0641\u062a\u0631 \u062f\u064a\u0648\u0646 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v5, 0x0

    const v6, -0x84786c

    const/4 v7, 0x0

    .line 115
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v1, 0x42000000    # 32.0f

    const/high16 v2, 0x42700000    # 60.0f

    const/high16 v4, 0x42700000    # 60.0f

    const v5, -0x26211d

    const/high16 v6, 0x3f800000    # 1.0f

    const v3, 0x440cc000    # 563.0f

    .line 116
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    const-string v1, "\u0643\u0634\u0641 \u062d\u0633\u0627\u0628 \u0627\u0644\u0639\u0645\u064a\u0644"

    const v2, 0x4394c000    # 297.5f

    const/high16 v3, 0x42cc0000    # 102.0f

    const/high16 v4, 0x41b00000    # 22.0f

    const/4 v5, 0x1

    const v6, -0xf08992

    const/4 v7, 0x1

    .line 117
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u062a\u0642\u0631\u064a\u0631 \u0641\u064a: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p4 .. p5}, Lapp/hisabat/Stmt;->longDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x42f80000    # 124.0f

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v5, 0x0

    const v6, -0x84786c

    move-object/from16 v0, p0

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v1, 0x42000000    # 32.0f

    const/high16 v2, 0x430e0000    # 142.0f

    const/high16 v4, 0x430e0000    # 142.0f

    const v5, -0x26211d

    const/high16 v6, 0x3f800000    # 1.0f

    const v3, 0x440cc000    # 563.0f

    .line 119
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    if-nez p1, :cond_9

    const-string v0, ""

    goto :goto_b

    :cond_9
    move-object/from16 v0, p1

    .line 122
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u200f\u0627\u0644\u0639\u0645\u064a\u0644: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v0, 0x41600000    # 14.0f

    move v4, v0

    :goto_c
    const/high16 v0, 0x41100000    # 9.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_b

    .line 124
    invoke-interface {v8, v1, v4, v10}, Lapp/hisabat/Gfx;->width(Ljava/lang/String;FZ)F

    move-result v0

    const/high16 v2, 0x437a0000    # 250.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_a

    goto :goto_d

    :cond_a
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v4, v0

    goto :goto_c

    :cond_b
    :goto_d
    const/high16 v3, 0x432c0000    # 172.0f

    const/4 v5, 0x1

    const v6, -0xe0d6cd

    const/4 v7, 0x2

    const v2, 0x440cc000    # 563.0f

    move-object/from16 v0, p0

    .line 125
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    if-eqz v9, :cond_c

    .line 127
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u0631\u0642\u0645 \u0627\u0644\u0647\u0627\u062a\u0641: \u202a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u202c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x0

    const v6, -0xe0d6cd

    const/4 v7, 0x2

    const v2, 0x440cc000    # 563.0f

    const/high16 v3, 0x43440000    # 196.0f

    move-object/from16 v0, p0

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v0, 0x43580000    # 216.0f

    goto :goto_e

    :cond_c
    const/high16 v0, 0x43440000    # 196.0f

    :goto_e
    move v3, v0

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u0639\u062f\u062f \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0627\u062a: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v7, v41

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x0

    const v6, -0xe0d6cd

    const/16 v30, 0x2

    const v2, 0x440cc000    # 563.0f

    move-object/from16 v0, p0

    move/from16 v31, v7

    move/from16 v7, v30

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v30, 0x439f0000    # 318.0f

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u0625\u062c\u0645\u0627\u0644\u064a \u0639\u0644\u064a\u0647: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v13, v14}, Lapp/hisabat/Stmt;->money(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x432c0000    # 172.0f

    const v6, -0x3dbef4

    const/4 v7, 0x2

    const/high16 v2, 0x439f0000    # 318.0f

    move-object/from16 v0, p0

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u0625\u062c\u0645\u0627\u0644\u064a \u0644\u0647: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v15 .. v16}, Lapp/hisabat/Stmt;->money(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x43400000    # 192.0f

    const v6, -0xea7fc3

    move-object/from16 v0, p0

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-wide/16 v28, 0x0

    cmp-long v0, v17, v28

    if-nez v0, :cond_d

    const-string v0, "\u0645\u0633\u0648\u0651\u0649"

    goto :goto_f

    .line 135
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static/range {v17 .. v18}, Lapp/hisabat/Stmt;->money(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v17 .. v18}, Lapp/hisabat/Stmt;->balLabel(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    :goto_f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u200f\u0627\u0644\u0631\u0635\u064a\u062f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x43560000    # 214.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/4 v5, 0x1

    invoke-static/range {v17 .. v18}, Lapp/hisabat/Stmt;->balColor(J)I

    move-result v6

    const/4 v7, 0x2

    move-object/from16 v0, p0

    move/from16 v2, v30

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    move/from16 v30, v21

    goto :goto_10

    :cond_e
    move/from16 v36, v0

    move/from16 v37, v1

    move-object/from16 v38, v2

    move/from16 v25, v3

    move-object/from16 v24, v4

    move-object/from16 v40, v5

    move/from16 v31, v6

    const/4 v10, 0x1

    const-wide/16 v28, 0x0

    move/from16 v30, v22

    :goto_10
    const/high16 v1, 0x42000000    # 32.0f

    add-float v32, v30, v23

    const v5, -0x150b0d

    const v3, 0x440cc000    # 563.0f

    move-object/from16 v0, p0

    move/from16 v2, v30

    move/from16 v4, v32

    .line 140
    invoke-interface/range {v0 .. v5}, Lapp/hisabat/Gfx;->fillRect(FFFFI)V

    const/high16 v0, 0x41880000    # 17.0f

    add-float v33, v30, v0

    const-string v1, "#"

    const/high16 v34, 0x44090000    # 548.0f

    const/high16 v4, 0x41280000    # 10.5f

    const/4 v5, 0x1

    const v6, -0xe0d6cd

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v34

    move/from16 v3, v33

    .line 142
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e"

    const/high16 v35, 0x43f70000    # 494.0f

    move/from16 v2, v35

    .line 143
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0629"

    const/high16 v41, 0x43e00000    # 448.0f

    const/4 v7, 0x2

    move/from16 v2, v41

    .line 144
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u0639\u0644\u064a\u0647"

    const/high16 v42, 0x437f0000    # 255.0f

    const v6, -0x3dbef4

    const/4 v7, 0x1

    move/from16 v2, v42

    .line 145
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u0644\u0647"

    const/high16 v43, 0x432d0000    # 173.0f

    const v6, -0xea7fc3

    move/from16 v2, v43

    .line 146
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "\u0627\u0644\u0631\u0635\u064a\u062f"

    const/high16 v44, 0x42a40000    # 82.0f

    const v6, -0xe0d6cd

    move/from16 v2, v44

    .line 147
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    move/from16 v1, v19

    move-wide/from16 v2, v28

    move/from16 v0, v36

    :goto_11
    if-lt v1, v0, :cond_17

    move v7, v0

    move/from16 v33, v32

    :goto_12
    const-string v6, "\u200f"

    if-lt v7, v11, :cond_13

    if-nez v31, :cond_f

    if-eqz v12, :cond_f

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    const v2, 0x4394c000    # 297.5f

    const/high16 v0, 0x41f00000    # 30.0f

    add-float v3, v33, v0

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x0

    const v7, -0x84786c

    const/4 v11, 0x1

    move-object/from16 v0, p0

    move-object v12, v6

    move v6, v7

    move v7, v11

    .line 174
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v0, 0x42300000    # 44.0f

    add-float v33, v33, v0

    goto :goto_13

    :cond_f
    move-object v12, v6

    :goto_13
    move/from16 v32, v33

    const/4 v11, 0x5

    const/16 v33, 0x3

    const/16 v34, 0x2

    const/high16 v35, 0x42000000    # 32.0f

    const v36, 0x440cc000    # 563.0f

    const/high16 v41, 0x43040000    # 132.0f

    const/high16 v45, 0x43560000    # 214.0f

    const/high16 v46, 0x43940000    # 296.0f

    if-eqz v26, :cond_11

    const/high16 v1, 0x42000000    # 32.0f

    add-float v26, v32, v27

    const v5, -0x150b0d

    const v3, 0x440cc000    # 563.0f

    move-object/from16 v0, p0

    move/from16 v2, v32

    move/from16 v4, v26

    .line 180
    invoke-interface/range {v0 .. v5}, Lapp/hisabat/Gfx;->fillRect(FFFFI)V

    const/high16 v0, 0x41900000    # 18.0f

    add-float v47, v32, v0

    const-string v1, "\u0627\u0644\u0625\u062c\u0645\u0627\u0644\u064a"

    const/high16 v2, 0x440b0000    # 556.0f

    const/high16 v4, 0x41380000    # 11.5f

    const/4 v5, 0x1

    const v6, -0xe0d6cd

    const/4 v7, 0x2

    move-object/from16 v0, p0

    move/from16 v3, v47

    .line 182
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 183
    invoke-static {v13, v14}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41300000    # 11.0f

    const v6, -0x3dbef4

    const/4 v7, 0x1

    move/from16 v2, v42

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 184
    invoke-static/range {v15 .. v16}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

    move-result-object v1

    const v6, -0xea7fc3

    move/from16 v2, v43

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v17 .. v18}, Lapp/hisabat/Stmt;->balText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41280000    # 10.5f

    invoke-static/range {v17 .. v18}, Lapp/hisabat/Stmt;->balColor(J)I

    move-result v6

    move-object/from16 v0, p0

    move/from16 v2, v44

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const/high16 v1, 0x42000000    # 32.0f

    const v5, -0x26211d

    const v6, 0x3f19999a    # 0.6f

    const v3, 0x440cc000    # 563.0f

    move/from16 v2, v32

    move/from16 v4, v32

    .line 187
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    new-array v7, v11, [F

    aput v35, v7, v19

    aput v41, v7, v10

    aput v45, v7, v34

    aput v46, v7, v33

    const/4 v12, 0x4

    aput v36, v7, v12

    move/from16 v6, v19

    :goto_14
    if-lt v6, v11, :cond_10

    move/from16 v39, v26

    goto :goto_15

    .line 189
    :cond_10
    aget v3, v7, v6

    const v5, -0x26211d

    const v39, 0x3f19999a    # 0.6f

    move-object/from16 v0, p0

    move v1, v3

    move/from16 v2, v32

    move/from16 v4, v26

    move/from16 v42, v6

    move/from16 v6, v39

    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    add-int/lit8 v6, v42, 0x1

    goto :goto_14

    :cond_11
    const/4 v12, 0x4

    move/from16 v39, v32

    :goto_15
    const/4 v7, 0x7

    new-array v6, v7, [F

    aput v35, v6, v19

    aput v41, v6, v10

    aput v45, v6, v34

    aput v46, v6, v33

    const v0, 0x43e38000    # 455.0f

    aput v0, v6, v12

    const v0, 0x44054000    # 533.0f

    aput v0, v6, v11

    const/4 v0, 0x6

    aput v36, v6, v0

    move/from16 v11, v19

    :goto_16
    if-lt v11, v7, :cond_12

    const/high16 v1, 0x42000000    # 32.0f

    const v5, -0x26211d

    const v6, 0x3f19999a    # 0.6f

    const v3, 0x440cc000    # 563.0f

    move-object/from16 v0, p0

    move/from16 v2, v30

    move/from16 v4, v30

    .line 193
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    move/from16 v2, v39

    move/from16 v4, v39

    .line 194
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200f\u062d\u0633\u0627\u0628\u0627\u062a  |  \u0635\u0641\u062d\u0629 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v11, v37, 0x1

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0645\u0646 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v7, v25

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x4394c000    # 297.5f

    const/high16 v3, 0x444d0000    # 820.0f

    const/high16 v4, 0x41100000    # 9.0f

    const/4 v5, 0x0

    const v6, -0x84786c

    const/16 v25, 0x1

    move-object/from16 v0, p0

    move/from16 v26, v7

    move/from16 v7, v25

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    move v7, v10

    move v1, v11

    move-object/from16 v4, v24

    move/from16 v3, v26

    move/from16 v6, v31

    move-object/from16 v2, v38

    move-object/from16 v5, v40

    move-object/from16 v10, p3

    goto/16 :goto_8

    :cond_12
    move/from16 v26, v25

    .line 192
    aget v3, v6, v11

    const v5, -0x26211d

    const v25, 0x3f19999a    # 0.6f

    move-object/from16 v0, p0

    move v1, v3

    move/from16 v2, v30

    move/from16 v4, v32

    move-object/from16 v36, v6

    move/from16 v6, v25

    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    add-int/lit8 v11, v11, 0x1

    move/from16 v25, v26

    move-object/from16 v6, v36

    goto :goto_16

    :cond_13
    move-object v5, v6

    const/4 v4, 0x4

    move-object/from16 v6, p3

    .line 153
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lapp/hisabat/Stmt$Row;

    .line 154
    iget v0, v1, Lapp/hisabat/Stmt$Row;->type:I

    move-object/from16 v32, v5

    iget-wide v4, v1, Lapp/hisabat/Stmt$Row;->amt:J

    if-ne v0, v10, :cond_14

    goto :goto_17

    :cond_14
    neg-long v4, v4

    :goto_17
    add-long v45, v2, v4

    .line 155
    aget v36, v24, v7

    const/high16 v47, 0x40000000    # 2.0f

    div-float v0, v36, v47

    add-float v48, v33, v0

    const/high16 v0, 0x40800000    # 4.0f

    add-float v49, v48, v0

    add-int/lit8 v50, v7, 0x1

    .line 156
    invoke-static/range {v50 .. v50}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v5, 0x0

    const v51, -0x84786c

    const/16 v52, 0x1

    move-object/from16 v0, p0

    move-object v3, v1

    move-object v1, v2

    move/from16 v2, v34

    move-object v10, v3

    move/from16 v3, v49

    move-object/from16 v53, v32

    move/from16 v6, v51

    move v9, v7

    move/from16 v7, v52

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 157
    iget-wide v0, v10, Lapp/hisabat/Stmt$Row;->ts:J

    invoke-static {v0, v1}, Lapp/hisabat/Stmt;->date(J)Ljava/lang/String;

    move-result-object v1

    const v6, -0xe0d6cd

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v35

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    move-object/from16 v7, v40

    .line 158
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/util/List;

    .line 159
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, v20

    div-float v0, v0, v47

    sub-float v48, v48, v0

    const/high16 v0, 0x40600000    # 3.5f

    add-float v48, v48, v0

    move/from16 v6, v19

    .line 160
    :goto_18
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-lt v6, v0, :cond_16

    .line 162
    iget v0, v10, Lapp/hisabat/Stmt$Row;->type:I

    if-ne v0, v1, :cond_15

    .line 163
    iget-wide v0, v10, Lapp/hisabat/Stmt$Row;->amt:J

    invoke-static {v0, v1}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41280000    # 10.5f

    const/4 v5, 0x0

    const v6, -0x3dbef4

    const/4 v9, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v42

    move/from16 v3, v49

    move-object v10, v7

    move v7, v9

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    const-string v1, "-"

    const/high16 v4, 0x41200000    # 10.0f

    const v6, -0x84786c

    const/4 v7, 0x1

    move/from16 v2, v43

    .line 164
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    move-object v9, v10

    goto :goto_19

    :cond_15
    move-object v9, v7

    const-string v1, "-"

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v5, 0x0

    const v6, -0x84786c

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v42

    move/from16 v3, v49

    .line 166
    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 167
    iget-wide v0, v10, Lapp/hisabat/Stmt$Row;->amt:J

    invoke-static {v0, v1}, Lapp/hisabat/Stmt;->num(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41280000    # 10.5f

    const v6, -0xea7fc3

    move-object/from16 v0, p0

    move/from16 v2, v43

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    .line 169
    :goto_19
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v7, v53

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v45 .. v46}, Lapp/hisabat/Stmt;->balText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v5, 0x0

    invoke-static/range {v45 .. v46}, Lapp/hisabat/Stmt;->balColor(J)I

    move-result v6

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v44

    move/from16 v3, v49

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    add-float v33, v33, v36

    const/high16 v1, 0x42000000    # 32.0f

    const v5, -0x26211d

    const v6, 0x3f19999a    # 0.6f

    const v3, 0x440cc000    # 563.0f

    move/from16 v2, v33

    move/from16 v4, v33

    .line 171
    invoke-interface/range {v0 .. v6}, Lapp/hisabat/Gfx;->line(FFFFIF)V

    move-object/from16 v40, v9

    move-wide/from16 v2, v45

    move/from16 v7, v50

    const/4 v10, 0x1

    move-object/from16 v9, p2

    goto/16 :goto_12

    :cond_16
    move-object v5, v7

    move-object/from16 v7, v53

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    int-to-float v0, v6

    mul-float v0, v0, v20

    add-float v3, v48, v0

    const/high16 v4, 0x41200000    # 10.0f

    const/16 v32, 0x0

    const v39, -0xe0d6cd

    const/16 v40, 0x2

    move-object/from16 v0, p0

    move/from16 v2, v41

    move-object/from16 v54, v5

    move/from16 v5, v32

    move/from16 v32, v6

    move/from16 v6, v39

    move-object/from16 v39, v7

    move/from16 v7, v40

    invoke-interface/range {v0 .. v7}, Lapp/hisabat/Gfx;->text(Ljava/lang/String;FFFZII)V

    add-int/lit8 v6, v32, 0x1

    move-object/from16 v53, v39

    move-object/from16 v7, v54

    const/4 v1, 0x1

    goto/16 :goto_18

    :cond_17
    move-object/from16 v4, p3

    move-object/from16 v54, v40

    .line 151
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/hisabat/Stmt$Row;

    iget v5, v5, Lapp/hisabat/Stmt$Row;->type:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_18

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/hisabat/Stmt$Row;

    iget-wide v5, v5, Lapp/hisabat/Stmt$Row;->amt:J

    goto :goto_1a

    :cond_18
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/hisabat/Stmt$Row;

    iget-wide v5, v5, Lapp/hisabat/Stmt$Row;->amt:J

    neg-long v5, v5

    :goto_1a
    add-long/2addr v2, v5

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v9, p2

    move-object/from16 v40, v54

    const/4 v10, 0x1

    goto/16 :goto_11

    :cond_19
    move-object/from16 v9, p2

    move v1, v3

    move/from16 v0, v19

    goto/16 :goto_2

    :cond_1a
    move-object/from16 v24, v4

    move-object/from16 v54, v5

    move/from16 v31, v6

    move-object v4, v10

    const-wide/16 v28, 0x0

    .line 86
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/hisabat/Stmt$Row;

    iget-object v1, v1, Lapp/hisabat/Stmt$Row;->note:Ljava/lang/String;

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x43110000    # 145.0f

    const/4 v5, 0x4

    invoke-static {v8, v1, v2, v3, v5}, Lapp/hisabat/Stmt;->wrap(Lapp/hisabat/Gfx;Ljava/lang/String;FFI)Ljava/util/List;

    move-result-object v1

    move-object/from16 v3, v54

    .line 87
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v20

    add-float/2addr v1, v2

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v24, v0

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v9, p2

    move-object v5, v3

    move-object/from16 v4, v24

    const/4 v7, 0x1

    goto/16 :goto_1

    :cond_1b
    move-object v4, v10

    const-wide/16 v28, 0x0

    .line 72
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/hisabat/Stmt$Row;

    iget v2, v1, Lapp/hisabat/Stmt$Row;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1c

    iget-wide v1, v1, Lapp/hisabat/Stmt$Row;->amt:J

    add-long/2addr v13, v1

    goto :goto_1b

    :cond_1c
    iget-wide v1, v1, Lapp/hisabat/Stmt$Row;->amt:J

    add-long/2addr v15, v1

    :goto_1b
    move-object/from16 v9, p2

    move-object v10, v4

    goto/16 :goto_0
.end method

.method static wrap(Lapp/hisabat/Gfx;Ljava/lang/String;FFI)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/hisabat/Gfx;",
            "Ljava/lang/String;",
            "FFI)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p4

    .line 42
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, ""

    if-nez p1, :cond_0

    move-object v5, v4

    goto :goto_0

    :cond_0
    move-object/from16 v5, p1

    :goto_0
    const-string v6, "\r"

    .line 44
    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 45
    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    const/4 v9, 0x1

    if-lt v8, v6, :cond_2

    .line 62
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_1

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v3, v7, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    add-int/lit8 v1, v2, -0x1

    .line 64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    return-object v3

    .line 45
    :cond_2
    aget-object v10, v5, v8

    .line 46
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    const-string v11, "\\s+"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 48
    array-length v11, v10

    move-object v13, v4

    move v12, v7

    :goto_2
    if-lt v12, v11, :cond_3

    .line 60
    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 48
    :cond_3
    aget-object v14, v10, v12

    .line 49
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_4

    move v15, v7

    goto/16 :goto_9

    .line 50
    :cond_4
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_5

    move-object v9, v14

    goto :goto_3

    :cond_5
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v15, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 51
    :goto_3
    new-instance v15, Ljava/lang/StringBuilder;

    const-string v7, "\u200f"

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/4 v2, 0x0

    invoke-interface {v0, v15, v1, v2}, Lapp/hisabat/Gfx;->width(Ljava/lang/String;FZ)F

    move-result v15

    cmpg-float v2, v15, p3

    if-lez v2, :cond_8

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6

    goto :goto_5

    .line 58
    :cond_6
    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v13, v14

    :cond_7
    :goto_4
    const/4 v15, 0x0

    goto :goto_9

    :cond_8
    :goto_5
    move-object v13, v9

    .line 53
    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    invoke-interface {v0, v2, v1, v9}, Lapp/hisabat/Gfx;->width(Ljava/lang/String;FZ)F

    move-result v2

    cmpl-float v2, v2, p3

    if-lez v2, :cond_7

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v9, 0x1

    if-gt v2, v9, :cond_9

    goto :goto_4

    .line 54
    :cond_9
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v9

    :goto_7
    if-le v2, v9, :cond_b

    .line 55
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v15, 0x0

    invoke-virtual {v13, v15, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9, v1, v15}, Lapp/hisabat/Gfx;->width(Ljava/lang/String;FZ)F

    move-result v9

    cmpl-float v9, v9, p3

    if-gtz v9, :cond_a

    goto :goto_8

    :cond_a
    add-int/lit8 v2, v2, -0x1

    const/4 v9, 0x1

    goto :goto_7

    :cond_b
    const/4 v15, 0x0

    .line 56
    :goto_8
    invoke-virtual {v13, v15, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v13, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    :goto_9
    add-int/lit8 v12, v12, 0x1

    move/from16 v2, p4

    move v7, v15

    const/4 v9, 0x1

    goto/16 :goto_2
.end method
