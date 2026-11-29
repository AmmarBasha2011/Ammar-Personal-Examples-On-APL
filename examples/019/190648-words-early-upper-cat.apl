# مثال 190648 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190648-words-early-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox code"), "FOXCODE", "حالة 2")
تأكد_يساوي(ف("bridge bridge purple over night ocean"), "BRIDGEBRIDGE", "حالة 3")
تأكد_يساوي(ف("night list cloud forest pencil banana"), "LISTCLOUDFORESTBANANA", "حالة 4")
تأكد_يساوي(ف("night lazy brown silver item brown moon"), "LAZYBROWNITEMBROWN", "حالة 5")
