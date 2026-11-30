.class Lapp/hisabat/Backup$1;
.super Ljava/lang/Object;
.source "Backup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lapp/hisabat/Backup$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 91
    sget-object v0, Lapp/hisabat/Backup;->PENDING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 93
    :try_start_0
    sget-object v0, Lapp/hisabat/Backup;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :try_start_1
    iget-object v1, p0, Lapp/hisabat/Backup$1;->val$c:Landroid/content/Context;

    invoke-static {v1}, Lapp/hisabat/Backup;->autoFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 95
    iget-object v2, p0, Lapp/hisabat/Backup$1;->val$c:Landroid/content/Context;

    invoke-static {v2}, Lapp/hisabat/Backup;->toJson(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 97
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lapp/hisabat/Backup$1;->val$c:Landroid/content/Context;

    invoke-static {v4}, Lapp/hisabat/Backup;->autoDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    const-string v5, "hisabat-auto-prev.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 99
    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 101
    :cond_0
    invoke-static {v1, v2}, Lapp/hisabat/Backup;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    iget-object v3, p0, Lapp/hisabat/Backup$1;->val$c:Landroid/content/Context;

    invoke-static {v3, v2}, Lapp/hisabat/Rb;->auto(Landroid/content/Context;Ljava/lang/String;)V

    .line 93
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 103
    :catch_0
    move-exception v0

    .line 106
    :goto_0
    return-void
.end method
