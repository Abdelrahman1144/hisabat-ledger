.class Lapp/hisabat/Th$AGfx;
.super Ljava/lang/Object;
.source "Th.java"

# interfaces
.implements Lapp/hisabat/Gfx;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Th;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AGfx"
.end annotation


# instance fields
.field cv:Landroid/graphics/Canvas;

.field final doc:Landroid/graphics/pdf/PdfDocument;

.field n:I

.field final p:Landroid/graphics/Paint;

.field page:Landroid/graphics/pdf/PdfDocument$Page;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    new-instance v0, Landroid/graphics/pdf/PdfDocument;

    invoke-direct {v0}, Landroid/graphics/pdf/PdfDocument;-><init>()V

    iput-object v0, p0, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    const/4 v0, 0x0

    .line 153
    iput v0, p0, Lapp/hisabat/Th$AGfx;->n:I

    .line 154
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public fillRect(FFFFI)V
    .locals 7

    .line 163
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lapp/hisabat/Th$AGfx;->cv:Landroid/graphics/Canvas;

    iget-object v6, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method finish()V
    .locals 2

    .line 181
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->page:Landroid/graphics/pdf/PdfDocument$Page;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    invoke-virtual {v1, v0}, Landroid/graphics/pdf/PdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/hisabat/Th$AGfx;->page:Landroid/graphics/pdf/PdfDocument$Page;

    return-void
.end method

.method font(FZ)V
    .locals 2

    .line 171
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 172
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 173
    iget-object p1, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    const-string v0, "sans-serif"

    invoke-static {v0, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method public line(FFFFIF)V
    .locals 6

    .line 166
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p6, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->cv:Landroid/graphics/Canvas;

    iget-object v5, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 168
    iget-object p1, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public newPage()V
    .locals 5

    .line 156
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->page:Landroid/graphics/pdf/PdfDocument$Page;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    invoke-virtual {v1, v0}, Landroid/graphics/pdf/PdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    .line 157
    :cond_0
    iget v0, p0, Lapp/hisabat/Th$AGfx;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/hisabat/Th$AGfx;->n:I

    .line 158
    iget-object v0, p0, Lapp/hisabat/Th$AGfx;->doc:Landroid/graphics/pdf/PdfDocument;

    new-instance v1, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;

    const/16 v2, 0x34a

    iget v3, p0, Lapp/hisabat/Th$AGfx;->n:I

    const/16 v4, 0x253

    invoke-direct {v1, v4, v2, v3}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;-><init>(III)V

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;->create()Landroid/graphics/pdf/PdfDocument$PageInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfDocument;->startPage(Landroid/graphics/pdf/PdfDocument$PageInfo;)Landroid/graphics/pdf/PdfDocument$Page;

    move-result-object v0

    iput-object v0, p0, Lapp/hisabat/Th$AGfx;->page:Landroid/graphics/pdf/PdfDocument$Page;

    .line 159
    invoke-virtual {v0}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    iput-object v0, p0, Lapp/hisabat/Th$AGfx;->cv:Landroid/graphics/Canvas;

    const/4 v1, -0x1

    .line 160
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void
.end method

.method public text(Ljava/lang/String;FFFZII)V
    .locals 0

    .line 176
    invoke-virtual {p0, p4, p5}, Lapp/hisabat/Th$AGfx;->font(FZ)V

    iget-object p4, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {p4, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    iget-object p4, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    if-nez p7, :cond_0

    sget-object p5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_0
    const/4 p5, 0x1

    if-ne p7, p5, :cond_1

    sget-object p5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_1
    sget-object p5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_0
    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 178
    iget-object p4, p0, Lapp/hisabat/Th$AGfx;->cv:Landroid/graphics/Canvas;

    iget-object p5, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, p2, p3, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public width(Ljava/lang/String;FZ)F
    .locals 0

    .line 180
    invoke-virtual {p0, p2, p3}, Lapp/hisabat/Th$AGfx;->font(FZ)V

    iget-object p2, p0, Lapp/hisabat/Th$AGfx;->p:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    return p1
.end method
