.class Lapp/hisabat/CustomerActivity$15;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->act(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;)V
    .locals 0

    .line 447
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$15;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 450
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$15;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-virtual {v0}, Lapp/hisabat/CustomerActivity;->m1lambda$act$13$apphisabatCustomerActivity()V

    .line 451
    return-void
.end method
