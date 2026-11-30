.class Lapp/hisabat/Sel$6;
.super Ljava/lang/Object;
.source "Sel.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Sel;->confirmDelete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Sel;

.field private final synthetic val$n:I


# direct methods
.method constructor <init>(Lapp/hisabat/Sel;I)V
    .locals 0

    .line 204
    iput-object p1, p0, Lapp/hisabat/Sel$6;->this$0:Lapp/hisabat/Sel;

    iput p2, p0, Lapp/hisabat/Sel$6;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 205
    iget-object v0, p0, Lapp/hisabat/Sel$6;->this$0:Lapp/hisabat/Sel;

    iget v1, p0, Lapp/hisabat/Sel$6;->val$n:I

    invoke-virtual {v0, v1}, Lapp/hisabat/Sel;->doDelete(I)V

    return-void
.end method
