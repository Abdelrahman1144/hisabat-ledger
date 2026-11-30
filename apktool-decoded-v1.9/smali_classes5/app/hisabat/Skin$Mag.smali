.class Lapp/hisabat/Skin$Mag;
.super Landroid/graphics/drawable/Drawable;
.source "Skin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Skin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Mag"
.end annotation


# instance fields
.field final col:I

.field final sz:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 177
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Lapp/hisabat/Skin$Mag;->col:I

    iput p2, p0, Lapp/hisabat/Skin$Mag;->sz:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 179
    new-instance v5, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 180
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 181
    iget v0, p0, Lapp/hisabat/Skin$Mag;->col:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    iget v0, p0, Lapp/hisabat/Skin$Mag;->sz:I

    int-to-float v0, v0

    const/high16 v1, 0x41300000    # 11.0f

    div-float/2addr v0, v1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 183
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 184
    iget v0, p0, Lapp/hisabat/Skin$Mag;->sz:I

    int-to-float v1, v0

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    int-to-float v2, v0

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    int-to-float v0, v0

    mul-float/2addr v0, v3

    .line 185
    invoke-virtual {p1, v2, v0, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    add-float v3, v0, v1

    .line 186
    iget v0, p0, Lapp/hisabat/Skin$Mag;->sz:I

    int-to-float v1, v0

    const v4, 0x3f5c28f6    # 0.86f

    mul-float v6, v1, v4

    int-to-float v0, v0

    mul-float/2addr v4, v0

    move-object v0, p1

    move v1, v2

    move v2, v3

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 192
    iget v0, p0, Lapp/hisabat/Skin$Mag;->sz:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 191
    iget v0, p0, Lapp/hisabat/Skin$Mag;->sz:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
