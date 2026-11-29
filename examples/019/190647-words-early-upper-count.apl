# مثال 190647 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190647-words-early-upper-count.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item kayak stone"), 2, "حالة 2")
تأكد_يساوي(ف("light winter loop forest level data"), 5, "حالة 3")
تأكد_يساوي(ف("jumps the loop apple brown apple winter"), 5, "حالة 4")
تأكد_يساوي(ف("tent river brown summer apple apple level radar stone"), 4, "حالة 5")
