.class Lapp/hisabat/Drawer$4;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->close(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Drawer;

.field private final synthetic val$r:Landroid/view/View;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;Landroid/view/View;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lapp/hisabat/Drawer$4;->this$0:Lapp/hisabat/Drawer;

    iput-object p2, p0, Lapp/hisabat/Drawer$4;->val$r:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 145
    iget-object v0, p0, Lapp/hisabat/Drawer$4;->val$r:Landroid/view/View;

    invoke-static {v0}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    return-void
.end method
