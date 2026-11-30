.class public Lapp/hisabat/MSel;
.super Ljava/lang/Object;
.source "MSel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/MSel$Wrap;
    }
.end annotation


# static fields
.field static cur:Lapp/hisabat/MSel;


# instance fields
.field final act:Lapp/hisabat/MainActivity;

.field bar:Landroid/widget/LinearLayout;

.field click:Landroid/widget/AdapterView$OnItemClickListener;

.field count:Landroid/widget/TextView;

.field del:Landroid/widget/TextView;

.field final ids:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field last:I

.field final lv:Landroid/widget/ListView;

.field mode:Z

.field wrap:Lapp/hisabat/MSel$Wrap;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;Landroid/widget/ListView;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lapp/hisabat/MSel;->last:I

    .line 36
    iput-object p1, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    iput-object p2, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    return-void
.end method

.method public static back(Landroid/app/Activity;)Z
    .locals 2

    .line 51
    sget-object v0, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    if-eqz v0, :cond_0

    .line 52
    iget-object v1, v0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    if-ne v1, p0, :cond_0

    iget-boolean p0, v0, Lapp/hisabat/MSel;->mode:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lapp/hisabat/MSel;->exit()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static enter(Landroid/app/Activity;)V
    .locals 3

    sget-object v0, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    if-eq v1, p0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-boolean v1, v0, Lapp/hisabat/MSel;->mode:Z

    if-nez v1, :cond_2

    const/4 v1, 0x1

    iput-boolean v1, v0, Lapp/hisabat/MSel;->mode:Z

    iget-object v1, v0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v1, v0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/4 v1, -0x1

    iput v1, v0, Lapp/hisabat/MSel;->last:I

    invoke-virtual {v0}, Lapp/hisabat/MSel;->refresh()V

    :cond_2
    return-void
.end method

