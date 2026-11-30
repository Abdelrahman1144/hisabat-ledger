.class Lapp/hisabat/Drawer$11;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->act(Landroid/view/View;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Drawer;

.field private final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;Landroid/view/View;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lapp/hisabat/Drawer$11;->this$0:Lapp/hisabat/Drawer;

    iput-object p2, p0, Lapp/hisabat/Drawer$11;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 222
    iget-object v0, p0, Lapp/hisabat/Drawer$11;->this$0:Lapp/hisabat/Drawer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lapp/hisabat/Drawer;->close(Z)V

    .line 223
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/Drawer$11;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
