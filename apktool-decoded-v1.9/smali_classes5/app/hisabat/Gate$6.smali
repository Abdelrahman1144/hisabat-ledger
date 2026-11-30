.class Lapp/hisabat/Gate$6;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Gate;->showChooser(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$x:Lapp/hisabat/Acc$A;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lapp/hisabat/Acc$A;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lapp/hisabat/Gate$6;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lapp/hisabat/Gate$6;->val$x:Lapp/hisabat/Acc$A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 272
    iget-object p1, p0, Lapp/hisabat/Gate$6;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lapp/hisabat/Gate$6;->val$x:Lapp/hisabat/Acc$A;

    iget-object v0, v0, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-static {p1, v0}, Lapp/hisabat/Gate;->choose(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
