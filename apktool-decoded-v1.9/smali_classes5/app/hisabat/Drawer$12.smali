.class Lapp/hisabat/Drawer$12;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->toggleLock()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Drawer;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lapp/hisabat/Drawer$12;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 238
    iget-object v0, p0, Lapp/hisabat/Drawer$12;->this$0:Lapp/hisabat/Drawer;

    iget-object v0, v0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/hisabat/Acc;->setLock(Landroid/content/Context;Z)V

    sput-boolean v1, Lapp/hisabat/Gate;->locked:Z

    iget-object v0, p0, Lapp/hisabat/Drawer$12;->this$0:Lapp/hisabat/Drawer;

    invoke-virtual {v0}, Lapp/hisabat/Drawer;->fill()V

    return-void
.end method
