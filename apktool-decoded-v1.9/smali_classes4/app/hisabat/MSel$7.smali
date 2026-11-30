.class Lapp/hisabat/MSel$7;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MSel;->confirmDelete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MSel;

.field private final synthetic val$n:I


# direct methods
.method constructor <init>(Lapp/hisabat/MSel;I)V
    .locals 0

    .line 174
    iput-object p1, p0, Lapp/hisabat/MSel$7;->this$0:Lapp/hisabat/MSel;

    iput p2, p0, Lapp/hisabat/MSel$7;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 175
    iget-object v0, p0, Lapp/hisabat/MSel$7;->this$0:Lapp/hisabat/MSel;

    iget v1, p0, Lapp/hisabat/MSel$7;->val$n:I

    invoke-virtual {v0, v1}, Lapp/hisabat/MSel;->doDelete(I)V

    return-void
.end method
