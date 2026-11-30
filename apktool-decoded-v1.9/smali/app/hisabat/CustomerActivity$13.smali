.class Lapp/hisabat/CustomerActivity$13;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->menu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$dialogArr:[Landroid/app/Dialog;

.field private final synthetic val$i:I


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;[Landroid/app/Dialog;I)V
    .locals 0

    .line 378
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$13;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$13;->val$dialogArr:[Landroid/app/Dialog;

    iput p3, p0, Lapp/hisabat/CustomerActivity$13;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 381
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$13;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$13;->val$dialogArr:[Landroid/app/Dialog;

    iget v2, p0, Lapp/hisabat/CustomerActivity$13;->val$i:I

    invoke-virtual {v0, v1, v2, p1}, Lapp/hisabat/CustomerActivity;->m2lambda$menu$11$apphisabatCustomerActivity([Landroid/app/Dialog;ILandroid/view/View;)V

    .line 382
    return-void
.end method
