.class Lapp/hisabat/Drawer$14;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->fill()V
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

    iput-object p1, p0, Lapp/hisabat/Drawer$14;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/hisabat/Drawer$14;->this$0:Lapp/hisabat/Drawer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lapp/hisabat/Drawer;->close(Z)V

    sput-boolean v1, Lapp/hisabat/Gate;->chosen:Z

    iget-object v0, p0, Lapp/hisabat/Drawer$14;->this$0:Lapp/hisabat/Drawer;

    iget-object v0, v0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Gate;->showChooser(Landroid/app/Activity;)V

    return-void
.end method
