.class Lapp/hisabat/Ui$1;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$yes:Lapp/hisabat/Ui$Yes;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Lapp/hisabat/Ui$Yes;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lapp/hisabat/Ui$1;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lapp/hisabat/Ui$1;->val$yes:Lapp/hisabat/Ui$Yes;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 190
    iget-object v0, p0, Lapp/hisabat/Ui$1;->val$dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lapp/hisabat/Ui$1;->val$yes:Lapp/hisabat/Ui$Yes;

    invoke-static {v0, v1, p1}, Lapp/hisabat/Ui;->lambda$confirm$0(Landroid/app/Dialog;Lapp/hisabat/Ui$Yes;Landroid/view/View;)V

    .line 191
    return-void
.end method
