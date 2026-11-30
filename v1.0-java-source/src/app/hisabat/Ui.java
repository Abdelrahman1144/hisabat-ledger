package app.hisabat;

import android.app.Activity;
import android.app.DatePickerDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.*;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.Calendar;
import java.util.Locale;

public class Ui {
    public static final int TEAL = 0xFF0F766E, TEAL_DARK = 0xFF0B5D56, RED = 0xFFC2410C, GREEN = 0xFF15803D,
        INK = 0xFF1F2933, MUTED = 0xFF7B8794, LINE = 0xFFE4E7EB, CARD = 0xFFFFFFFF, REDBG = 0xFFFDECE3, GREENBG = 0xFFE3F4E8;
    static final String[] MONTHS = {"يناير","فبراير","مارس","أبريل","مايو","يونيو","يوليو","أغسطس","سبتمبر","أكتوبر","نوفمبر","ديسمبر"};

    public static int dp(Context c, float v) { return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f); }

    public static GradientDrawable box(int color, float radiusDp, Context c) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color); g.setCornerRadius(dp(c, radiusDp));
        return g;
    }
    public static GradientDrawable stroke(int fill, int strokeColor, float radiusDp, Context c) {
        GradientDrawable g = box(fill, radiusDp, c);
        g.setStroke(dp(c, 1), strokeColor);
        return g;
    }
    public static void rtl(View v) { v.setLayoutDirection(View.LAYOUT_DIRECTION_RTL); }

    public static TextView text(Context c, String s, float sp, int color, boolean bold) {
        TextView t = new TextView(c);
        t.setText(s); t.setTextSize(sp); t.setTextColor(color);
        t.setTextDirection(View.TEXT_DIRECTION_RTL);
        t.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
        if (bold) t.setTypeface(t.getTypeface(), android.graphics.Typeface.BOLD);
        return t;
    }
    public static Button button(Context c, String s, int bg, int fg) {
        Button b = new Button(c);
        b.setText(s); b.setTextColor(fg); b.setTextSize(16); b.setAllCaps(false);
        b.setTypeface(b.getTypeface(), android.graphics.Typeface.BOLD);
        b.setBackground(box(bg, 14, c)); b.setStateListAnimator(null);
        b.setMinHeight(0); b.setMinimumHeight(0);
        b.setPadding(dp(c, 16), dp(c, 14), dp(c, 16), dp(c, 14));
        return b;
    }
    public static EditText input(Context c, String hint, int type) {
        EditText e = new EditText(c);
        e.setHint(hint); e.setInputType(type); e.setTextSize(16); e.setTextColor(INK); e.setHintTextColor(MUTED);
        e.setTextDirection(View.TEXT_DIRECTION_RTL);
        e.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
        e.setSingleLine(type != (InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE));
        e.setBackground(stroke(0xFFF8FAFB, LINE, 12, c));
        e.setPadding(dp(c, 14), dp(c, 12), dp(c, 14), dp(c, 12));
        return e;
    }
    public static LinearLayout.LayoutParams lp(int w, int h, Context c, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(dp(c, l), dp(c, t), dp(c, r), dp(c, b));
        return p;
    }

    // ---- number & date formatting
    public static String money(long piastres) {
        DecimalFormat f = new DecimalFormat("#,##0.##", DecimalFormatSymbols.getInstance(Locale.US));
        return f.format(Math.abs(piastres) / 100.0) + " ج.م";
    }
    public static String date(long ts) {
        Calendar c = Calendar.getInstance(); c.setTimeInMillis(ts);
        return c.get(Calendar.DAY_OF_MONTH) + " " + MONTHS[c.get(Calendar.MONTH)] + " " + c.get(Calendar.YEAR);
    }
    public static String dateTime(long ts) {
        Calendar c = Calendar.getInstance(); c.setTimeInMillis(ts);
        return date(ts) + " ساعة " + String.format(Locale.US, "%02d:%02d", c.get(Calendar.HOUR_OF_DAY), c.get(Calendar.MINUTE));
    }
    /** parse digits incl. Arabic-Indic, returns piastres or -1 */
    public static long parseAmount(String s) {
        StringBuilder b = new StringBuilder();
        for (char ch : s.toCharArray()) {
            if (ch >= '٠' && ch <= '٩') b.append((char) ('0' + ch - '٠'));
            else if (ch >= '۰' && ch <= '۹') b.append((char) ('0' + ch - '۰'));
            else if (ch == '٫' || ch == ',' || ch == '،') b.append('.');
            else if (ch == '.' || (ch >= '0' && ch <= '9')) b.append(ch);
        }
        try { double d = Double.parseDouble(b.toString()); if (d <= 0 || d > 1e11) return -1; return Math.round(d * 100); }
        catch (Exception e) { return -1; }
    }

    // ---- dialogs
    public static Dialog dialog(Activity a, View content) {
        Dialog d = new Dialog(a);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout wrap = new LinearLayout(a);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setBackground(box(CARD, 20, a));
        wrap.setPadding(dp(a, 20), dp(a, 20), dp(a, 20), dp(a, 20));
        wrap.addView(content, new LinearLayout.LayoutParams(-1, -2));
        rtl(wrap);
        d.setContentView(wrap);
        Window w = d.getWindow();
        w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        w.setLayout((int) (a.getResources().getDisplayMetrics().widthPixels * 0.92f), ViewGroup.LayoutParams.WRAP_CONTENT);
        w.setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE | android.view.WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE);
        return d;
    }
    public interface DateCb { void got(long ts); }
    public interface Yes { void run(); }
    public static void confirm(Activity a, String title, String msg, String yes, Yes onYes) {
        LinearLayout l = new LinearLayout(a); l.setOrientation(LinearLayout.VERTICAL);
        l.addView(text(a, title, 19, INK, true));
        TextView m = text(a, msg, 15, MUTED, false); m.setPadding(0, dp(a, 8), 0, dp(a, 18)); l.addView(m);
        LinearLayout row = new LinearLayout(a);
        Button ok = button(a, yes, RED, Color.WHITE), no = button(a, "إلغاء", 0xFFEEF1F4, INK);
        row.addView(ok, new LinearLayout.LayoutParams(0, -2, 1));
        row.addView(no, lp(0, -2, a, 10, 0, 0, 0)); ((LinearLayout.LayoutParams) no.getLayoutParams()).weight = 1;
        l.addView(row);
        Dialog d = dialog(a, l);
        ok.setOnClickListener(v -> { d.dismiss(); onYes.run(); });
        no.setOnClickListener(v -> d.dismiss());
        d.show();
    }
    public static void pickDate(Activity a, long ts, DateCb cb) {
        Calendar c = Calendar.getInstance(); c.setTimeInMillis(ts);
        new DatePickerDialog(a, (v, y, m, dd) -> {
            Calendar n = Calendar.getInstance(); n.setTimeInMillis(ts);
            n.set(y, m, dd);
            cb.got(n.getTimeInMillis());
        }, c.get(Calendar.YEAR), c.get(Calendar.MONTH), c.get(Calendar.DAY_OF_MONTH)).show();
    }
}
