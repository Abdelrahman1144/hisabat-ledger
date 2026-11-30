.class Lapp/hisabat/MSel$2;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MSel;->setup(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MSel;


# direct methods
.method constructor <init>(Lapp/hisabat/MSel;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lapp/hisabat/MSel$2;->this$0:Lapp/hisabat/MSel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 78
    iget-object p1, p0, Lapp/hisabat/MSel$2;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1}, Lapp/hisabat/MSel;->selectAll()V

    return-void
.end method