.method public static install(Lapp/hisabat/MainActivity;)V
    .locals 4

    const v0, 0x1020002

    .line 40
    :try_start_0
    invoke-virtual {p0, v0}, Lapp/hisabat/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 41
    iget-object v1, p0, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 42
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout;

    if-nez v3, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    new-instance v3, Lapp/hisabat/MSel;

    invoke-direct {v3, p0, v1}, Lapp/hisabat/MSel;-><init>(Lapp/hisabat/MainActivity;Landroid/widget/ListView;)V

    .line 44
    sput-object v3, Lapp/hisabat/MSel;->cur:Lapp/hisabat/MSel;

    .line 45
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Lapp/hisabat/MSel;->setup(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method static padEnd(Landroid/view/View;I)V
    .locals 11

    .line 192
    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "getPaddingStart"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 193
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v3, "getPaddingEnd"

    new-array v4, v2, [Ljava/lang/Class;

    .line 194
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "setPaddingRelative"

    const/4 v5, 0x4

    new-array v6, v5, [Ljava/lang/Class;

    .line 195
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v7, v6, v9

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v7, v6, v10

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v8

    add-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v9

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v10

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 197
    :catchall_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    add-int/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->setPadding(IIII)V

    :goto_0
    return-void
.end method


# virtual methods
.method add(I)V
    .locals 4

    .line 139
    invoke-virtual {p0, p1}, Lapp/hisabat/MSel;->idAt(I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    iget-object p1, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method confirmDelete()V
    .locals 5

    .line 171
    iget-object v0, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 173
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0639\u0645\u064a\u0644 \u0628\u0643\u0644 \u0645\u0639\u0627\u0645\u0644\u0627\u062a\u0647\u0645 \u0646\u0647\u0627\u0626\u064a\u0627\u064b \u0648\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u062a\u0631\u0627\u062c\u0639."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 174
    iget-object v2, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    new-instance v3, Lapp/hisabat/MSel$7;

    invoke-direct {v3, p0, v0}, Lapp/hisabat/MSel$7;-><init>(Lapp/hisabat/MSel;I)V

    const-string v0, "\u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    const-string v4, "\u062d\u0630\u0641"

    invoke-static {v2, v0, v1, v4, v3}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    return-void
.end method

.method doDelete(I)V
    .locals 4

    .line 181
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-static {v0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    .line 182
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lapp/hisabat/Db;->deleteCustomer(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 185
    :catchall_0
    :goto_1
    invoke-virtual {p0}, Lapp/hisabat/MSel;->exit()V

    .line 186
    :try_start_1
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-virtual {v0}, Lapp/hisabat/MainActivity;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 187
    :catchall_1
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0645 \u062d\u0630\u0641 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0639\u0645\u064a\u0644"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method dp(F)I
    .locals 1

    .line 56
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-virtual {v0}, Lapp/hisabat/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method exit()V
    .locals 2

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lapp/hisabat/MSel;->mode:Z

    .line 158
    iget-object v0, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, -0x1

    .line 159
    iput v0, p0, Lapp/hisabat/MSel;->last:I

    .line 160
    iget-object v0, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lapp/hisabat/MSel;->wrap:Lapp/hisabat/MSel$Wrap;

    invoke-virtual {v0}, Lapp/hisabat/MSel$Wrap;->changed()V

    return-void
.end method

.method idAt(I)J
    .locals 2

    .line 134
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    iget-object v0, v0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 135
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Customer;

    iget-wide v0, p1, Lapp/hisabat/Db$Customer;->id:J

    return-wide v0

    :cond_1
    :goto_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method refresh()V
    .locals 3

    .line 165
    iget-object v0, p0, Lapp/hisabat/MSel;->count:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u0645\u062d\u062f\u062f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v0, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062d\u0630\u0641 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v0, p0, Lapp/hisabat/MSel;->wrap:Lapp/hisabat/MSel$Wrap;

    invoke-virtual {v0}, Lapp/hisabat/MSel$Wrap;->changed()V

    return-void
.end method

.method selectAll()V
    .locals 3

    .line 151
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    iget-object v0, v0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 152
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v1}, Lapp/hisabat/MSel;->add(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 153
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lapp/hisabat/MSel;->refresh()V

    return-void
.end method

.method setup(Landroid/widget/LinearLayout;)V
    .locals 14

    .line 66
    iget-object v0, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    .line 67
    iget-object v1, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v1

    iput-object v1, p0, Lapp/hisabat/MSel;->click:Landroid/widget/AdapterView$OnItemClickListener;

    .line 68
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 69
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 71
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const v3, -0xf08992

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 72
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v6

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v7

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v8

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-string v1, "\u2715  \u0625\u0644\u063a\u0627\u0621"

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v6, 0x1

    .line 74
    invoke-virtual {p0, v1, v5, v6}, Lapp/hisabat/MSel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    .line 75
    new-instance v7, Lapp/hisabat/MSel$1;

    invoke-direct {v7, p0}, Lapp/hisabat/MSel$1;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v7, ""

    const/high16 v8, 0x41700000    # 15.0f

    .line 76
    invoke-virtual {p0, v7, v8, v6}, Lapp/hisabat/MSel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lapp/hisabat/MSel;->count:Landroid/widget/TextView;

    const-string v7, "\u062a\u062d\u062f\u064a\u062f \u0627\u0644\u0643\u0644"

    const/high16 v8, 0x41400000    # 12.0f

    .line 77
    invoke-virtual {p0, v7, v8, v2}, Lapp/hisabat/MSel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v7

    .line 78
    new-instance v8, Lapp/hisabat/MSel$2;

    invoke-direct {v8, p0}, Lapp/hisabat/MSel$2;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v8, "\u062d\u0630\u0641"

    .line 79
    invoke-virtual {p0, v8, v5, v6}, Lapp/hisabat/MSel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    .line 80
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0x3dbef4

    .line 81
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v9, 0x41900000    # 18.0f

    .line 82
    invoke-virtual {p0, v9}, Lapp/hisabat/MSel;->dp(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 83
    iget-object v10, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    iget-object v8, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Lapp/hisabat/MSel;->dp(F)I

    move-result v10

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v11

    invoke-virtual {p0, v5}, Lapp/hisabat/MSel;->dp(F)I

    move-result v12

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v13

    invoke-virtual {v8, v10, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 85
    iget-object v8, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    new-instance v10, Lapp/hisabat/MSel$3;

    invoke-direct {v10, p0}, Lapp/hisabat/MSel$3;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v8, "\u0646\u0642\u0644/\u0646\u0633\u062e"

    .line 86
    invoke-virtual {p0, v8, v5, v6}, Lapp/hisabat/MSel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v6

    .line 87
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v8, -0x1

    .line 89
    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 90
    invoke-virtual {p0, v9}, Lapp/hisabat/MSel;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v3, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 91
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 92
    invoke-virtual {p0, v5}, Lapp/hisabat/MSel;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v9

    invoke-virtual {p0, v5}, Lapp/hisabat/MSel;->dp(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/hisabat/MSel;->dp(F)I

    move-result v4

    invoke-virtual {v6, v3, v9, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 93
    new-instance v3, Lapp/hisabat/MSel$4;

    invoke-direct {v3, p0}, Lapp/hisabat/MSel$4;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v3, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 102
    iget-object v3, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/hisabat/MSel;->count:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 105
    invoke-virtual {p0, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v4

    invoke-virtual {v1, v4, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 106
    iget-object v4, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 108
    invoke-virtual {p0, v3}, Lapp/hisabat/MSel;->dp(F)I

    move-result v3

    invoke-virtual {v1, v3, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 109
    iget-object v3, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/hisabat/MSel;->del:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    iget-object v1, p0, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance p1, Lapp/hisabat/MSel$Wrap;

    invoke-direct {p1, p0, v0}, Lapp/hisabat/MSel$Wrap;-><init>(Lapp/hisabat/MSel;Landroid/widget/ListAdapter;)V

    iput-object p1, p0, Lapp/hisabat/MSel;->wrap:Lapp/hisabat/MSel$Wrap;

    .line 112
    iget-object v0, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 113
    iget-object p1, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    new-instance v0, Lapp/hisabat/MSel$5;

    invoke-direct {v0, p0}, Lapp/hisabat/MSel$5;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 119
    iget-object p1, p0, Lapp/hisabat/MSel;->lv:Landroid/widget/ListView;

    new-instance v0, Lapp/hisabat/MSel$6;

    invoke-direct {v0, p0}, Lapp/hisabat/MSel$6;-><init>(Lapp/hisabat/MSel;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method toggle(I)V
    .locals 4

    .line 142
    invoke-virtual {p0, p1}, Lapp/hisabat/MSel;->idAt(I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 145
    :goto_0
    iput p1, p0, Lapp/hisabat/MSel;->last:I

    .line 146
    iget-object p1, p0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lapp/hisabat/MSel;->exit()V

    return-void

    .line 147
    :cond_2
    invoke-virtual {p0}, Lapp/hisabat/MSel;->refresh()V

    return-void
.end method

.method tv(Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 2

    .line 59
    iget-object v0, p0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    const/4 v1, -0x1

    invoke-static {v0, p1, p2, v1, p3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    .line 60
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 61
    invoke-virtual {p0, p2}, Lapp/hisabat/MSel;->dp(F)I

    move-result p3

    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lapp/hisabat/MSel;->dp(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lapp/hisabat/MSel;->dp(F)I

    move-result p2

    invoke-virtual {p0, v0}, Lapp/hisabat/MSel;->dp(F)I

    move-result v0

    invoke-virtual {p1, p3, v1, p2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method
