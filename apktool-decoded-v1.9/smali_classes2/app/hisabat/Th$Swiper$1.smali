.class Lapp/hisabat/Th$Swiper$1;
.super Ljava/lang/Object;
.source "Th.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Th$Swiper;->open(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Th$Swiper;

.field private final synthetic val$c:Lapp/hisabat/Db$Customer;

.field private final synthetic val$k:I


# direct methods
.method constructor <init>(Lapp/hisabat/Th$Swiper;ILapp/hisabat/Db$Customer;)V
    .locals 0

    .line 349
    iput-object p1, p0, Lapp/hisabat/Th$Swiper$1;->this$1:Lapp/hisabat/Th$Swiper;

    iput p2, p0, Lapp/hisabat/Th$Swiper$1;->val$k:I

    iput-object p3, p0, Lapp/hisabat/Th$Swiper$1;->val$c:Lapp/hisabat/Db$Customer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 350
    iget-object p1, p0, Lapp/hisabat/Th$Swiper$1;->this$1:Lapp/hisabat/Th$Swiper;

    iget v0, p0, Lapp/hisabat/Th$Swiper$1;->val$k:I

    iget-object v1, p0, Lapp/hisabat/Th$Swiper$1;->val$c:Lapp/hisabat/Db$Customer;

    invoke-virtual {p1, v0, v1}, Lapp/hisabat/Th$Swiper;->act(ILapp/hisabat/Db$Customer;)V

    return-void
.end method
