.class Lapp/hisabat/Mv$7;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv;->dlg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Lapp/hisabat/Mv$Dlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$d:Lapp/hisabat/Mv$Dlg;


# direct methods
.method constructor <init>(Lapp/hisabat/Mv$Dlg;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lapp/hisabat/Mv$7;->val$d:Lapp/hisabat/Mv$Dlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 212
    iget-object v0, p0, Lapp/hisabat/Mv$7;->val$d:Lapp/hisabat/Mv$Dlg;

    invoke-virtual {v0}, Lapp/hisabat/Mv$Dlg;->close()V

    return-void
.end method
