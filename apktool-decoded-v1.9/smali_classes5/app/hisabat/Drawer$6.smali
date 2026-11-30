.class Lapp/hisabat/Drawer$6;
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

.field private final synthetic val$x:Lapp/hisabat/Acc$A;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;Lapp/hisabat/Acc$A;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lapp/hisabat/Drawer$6;->this$0:Lapp/hisabat/Drawer;

    iput-object p2, p0, Lapp/hisabat/Drawer$6;->val$x:Lapp/hisabat/Acc$A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 181
    iget-object v0, p0, Lapp/hisabat/Drawer$6;->this$0:Lapp/hisabat/Drawer;

    iget-object v1, p0, Lapp/hisabat/Drawer$6;->val$x:Lapp/hisabat/Acc$A;

    iget-object v1, v1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/hisabat/Drawer;->switchTo(Ljava/lang/String;)V

    return-void
.end method
