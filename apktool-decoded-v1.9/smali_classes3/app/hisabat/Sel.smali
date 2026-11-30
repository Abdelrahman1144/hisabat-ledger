.class public Lapp/hisabat/Sel;
.super Ljava/lang/Object;
.source "Sel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Sel$Wrap;
    }
.end annotation


# static fields
.field static final TEAL:I = -0xf08992

.field static cur:Lapp/hisabat/Sel;


# instance fields
.field final act:Lapp/hisabat/CustomerActivity;

.field anchor:I

.field bar:Landroid/widget/LinearLayout;

.field count:Landroid/widget/TextView;

.field delBtn:Landroid/widget/TextView;

.field final ids:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final list:Landroid/widget/ListView;

.field mode:Z


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/widget/ListView;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lapp/hisabat/Sel;->mode:Z

    const/4 v0, -0x1

    .line 32
    iput v0, p0, Lapp/hisabat/Sel;->anchor:I

    .line 37
    iput-object p1, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    return-void
.end method

.method public static back(Landroid/app/Activity;)Z
    .locals 2

    .line 65
    sget-object v0, Lapp/hisabat/Sel;->cur:Lapp/hisabat/Sel;

    if-eqz v0, :cond_0

    .line 66
    iget-object v1, v0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    if-ne v1, p0, :cond_0

    iget-boolean p0, v0, Lapp/hisabat/Sel;->mode:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lapp/hisabat/Sel;->exit()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static find(Landroid/view/View;)Landroid/widget/ListView;
    .locals 2

    .line 53
    instance-of v0, p0, Landroid/widget/ListView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ListView;

    return-object p0

    .line 54
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 55
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 56
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_1

    .line 57
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/hisabat/Sel;->find(Landroid/view/View;)Landroid/widget/ListView;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static install(Lapp/hisabat/CustomerActivity;)V
    .locals 4

    const v0, 0x1020002

    .line 43
    :try_start_0
    invoke-virtual {p0, v0}, Lapp/hisabat/CustomerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 44
    invoke-static {v0}, Lapp/hisabat/Sel;->find(Landroid/view/View;)Landroid/widget/ListView;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 45
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout;

    if-nez v3, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    new-instance v3, Lapp/hisabat/Sel;

    invoke-direct {v3, p0, v1}, Lapp/hisabat/Sel;-><init>(Lapp/hisabat/CustomerActivity;Landroid/widget/ListView;)V

    .line 47
    sput-object v3, Lapp/hisabat/Sel;->cur:Lapp/hisabat/Sel;

    .line 48
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Lapp/hisabat/Sel;->setup(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method add(I)V
    .locals 4

    .line 159
    invoke-virtual {p0, p1}, Lapp/hisabat/Sel;->idAt(I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    .line 160
    iget-object p1, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method confirmDelete()V
    .locals 5

    .line 200
    iget-object v0, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 202
    :cond_0
    iget-object v1, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0645\u0639\u0627\u0645\u0644\u0629 \u0646\u0647\u0627\u0626\u064a\u0627\u064b \u0648\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u062a\u0631\u0627\u062c\u0639."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 204
    new-instance v3, Lapp/hisabat/Sel$6;

    invoke-direct {v3, p0, v0}, Lapp/hisabat/Sel$6;-><init>(Lapp/hisabat/Sel;I)V

    const-string v0, "\u062d\u0630\u0641 \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    const-string v4, "\u062d\u0630\u0641"

    .line 202
    invoke-static {v1, v0, v2, v4, v3}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    return-void
.end method

.method doDelete(I)V
    .locals 6

    .line 210
    iget-object v0, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-static {v0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Long;

    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Long;

    move v3, v2

    .line 212
    :goto_0
    array-length v4, v1

    if-lt v3, v4, :cond_0

    .line 213
    iput-boolean v2, p0, Lapp/hisabat/Sel;->mode:Z

    .line 214
    iget-object v0, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, -0x1

    .line 215
    iput v0, p0, Lapp/hisabat/Sel;->anchor:I

    .line 216
    iget-object v0, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 217
    iget-object v0, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-virtual {v0}, Lapp/hisabat/CustomerActivity;->reload()V

    .line 218
    iget-object v0, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u062a\u0645 \u062d\u0630\u0641 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0645\u0639\u0627\u0645\u0644\u0629"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 212
    :cond_0
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lapp/hisabat/Db;->deleteTx(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method dp(F)I
    .locals 1

    .line 70
    iget-object v0, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-static {v0, p1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method exit()V
    .locals 2

    const/4 v0, 0x0

    .line 181
    iput-boolean v0, p0, Lapp/hisabat/Sel;->mode:Z

    .line 182
    iget-object v0, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, -0x1

    .line 183
    iput v0, p0, Lapp/hisabat/Sel;->anchor:I

    .line 184
    iget-object v0, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 185
    invoke-virtual {p0}, Lapp/hisabat/Sel;->notifyList()V

    return-void
.end method

.method idAt(I)J
    .locals 2

    .line 153
    invoke-virtual {p0}, Lapp/hisabat/Sel;->txs()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 154
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Tx;

    iget-wide v0, p1, Lapp/hisabat/Db$Tx;->id:J

    return-wide v0

    :cond_1
    :goto_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method notifyList()V
    .locals 2

    .line 195
    iget-object v0, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    .line 196
    instance-of v1, v0, Lapp/hisabat/Sel$Wrap;

    if-eqz v1, :cond_0

    check-cast v0, Lapp/hisabat/Sel$Wrap;

    invoke-virtual {v0}, Lapp/hisabat/Sel$Wrap;->changed()V

    :cond_0
    return-void
.end method

.method refresh()V
    .locals 3

    .line 189
    iget-object v0, p0, Lapp/hisabat/Sel;->count:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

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

    .line 190
    iget-object v0, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062d\u0630\u0641 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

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

    .line 191
    invoke-virtual {p0}, Lapp/hisabat/Sel;->notifyList()V

    return-void
.end method

.method selectAll()V
    .locals 3

    .line 173
    invoke-virtual {p0}, Lapp/hisabat/Sel;->txs()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 175
    :cond_0
    iget-object v1, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/4 v1, 0x0

    .line 176
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 177
    invoke-virtual {p0}, Lapp/hisabat/Sel;->refresh()V

    return-void

    .line 176
    :cond_1
    invoke-virtual {p0, v1}, Lapp/hisabat/Sel;->add(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method setup(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 83
    iget-object v0, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v1

    .line 86
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    .line 87
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 89
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const v4, -0xf08992

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 90
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v6

    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v7

    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v4

    invoke-virtual {v2, v5, v6, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 91
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-string v2, "\u2715  \u0625\u0644\u063a\u0627\u0621"

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v5, 0x1

    .line 93
    invoke-virtual {p0, v2, v4, v5}, Lapp/hisabat/Sel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v6, 0x41400000    # 12.0f

    .line 94
    invoke-virtual {p0, v6}, Lapp/hisabat/Sel;->dp(F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v9

    invoke-virtual {p0, v6}, Lapp/hisabat/Sel;->dp(F)I

    move-result v10

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v11

    invoke-virtual {v2, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 95
    new-instance v7, Lapp/hisabat/Sel$1;

    invoke-direct {v7, p0}, Lapp/hisabat/Sel$1;-><init>(Lapp/hisabat/Sel;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v7, ""

    const/high16 v9, 0x41700000    # 15.0f

    .line 98
    invoke-virtual {p0, v7, v9, v5}, Lapp/hisabat/Sel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lapp/hisabat/Sel;->count:Landroid/widget/TextView;

    const-string v7, "\u062a\u062d\u062f\u064a\u062f \u0627\u0644\u0643\u0644"

    .line 99
    invoke-virtual {p0, v7, v4, v5}, Lapp/hisabat/Sel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v7

    .line 100
    invoke-virtual {p0, v6}, Lapp/hisabat/Sel;->dp(F)I

    move-result v9

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v10

    invoke-virtual {p0, v6}, Lapp/hisabat/Sel;->dp(F)I

    move-result v6

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v11

    invoke-virtual {v7, v9, v10, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 101
    new-instance v6, Lapp/hisabat/Sel$2;

    invoke-direct {v6, p0}, Lapp/hisabat/Sel$2;-><init>(Lapp/hisabat/Sel;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v6, "\u062d\u0630\u0641"

    .line 104
    invoke-virtual {p0, v6, v4, v5}, Lapp/hisabat/Sel;->tv(Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    .line 105
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0x3dbef4

    .line 106
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 107
    invoke-virtual {p0, v5}, Lapp/hisabat/Sel;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 108
    iget-object v6, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    iget-object v4, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Lapp/hisabat/Sel;->dp(F)I

    move-result v6

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v9

    invoke-virtual {p0, v5}, Lapp/hisabat/Sel;->dp(F)I

    move-result v5

    invoke-virtual {p0, v8}, Lapp/hisabat/Sel;->dp(F)I

    move-result v8

    invoke-virtual {v4, v6, v9, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    iget-object v4, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    new-instance v5, Lapp/hisabat/Sel$3;

    invoke-direct {v5, p0}, Lapp/hisabat/Sel$3;-><init>(Lapp/hisabat/Sel;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v4, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/hisabat/Sel;->count:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 118
    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/hisabat/Sel;->dp(F)I

    move-result v4

    invoke-virtual {v2, v5, v3, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 119
    iget-object v4, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lapp/hisabat/Sel;->delBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    iget-object v2, p0, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 122
    iget-object p1, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    new-instance v2, Lapp/hisabat/Sel$Wrap;

    invoke-direct {v2, p0, v0}, Lapp/hisabat/Sel$Wrap;-><init>(Lapp/hisabat/Sel;Landroid/widget/ListAdapter;)V

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 123
    iget-object p1, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    new-instance v0, Lapp/hisabat/Sel$4;

    invoke-direct {v0, p0, v1}, Lapp/hisabat/Sel$4;-><init>(Lapp/hisabat/Sel;Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 129
    iget-object p1, p0, Lapp/hisabat/Sel;->list:Landroid/widget/ListView;

    new-instance v0, Lapp/hisabat/Sel$5;

    invoke-direct {v0, p0}, Lapp/hisabat/Sel$5;-><init>(Lapp/hisabat/Sel;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method toggle(I)V
    .locals 4

    .line 164
    invoke-virtual {p0, p1}, Lapp/hisabat/Sel;->idAt(I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    return-void

    .line 166
    :cond_0
    iget-object v2, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 167
    :goto_0
    iput p1, p0, Lapp/hisabat/Sel;->anchor:I

    .line 168
    iget-object p1, p0, Lapp/hisabat/Sel;->ids:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lapp/hisabat/Sel;->exit()V

    return-void

    .line 169
    :cond_2
    invoke-virtual {p0}, Lapp/hisabat/Sel;->refresh()V

    return-void
.end method

.method tv(Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 2

    .line 73
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    .line 76
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 77
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p3, :cond_0

    .line 78
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object v0
.end method

.method txs()Ljava/util/List;
    .locals 1

    .line 150
    iget-object v0, p0, Lapp/hisabat/Sel;->act:Lapp/hisabat/CustomerActivity;

    iget-object v0, v0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    return-object v0
.end method
