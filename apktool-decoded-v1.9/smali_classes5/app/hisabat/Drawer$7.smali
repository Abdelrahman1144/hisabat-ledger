.class Lapp/hisabat/Drawer$7;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 185
    iput-object p1, p0, Lapp/hisabat/Drawer$7;->this$0:Lapp/hisabat/Drawer;

    iput-object p2, p0, Lapp/hisabat/Drawer$7;->val$x:Lapp/hisabat/Acc$A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lapp/hisabat/Drawer$7;)Lapp/hisabat/Drawer;
    .locals 0

    .line 185
    iget-object p0, p0, Lapp/hisabat/Drawer$7;->this$0:Lapp/hisabat/Drawer;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 187
    iget-object p1, p0, Lapp/hisabat/Drawer$7;->this$0:Lapp/hisabat/Drawer;

    iget-object p1, p1, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    iget-object v0, p0, Lapp/hisabat/Drawer$7;->val$x:Lapp/hisabat/Acc$A;

    iget-object v0, v0, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    new-instance v1, Lapp/hisabat/Drawer$7$1;

    iget-object v2, p0, Lapp/hisabat/Drawer$7;->val$x:Lapp/hisabat/Acc$A;

    invoke-direct {v1, p0, v2}, Lapp/hisabat/Drawer$7$1;-><init>(Lapp/hisabat/Drawer$7;Lapp/hisabat/Acc$A;)V

    const-string v2, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0633\u0645 \u0627\u0644\u062d\u0633\u0627\u0628"

    invoke-static {p1, v2, v0, v1}, Lapp/hisabat/Gate;->nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V

    return-void
.end method
