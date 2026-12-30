package com.ashiq.tasbih.widget

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.widget.BaseAdapter
import android.widget.CheckBox
import android.widget.ListView
import android.widget.TextView
import com.ashiq.tasbih.MainActivity
import com.ashiq.tasbih.R

/** Chooses the dhikr of a widget, when it is added and later on. */
class DhikrWidgetConfigActivity : Activity() {
    override fun attachBaseContext(base: Context) =
        super.attachBaseContext(HomeWidgets.localized(base))

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Leaving without a choice does not add the widget.
        setResult(RESULT_CANCELED)
        val manager = AppWidgetManager.getInstance(this)
        val widgetId = intent.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        )
        if (manager.getAppWidgetInfo(widgetId)?.provider?.className != DhikrWidget::class.java.name) {
            finish()
            return
        }

        setTitle(R.string.widget_choose)
        setContentView(R.layout.widget_config)
        val arabic = findViewById<CheckBox>(R.id.widget_config_arabic)
        arabic.isChecked = WidgetStore.showsArabic(this, widgetId)
        val dhikr = WidgetStore.read(this).dhikr(WidgetStore.today())
        val list = findViewById<ListView>(R.id.widget_config_list)
        val empty = findViewById<View>(R.id.widget_config_empty)
        list.emptyView = empty
        arabic.visibility = if (dhikr.isEmpty()) View.GONE else View.VISIBLE
        empty.setOnClickListener {
            startActivity(Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            finish()
        }
        list.adapter = DhikrAdapter(dhikr)
        list.setOnItemClickListener { _, _, position, _ ->
            WidgetStore.configure(this, widgetId, dhikr[position].id, arabic.isChecked)
            HomeWidgets.updateDhikr(this, manager, intArrayOf(widgetId))
            setResult(
                RESULT_OK,
                Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, widgetId),
            )
            finish()
        }
    }

    private inner class DhikrAdapter(private val dhikr: List<DhikrView>) : BaseAdapter() {
        override fun getCount() = dhikr.size

        override fun getItem(position: Int) = dhikr[position]

        override fun getItemId(position: Int) = dhikr[position].id

        override fun getView(position: Int, reused: View?, parent: ViewGroup): View {
            val view = reused
                ?: layoutInflater.inflate(android.R.layout.simple_list_item_2, parent, false)
            val item = dhikr[position]
            view.findViewById<TextView>(android.R.id.text1).text = item.title
            view.findViewById<TextView>(android.R.id.text2).apply {
                text = item.arabic
                textAlignment = View.TEXT_ALIGNMENT_VIEW_START
                visibility = if (item.arabic == null) View.GONE else View.VISIBLE
            }
            return view
        }
    }
}
