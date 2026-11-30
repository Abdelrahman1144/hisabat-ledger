.class Lapp/hisabat/Drawer$8$1;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Lapp/hisabat/Gate$Str;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Drawer$8;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer$8;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lapp/hisabat/Drawer$8$1;->this$1:Lapp/hisabat/Drawer$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;)V
    .locals 2

    .line 198
    iget-object v0, p0, Lapp/hisabat/Drawer$8$1;->this$1:Lapp/hisabat/Drawer$8;

    invoke-static {v0}, Lapp/hisabat/Drawer$8;->access$0(Lapp/hisabat/Drawer$8;)Lapp/hisabat/Drawer;

    move-result-object v0

    iget-object v1, p0, Lapp/hisabat/Drawer$8$1;->this$1:Lapp/hisabat/Drawer$8;

    invoke-static {v1}, Lapp/hisabat/Drawer$8;->access$0(Lapp/hisabat/Drawer$8;)Lapp/hisabat/Drawer;

    move-result-object v1

    iget-object v1, v1, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    invoke-static {v1, p1}, Lapp/hisabat/Acc;->add(Landroid/content/Context;Ljava/lang/String;)Lapp/hisabat/Acc$A;

    move-result-object p1

    iget-object p1, p1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lapp/hisabat/Drawer;->switchTo(Ljava/lang/String;)V

    return-void
.end method
