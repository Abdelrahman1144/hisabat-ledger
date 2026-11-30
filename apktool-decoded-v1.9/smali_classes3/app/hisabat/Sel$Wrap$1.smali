.class Lapp/hisabat/Sel$Wrap$1;
.super Landroid/database/DataSetObserver;
.source "Sel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Sel$Wrap;-><init>(Lapp/hisabat/Sel;Landroid/widget/ListAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Sel$Wrap;


# direct methods
.method constructor <init>(Lapp/hisabat/Sel$Wrap;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lapp/hisabat/Sel$Wrap$1;->this$1:Lapp/hisabat/Sel$Wrap;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 228
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap$1;->this$1:Lapp/hisabat/Sel$Wrap;

    iget-object v0, v0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    invoke-virtual {v0}, Landroid/database/DataSetObservable;->notifyChanged()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 229
    iget-object v0, p0, Lapp/hisabat/Sel$Wrap$1;->this$1:Lapp/hisabat/Sel$Wrap;

    iget-object v0, v0, Lapp/hisabat/Sel$Wrap;->obs:Landroid/database/DataSetObservable;

    invoke-virtual {v0}, Landroid/database/DataSetObservable;->notifyInvalidated()V

    return-void
.end method
