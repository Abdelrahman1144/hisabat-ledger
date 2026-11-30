.class Lapp/hisabat/Mv$8;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Mv$Act;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$r:Lapp/hisabat/Mv$Act;


# direct methods
.method constructor <init>(Lapp/hisabat/Mv$Act;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lapp/hisabat/Mv$8;->val$r:Lapp/hisabat/Mv$Act;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 258
    iget-object p1, p0, Lapp/hisabat/Mv$8;->val$r:Lapp/hisabat/Mv$Act;

    invoke-interface {p1}, Lapp/hisabat/Mv$Act;->run()V

    return-void
.end method
