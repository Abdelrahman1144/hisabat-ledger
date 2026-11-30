.class Lapp/hisabat/Th$Swiper;
.super Ljava/lang/Object;
.source "Th.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Th;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Swiper"
.end annotation


# instance fields
.field final W:F

.field final a:Landroid/app/Activity;

.field drag:Z

.field dx:F

.field dx0:F

.field dy0:F

.field final lv:Landroid/widget/ListView;

.field openRow:Landroid/view/View;

.field overlay:Landroid/view/View;

.field pos:I

.field row:Landroid/view/View;

.field final slop:I

.field swallow:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/ListView;)V
    .locals 1

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 276
    iput v0, p0, Lapp/hisabat/Th$Swiper;->pos:I

    .line 280
    iput-object p1, p0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    iput-object p2, p0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    .line 281
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lapp/hisabat/Th$Swiper;->slop:I

    const/high16 p2, 0x43640000    # 228.0f

    .line 282
    invoke-static {p1, p2}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lapp/hisabat/Th$Swiper;->W:F

    return-void
.end method


# virtual methods
.method act(ILapp/hisabat/Db$Customer;)V
    .locals 4

    const/4 v0, 0x1

    .line 375
    invoke-virtual {p0, v0}, Lapp/hisabat/Th$Swiper;->close(Z)V

    .line 376
    iget-object v1, p0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-static {v1}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v1

    if-nez p1, :cond_0

    .line 378
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    new-instance v0, Lapp/hisabat/Th$Swiper$2;

    invoke-direct {v0, p0, p2}, Lapp/hisabat/Th$Swiper$2;-><init>(Lapp/hisabat/Th$Swiper;Lapp/hisabat/Db$Customer;)V

    const-string p2, "\u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u064a\u0644"

    const-string v1, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u064a\u0644 \u0648\u0643\u0644 \u0645\u0639\u0627\u0645\u0644\u0627\u062a\u0647 \u0646\u0647\u0627\u0626\u064a\u0627\u064b."

    const-string v2, "\u062d\u0630\u0641"

    invoke-static {p1, p2, v1, v2, v0}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 388
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    iget-wide v2, p2, Lapp/hisabat/Db$Customer;->id:J

    invoke-virtual {v1, v2, v3}, Lapp/hisabat/Db;->txs(J)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lapp/hisabat/Th;->exportPdf(Landroid/app/Activity;Lapp/hisabat/Db$Customer;Ljava/util/List;)V

    goto :goto_0

    .line 389
    :cond_1
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    iget-wide v2, p2, Lapp/hisabat/Db$Customer;->id:J

    invoke-virtual {v1, v2, v3}, Lapp/hisabat/Db;->txs(J)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lapp/hisabat/Th;->sharePdf(Landroid/app/Activity;Lapp/hisabat/Db$Customer;Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method close(Z)V
    .locals 4

    .line 363
    iget-object v0, p0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 364
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 365
    iput-object v1, p0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    .line 367
    :cond_0
    iget-object v0, p0, Lapp/hisabat/Th$Swiper;->openRow:Landroid/view/View;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    .line 368
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x78

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 369
    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 370
    :goto_0
    iput-object v1, p0, Lapp/hisabat/Th$Swiper;->openRow:Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    if-eqz p2, :cond_0

    .line 392
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/hisabat/Th$Swiper;->close(Z)V

    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 286
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_9

    if-eq p1, v2, :cond_5

    const/4 v3, 0x2

    const/4 v4, 0x3

    if-eq p1, v3, :cond_0

    if-eq p1, v4, :cond_5

    return v1

    .line 294
    :cond_0
    iget-boolean p1, p0, Lapp/hisabat/Th$Swiper;->swallow:Z

    if-eqz p1, :cond_1

    return v2

    .line 295
    :cond_1
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->row:Landroid/view/View;

    if-nez p1, :cond_2

    return v1

    .line 296
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v3, p0, Lapp/hisabat/Th$Swiper;->dx0:F

    sub-float/2addr p1, v3

    iput p1, p0, Lapp/hisabat/Th$Swiper;->dx:F

    .line 297
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Lapp/hisabat/Th$Swiper;->dy0:F

    sub-float/2addr p1, v3

    .line 298
    iget-boolean v3, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    if-nez v3, :cond_3

    iget v3, p0, Lapp/hisabat/Th$Swiper;->dx:F

    iget v5, p0, Lapp/hisabat/Th$Swiper;->slop:I

    int-to-float v5, v5

    cmpl-float v5, v3, v5

    if-lez v5, :cond_3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr p1, v5

    cmpl-float p1, v3, p1

    if-lez p1, :cond_3

    .line 299
    iput-boolean v2, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    .line 300
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 301
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->setAction(I)V

    .line 302
    iget-object p2, p0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 303
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 304
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->requestDisallowInterceptTouchEvent(Z)V

    .line 306
    :cond_3
    iget-boolean p1, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    if-eqz p1, :cond_4

    .line 307
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->row:Landroid/view/View;

    iget p2, p0, Lapp/hisabat/Th$Swiper;->dx:F

    iget v1, p0, Lapp/hisabat/Th$Swiper;->W:F

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    return v2

    :cond_4
    return v1

    .line 313
    :cond_5
    iget-boolean p1, p0, Lapp/hisabat/Th$Swiper;->swallow:Z

    if-eqz p1, :cond_6

    iput-boolean v1, p0, Lapp/hisabat/Th$Swiper;->swallow:Z

    return v2

    .line 314
    :cond_6
    iget-boolean p1, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    if-eqz p1, :cond_8

    .line 315
    iput-boolean v1, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    .line 316
    iget p1, p0, Lapp/hisabat/Th$Swiper;->dx:F

    iget v1, p0, Lapp/hisabat/Th$Swiper;->W:F

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v3

    cmpl-float p1, p1, v1

    if-lez p1, :cond_7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v2, :cond_7

    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->row:Landroid/view/View;

    iget p2, p0, Lapp/hisabat/Th$Swiper;->pos:I

    invoke-virtual {p0, p1, p2}, Lapp/hisabat/Th$Swiper;->open(Landroid/view/View;I)V

    goto :goto_0

    .line 317
    :cond_7
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x78

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_0
    return v2

    :cond_8
    return v1

    .line 288
    :cond_9
    iget-object p1, p0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    if-eqz p1, :cond_a

    invoke-virtual {p0, v2}, Lapp/hisabat/Th$Swiper;->close(Z)V

    iput-boolean v2, p0, Lapp/hisabat/Th$Swiper;->swallow:Z

    return v2

    .line 289
    :cond_a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lapp/hisabat/Th$Swiper;->dx0:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lapp/hisabat/Th$Swiper;->dy0:F

    iput v0, p0, Lapp/hisabat/Th$Swiper;->dx:F

    iput-boolean v1, p0, Lapp/hisabat/Th$Swiper;->drag:Z

    .line 290
    iget-object p2, p0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    iget v0, p0, Lapp/hisabat/Th$Swiper;->dx0:F

    float-to-int v0, v0

    float-to-int p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/widget/ListView;->pointToPosition(II)I

    move-result p1

    iput p1, p0, Lapp/hisabat/Th$Swiper;->pos:I

    if-ltz p1, :cond_b

    .line 291
    iget-object p2, p0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    goto :goto_1

    :cond_b
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lapp/hisabat/Th$Swiper;->row:Landroid/view/View;

    return v1
.end method

.method open(Landroid/view/View;I)V
    .locals 18

    move-object/from16 v0, p0

    .line 326
    iget-object v1, v0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    move/from16 v2, p2

    invoke-interface {v1, v2}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/hisabat/Db$Customer;

    const-wide/16 v2, 0x78

    if-nez v1, :cond_0

    .line 327
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_0
    move-object/from16 v4, p1

    .line 328
    iput-object v4, v0, Lapp/hisabat/Th$Swiper;->openRow:Landroid/view/View;

    .line 329
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    iget v6, v0, Lapp/hisabat/Th$Swiper;->W:F

    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 330
    iget-object v2, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    const v3, 0x1020002

    invoke-virtual {v2, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x2

    new-array v5, v3, [I

    new-array v3, v3, [I

    .line 332
    iget-object v6, v0, Lapp/hisabat/Th$Swiper;->lv:Landroid/widget/ListView;

    invoke-virtual {v6, v5}, Landroid/widget/ListView;->getLocationOnScreen([I)V

    .line 333
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    const/4 v6, 0x0

    aget v7, v5, v6

    aget v8, v3, v6

    sub-int/2addr v7, v8

    .line 334
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v8

    add-int/2addr v7, v8

    const/4 v8, 0x1

    aget v5, v5, v8

    aget v3, v3, v8

    sub-int/2addr v5, v3

    .line 335
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v5, v3

    .line 336
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 337
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 338
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 339
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 340
    iget v8, v0, Lapp/hisabat/Th$Swiper;->W:F

    const/high16 v9, 0x40400000    # 3.0f

    div-float/2addr v8, v9

    float-to-int v8, v8

    iget-object v10, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-static {v10, v9}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v9

    const-string v10, "\u062a\u0635\u062f\u064a\u0631 PDF"

    const-string v11, "\u0645\u0634\u0627\u0631\u0643\u0629 PDF"

    const-string v12, "\u062d\u0630\u0641"

    .line 341
    filled-new-array {v12, v10, v11}, [Ljava/lang/String;

    move-result-object v10

    const v11, -0x2131d

    const v12, -0xf08992

    .line 342
    filled-new-array {v11, v12, v12}, [I

    move-result-object v11

    const v12, -0x3dbef4

    const/4 v13, -0x1

    .line 343
    filled-new-array {v12, v13, v13}, [I

    move-result-object v12

    move v13, v6

    :goto_0
    const/4 v14, 0x3

    if-lt v13, v14, :cond_1

    .line 356
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v0, Lapp/hisabat/Th$Swiper;->W:F

    float-to-int v6, v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v1, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 357
    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 358
    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    iput-object v3, v0, Lapp/hisabat/Th$Swiper;->overlay:Landroid/view/View;

    return-void

    .line 346
    :cond_1
    iget-object v14, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    aget-object v15, v10, v13

    aget v6, v11, v13

    move-object/from16 v16, v2

    aget v2, v12, v13

    invoke-static {v14, v15, v6, v2}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v2

    const/high16 v6, 0x41400000    # 12.0f

    .line 347
    invoke-virtual {v2, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 348
    iget-object v14, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v14, v15}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v14

    iget-object v6, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-static {v6, v15}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v15, 0x0

    invoke-virtual {v2, v14, v15, v6, v15}, Landroid/widget/Button;->setPadding(IIII)V

    .line 349
    new-instance v6, Lapp/hisabat/Th$Swiper$1;

    invoke-direct {v6, v0, v13, v1}, Lapp/hisabat/Th$Swiper$1;-><init>(Lapp/hisabat/Th$Swiper;ILapp/hisabat/Db$Customer;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v14, v9, 0x2

    sub-int v14, v8, v14

    iget-object v15, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    move-object/from16 v17, v1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v15, v1}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v15

    iget-object v4, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v4, v0}, Lapp/hisabat/Th;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v15, v0

    invoke-static {v1, v15}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {v6, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x0

    .line 353
    invoke-virtual {v6, v9, v0, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 354
    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v4, p1

    move v6, v0

    move-object/from16 v2, v16

    move-object/from16 v1, v17

    move-object/from16 v0, p0

    goto :goto_0
.end method
