.class Lapp/hisabat/MSel$Wrap$1;
.super Landroid/database/DataSetObserver;
.source "MSel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MSel$Wrap;-><init>(Lapp/hisabat/MSel;Landroid/widget/ListAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/MSel$Wrap;


# direct methods
.method constructor <init>(Lapp/hisabat/MSel$Wrap;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lapp/hisabat/MSel$Wrap$1;->this$1:Lapp/hisabat/MSel$Wrap;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 208
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap$1;->this$1:Lapp/hisabat/MSel$Wrap;

    invoke-virtual {v0}, Lapp/hisabat/MSel$Wrap;->changed()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 209
    iget-object v0, p0, Lapp/hisabat/MSel$Wrap$1;->this$1:Lapp/hisabat/MSel$Wrap;

    invoke-virtual {v0}, Lapp/hisabat/MSel$Wrap;->changed()V

    return-void
.end method
