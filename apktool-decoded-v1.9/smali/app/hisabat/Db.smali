.class public Lapp/hisabat/Db;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "Db.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Db$Customer;,
        Lapp/hisabat/Db$Tx;
    }
.end annotation


# static fields
.field public static final GAVE:I = 0x1

.field public static final TOOK:I = 0x2

.field private static inst:Lapp/hisabat/Db;


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 51
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1}, Lapp/hisabat/Acc;->dbName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 52
    iput-object p1, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    .line 53
    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lapp/hisabat/Db;
    .locals 3

    const-class v0, Lapp/hisabat/Db;

    monitor-enter v0

    .line 41
    :try_start_0
    const-class v1, Lapp/hisabat/Db;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 42
    :try_start_1
    sget-object v2, Lapp/hisabat/Db;->inst:Lapp/hisabat/Db;

    if-nez v2, :cond_0

    .line 43
    new-instance v2, Lapp/hisabat/Db;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lapp/hisabat/Db;-><init>(Landroid/content/Context;)V

    sput-object v2, Lapp/hisabat/Db;->inst:Lapp/hisabat/Db;

    .line 45
    :cond_0
    sget-object p0, Lapp/hisabat/Db;->inst:Lapp/hisabat/Db;

    .line 41
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    monitor-exit v0

    return-object p0

    .line 41
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0

    .line 40
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static synchronized reset()V
    .locals 2

    sget-object v0, Lapp/hisabat/Db;->inst:Lapp/hisabat/Db;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    const/4 v1, 0x0

    sput-object v1, Lapp/hisabat/Db;->inst:Lapp/hisabat/Db;

    :cond_0
    return-void
.end method


# virtual methods
.method public addCustomer(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    .line 95
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 96
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string p1, "phone"

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "created"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 99
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string p2, "customers"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    .line 100
    iget-object v0, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    .line 101
    return-wide p1
.end method

.method public customer(J)Lapp/hisabat/Db$Customer;
    .locals 5

    .line 86
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/hisabat/Db;->customers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 91
    return-object v0

    .line 86
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/hisabat/Db$Customer;

    .line 87
    iget-wide v3, v2, Lapp/hisabat/Db$Customer;->id:J

    cmp-long v3, v3, p1

    if-nez v3, :cond_0

    .line 88
    return-object v2
.end method

.method public customers(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Customer;",
            ">;"
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-virtual {p0}, Lapp/hisabat/Db;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT c.id,c.name,c.phone,COALESCE(SUM(CASE t.type WHEN 1 THEN t.amount WHEN 2 THEN -t.amount END),0),COALESCE(MAX(t.ts),c.created),COUNT(t.id) FROM customers c LEFT JOIN tx t ON t.customer_id=c.id GROUP BY c.id ORDER BY MAX(t.ts) DESC, c.created DESC"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 69
    nop

    :cond_0
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 81
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 82
    return-object v0

    .line 70
    :cond_1
    new-instance v2, Lapp/hisabat/Db$Customer;

    invoke-direct {v2}, Lapp/hisabat/Db$Customer;-><init>()V

    .line 71
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lapp/hisabat/Db$Customer;->id:J

    .line 72
    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    .line 73
    const/4 v3, 0x2

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    .line 74
    const/4 v3, 0x3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lapp/hisabat/Db$Customer;->balance:J

    .line 75
    const/4 v3, 0x4

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lapp/hisabat/Db$Customer;->lastTs:J

    .line 76
    const/4 v3, 0x5

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, v2, Lapp/hisabat/Db$Customer;->count:I

    .line 77
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, v2, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, v2, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v2, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 78
    :cond_2
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public deleteCustomer(J)V
    .locals 6

    .line 113
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 114
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "tx"

    const-string v5, "customer_id=?"

    invoke-virtual {v0, v3, v5, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 115
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v4

    const-string p1, "customers"

    const-string p2, "id=?"

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 116
    iget-object p1, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    .line 117
    return-void
.end method

.method public deleteTx(J)V
    .locals 3

    .line 159
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "tx"

    const-string p2, "id=?"

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 160
    iget-object p1, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    .line 161
    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 57
    const-string v0, "CREATE TABLE customers(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, phone TEXT, created INTEGER)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 58
    const-string v0, "CREATE TABLE tx(id INTEGER PRIMARY KEY AUTOINCREMENT, customer_id INTEGER NOT NULL, type INTEGER NOT NULL, amount INTEGER NOT NULL, note TEXT, ts INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 59
    const-string v0, "CREATE INDEX tx_c ON tx(customer_id)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 60
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 64
    return-void
.end method

.method public saveTx(JJIJLjava/lang/String;J)V
    .locals 2

    .line 144
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 145
    const-string v1, "customer_id"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 146
    const-string p3, "type"

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 147
    const-string p3, "amount"

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 148
    const-string p3, "note"

    invoke-virtual {v0, p3, p8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    const-string p3, "ts"

    invoke-static {p9, p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 150
    const-wide/16 p3, 0x0

    cmp-long p3, p1, p3

    const-string p4, "tx"

    if-eqz p3, :cond_0

    .line 151
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    const/4 p5, 0x1

    new-array p5, p5, [Ljava/lang/String;

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p6, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, p5, p2

    const-string p1, "id=?"

    invoke-virtual {p3, p4, v0, p1, p5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 152
    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p4, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 155
    :goto_0
    iget-object p1, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    .line 156
    return-void
.end method

.method public txs(J)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Tx;",
            ">;"
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    invoke-virtual {p0}, Lapp/hisabat/Db;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "SELECT id,type,amount,note,ts FROM tx WHERE customer_id=? ORDER BY ts ASC,id ASC"

    invoke-virtual {v1, v4, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 122
    nop

    .line 123
    const-wide/16 v3, 0x0

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 135
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 136
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 137
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    :goto_1
    if-gez p1, :cond_0

    .line 140
    return-object v6

    .line 138
    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/hisabat/Db$Tx;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 124
    :cond_1
    new-instance v6, Lapp/hisabat/Db$Tx;

    invoke-direct {v6}, Lapp/hisabat/Db$Tx;-><init>()V

    .line 125
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lapp/hisabat/Db$Tx;->id:J

    .line 126
    iput-wide p1, v6, Lapp/hisabat/Db$Tx;->customerId:J

    .line 127
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    iput v7, v6, Lapp/hisabat/Db$Tx;->type:I

    .line 128
    const/4 v7, 0x2

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lapp/hisabat/Db$Tx;->amount:J

    .line 129
    const/4 v7, 0x3

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    .line 130
    const/4 v7, 0x4

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lapp/hisabat/Db$Tx;->ts:J

    .line 131
    iget v7, v6, Lapp/hisabat/Db$Tx;->type:I

    if-ne v7, v2, :cond_2

    iget-wide v7, v6, Lapp/hisabat/Db$Tx;->amount:J

    goto :goto_2

    :cond_2
    iget-wide v7, v6, Lapp/hisabat/Db$Tx;->amount:J

    neg-long v7, v7

    :goto_2
    add-long/2addr v3, v7

    .line 132
    iput-wide v3, v6, Lapp/hisabat/Db$Tx;->running:J

    .line 133
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public updateCustomer(JLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 105
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 106
    const-string v1, "name"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string p3, "phone"

    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Lapp/hisabat/Db;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, p4, p2

    const-string p1, "customers"

    const-string p2, "id=?"

    invoke-virtual {p3, p1, v0, p2, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 109
    iget-object p1, p0, Lapp/hisabat/Db;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    .line 110
    return-void
.end method
