.class Lapp/hisabat/Th$Swiper$2;
.super Ljava/lang/Object;
.source "Th.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Th$Swiper;->act(ILapp/hisabat/Db$Customer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Th$Swiper;

.field private final synthetic val$c:Lapp/hisabat/Db$Customer;


# direct methods
.method constructor <init>(Lapp/hisabat/Th$Swiper;Lapp/hisabat/Db$Customer;)V
    .locals 0

    .line 378
    iput-object p1, p0, Lapp/hisabat/Th$Swiper$2;->this$1:Lapp/hisabat/Th$Swiper;

    iput-object p2, p0, Lapp/hisabat/Th$Swiper$2;->val$c:Lapp/hisabat/Db$Customer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 380
    iget-object v0, p0, Lapp/hisabat/Th$Swiper$2;->this$1:Lapp/hisabat/Th$Swiper;

    iget-object v0, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    iget-object v1, p0, Lapp/hisabat/Th$Swiper$2;->val$c:Lapp/hisabat/Db$Customer;

    iget-wide v1, v1, Lapp/hisabat/Db$Customer;->id:J

    invoke-virtual {v0, v1, v2}, Lapp/hisabat/Db;->deleteCustomer(J)V

    .line 382
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/Th$Swiper$2;->this$1:Lapp/hisabat/Th$Swiper;

    iget-object v0, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "reload"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 383
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 384
    iget-object v1, p0, Lapp/hisabat/Th$Swiper$2;->this$1:Lapp/hisabat/Th$Swiper;

    iget-object v1, v1, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 385
    :catchall_0
    iget-object v0, p0, Lapp/hisabat/Th$Swiper$2;->this$1:Lapp/hisabat/Th$Swiper;

    iget-object v0, v0, Lapp/hisabat/Th$Swiper;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :goto_0
    return-void
.end method
