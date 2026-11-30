.class Lapp/hisabat/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->backupDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;

.field private final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lapp/hisabat/MainActivity$6;->this$0:Lapp/hisabat/MainActivity;

    iput-object p2, p0, Lapp/hisabat/MainActivity$6;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 257
    iget-object p1, p0, Lapp/hisabat/MainActivity$6;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 258
    iget-object p1, p0, Lapp/hisabat/MainActivity$6;->this$0:Lapp/hisabat/MainActivity;

    invoke-virtual {p1}, Lapp/hisabat/MainActivity;->backupNow()V

    .line 259
    return-void
.end method
