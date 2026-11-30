.class Lapp/hisabat/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->customerDialog(Lapp/hisabat/Db$Customer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$input:Landroid/widget/EditText;

.field private final synthetic val$input2:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lapp/hisabat/MainActivity$9;->this$0:Lapp/hisabat/MainActivity;

    iput-object p2, p0, Lapp/hisabat/MainActivity$9;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lapp/hisabat/MainActivity$9;->val$input2:Landroid/widget/EditText;

    iput-object p4, p0, Lapp/hisabat/MainActivity$9;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 337
    iget-object v0, p0, Lapp/hisabat/MainActivity$9;->this$0:Lapp/hisabat/MainActivity;

    iget-object v1, p0, Lapp/hisabat/MainActivity$9;->val$input:Landroid/widget/EditText;

    iget-object v2, p0, Lapp/hisabat/MainActivity$9;->val$input2:Landroid/widget/EditText;

    iget-object v3, p0, Lapp/hisabat/MainActivity$9;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2, v3, p1}, Lapp/hisabat/MainActivity;->m14lambda$customerDialog$2$apphisabatMainActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V

    .line 338
    return-void
.end method
