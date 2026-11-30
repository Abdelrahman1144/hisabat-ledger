.class Lapp/hisabat/Drawer$7$1;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Lapp/hisabat/Gate$Str;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Drawer$7;

.field private final synthetic val$x:Lapp/hisabat/Acc$A;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer$7;Lapp/hisabat/Acc$A;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lapp/hisabat/Drawer$7$1;->this$1:Lapp/hisabat/Drawer$7;

    iput-object p2, p0, Lapp/hisabat/Drawer$7$1;->val$x:Lapp/hisabat/Acc$A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lapp/hisabat/Drawer$7$1;->this$1:Lapp/hisabat/Drawer$7;

    invoke-static {v0}, Lapp/hisabat/Drawer$7;->access$0(Lapp/hisabat/Drawer$7;)Lapp/hisabat/Drawer;

    move-result-object v0

    iget-object v0, v0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    iget-object v1, p0, Lapp/hisabat/Drawer$7$1;->val$x:Lapp/hisabat/Acc$A;

    iget-object v1, v1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lapp/hisabat/Acc;->rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lapp/hisabat/Drawer$7$1;->this$1:Lapp/hisabat/Drawer$7;

    invoke-static {p1}, Lapp/hisabat/Drawer$7;->access$0(Lapp/hisabat/Drawer$7;)Lapp/hisabat/Drawer;

    move-result-object p1

    invoke-virtual {p1}, Lapp/hisabat/Drawer;->updateSub()V

    iget-object p1, p0, Lapp/hisabat/Drawer$7$1;->this$1:Lapp/hisabat/Drawer$7;

    invoke-static {p1}, Lapp/hisabat/Drawer$7;->access$0(Lapp/hisabat/Drawer$7;)Lapp/hisabat/Drawer;

    move-result-object p1

    invoke-virtual {p1}, Lapp/hisabat/Drawer;->fill()V

    return-void
.end method
