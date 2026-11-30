.class Lapp/hisabat/Ui$3;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Ui;->pickDate(Landroid/app/Activity;JLapp/hisabat/Ui$DateCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$dateCb:Lapp/hisabat/Ui$DateCb;

.field private final synthetic val$j:J


# direct methods
.method constructor <init>(JLapp/hisabat/Ui$DateCb;)V
    .locals 0

    .line 211
    iput-wide p1, p0, Lapp/hisabat/Ui$3;->val$j:J

    iput-object p3, p0, Lapp/hisabat/Ui$3;->val$dateCb:Lapp/hisabat/Ui$DateCb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDateSet(Landroid/widget/DatePicker;III)V
    .locals 7

    .line 214
    iget-wide v0, p0, Lapp/hisabat/Ui$3;->val$j:J

    iget-object v2, p0, Lapp/hisabat/Ui$3;->val$dateCb:Lapp/hisabat/Ui$DateCb;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lambda$pickDate$2(JLapp/hisabat/Ui$DateCb;Landroid/widget/DatePicker;III)V

    .line 215
    return-void
.end method
