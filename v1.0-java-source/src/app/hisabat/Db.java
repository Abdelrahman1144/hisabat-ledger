package app.hisabat;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import java.util.ArrayList;
import java.util.List;

public class Db extends SQLiteOpenHelper {
    public static class Customer { public long id; public String name, phone; public long balance; public long lastTs; public int count; }
    public static class Tx { public long id, customerId, amount, ts; public int type; public String note; public long running; }

    public static final int GAVE = 1, TOOK = 2;
    private static Db inst;
    public static synchronized Db get(Context c) { if (inst == null) inst = new Db(c.getApplicationContext()); return inst; }
    private Db(Context c) { super(c, "hisabat.db", null, 1); }

    @Override public void onCreate(SQLiteDatabase d) {
        d.execSQL("CREATE TABLE customers(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, phone TEXT, created INTEGER)");
        d.execSQL("CREATE TABLE tx(id INTEGER PRIMARY KEY AUTOINCREMENT, customer_id INTEGER NOT NULL, type INTEGER NOT NULL, amount INTEGER NOT NULL, note TEXT, ts INTEGER NOT NULL)");
        d.execSQL("CREATE INDEX tx_c ON tx(customer_id)");
    }
    @Override public void onUpgrade(SQLiteDatabase d, int o, int n) {}

    public List<Customer> customers(String q) {
        List<Customer> out = new ArrayList<>();
        Cursor c = getReadableDatabase().rawQuery(
            "SELECT c.id,c.name,c.phone,COALESCE(SUM(CASE t.type WHEN 1 THEN t.amount WHEN 2 THEN -t.amount END),0),COALESCE(MAX(t.ts),c.created),COUNT(t.id) " +
            "FROM customers c LEFT JOIN tx t ON t.customer_id=c.id GROUP BY c.id ORDER BY MAX(t.ts) DESC, c.created DESC", null);
        while (c.moveToNext()) {
            Customer x = new Customer();
            x.id = c.getLong(0); x.name = c.getString(1); x.phone = c.getString(2);
            x.balance = c.getLong(3); x.lastTs = c.getLong(4); x.count = c.getInt(5);
            if (q == null || q.isEmpty() || x.name.toLowerCase().contains(q.toLowerCase()) || (x.phone != null && x.phone.contains(q))) out.add(x);
        }
        c.close();
        return out;
    }
    public Customer customer(long id) {
        for (Customer c : customers(null)) if (c.id == id) return c;
        return null;
    }
    public long addCustomer(String name, String phone) {
        ContentValues v = new ContentValues();
        v.put("name", name); v.put("phone", phone); v.put("created", System.currentTimeMillis());
        return getWritableDatabase().insert("customers", null, v);
    }
    public void updateCustomer(long id, String name, String phone) {
        ContentValues v = new ContentValues();
        v.put("name", name); v.put("phone", phone);
        getWritableDatabase().update("customers", v, "id=?", new String[]{"" + id});
    }
    public void deleteCustomer(long id) {
        SQLiteDatabase d = getWritableDatabase();
        d.delete("tx", "customer_id=?", new String[]{"" + id});
        d.delete("customers", "id=?", new String[]{"" + id});
    }
    /** newest first, with running balance after each tx */
    public List<Tx> txs(long cid) {
        List<Tx> asc = new ArrayList<>();
        Cursor c = getReadableDatabase().rawQuery("SELECT id,type,amount,note,ts FROM tx WHERE customer_id=? ORDER BY ts ASC,id ASC", new String[]{"" + cid});
        long run = 0;
        while (c.moveToNext()) {
            Tx t = new Tx();
            t.id = c.getLong(0); t.customerId = cid; t.type = c.getInt(1); t.amount = c.getLong(2); t.note = c.getString(3); t.ts = c.getLong(4);
            run += t.type == GAVE ? t.amount : -t.amount; t.running = run;
            asc.add(t);
        }
        c.close();
        List<Tx> out = new ArrayList<>();
        for (int i = asc.size() - 1; i >= 0; i--) out.add(asc.get(i));
        return out;
    }
    public void saveTx(long id, long cid, int type, long amount, String note, long ts) {
        ContentValues v = new ContentValues();
        v.put("customer_id", cid); v.put("type", type); v.put("amount", amount); v.put("note", note); v.put("ts", ts);
        if (id == 0) getWritableDatabase().insert("tx", null, v);
        else getWritableDatabase().update("tx", v, "id=?", new String[]{"" + id});
    }
    public void deleteTx(long id) { getWritableDatabase().delete("tx", "id=?", new String[]{"" + id}); }
}
