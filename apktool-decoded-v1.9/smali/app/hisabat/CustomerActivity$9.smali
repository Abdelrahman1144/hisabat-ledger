.class Lapp/hisabat/CustomerActivity$9;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->m13lambda$txOptions$7$apphisabatCustomerActivity(Landroid/app/Dialog;Lapp/hisabat/Db$Tx;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$tx:Lapp/hisabat/Db$Tx;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Lapp/hisabat/Db$Tx;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$9;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$9;->val$tx:Lapp/hisabat/Db$Tx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 287
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$9;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$9;->val$tx:Lapp/hisabat/Db$Tx;

    invoke-virtual {v0, v1}, Lapp/hisabat/CustomerActivity;->m12lambda$txOptions$6$apphisabatCustomerActivity(Lapp/hisabat/Db$Tx;)V

    .line 288
    return-void
.end method
