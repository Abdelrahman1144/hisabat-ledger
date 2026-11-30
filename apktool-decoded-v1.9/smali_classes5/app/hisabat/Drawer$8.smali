.class Lapp/hisabat/Drawer$8;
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

    .line 195
    iput-object p1, p0, Lapp/hisabat/Drawer$8;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lapp/hisabat/Drawer$8;)Lapp/hisabat/Drawer;
    .locals 0

    .line 195
    iget-object p0, p0, Lapp/hisabat/Drawer$8;->this$0:Lapp/hisabat/Drawer;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 197
    iget-object v0, p0, Lapp/hisabat/Drawer$8;->this$0:Lapp/hisabat/Drawer;

    iget-object v0, v0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    new-instance v1, Lapp/hisabat/Drawer$8$1;

    invoke-direct {v1, p0}, Lapp/hisabat/Drawer$8$1;-><init>(Lapp/hisabat/Drawer$8;)V

    const-string v2, "\u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    const-string v3, ""

    invoke-static {v0, v2, v3, v1}, Lapp/hisabat/Gate;->nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V

    return-void
.end method
