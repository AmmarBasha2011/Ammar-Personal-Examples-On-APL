# مثال 715846 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715846-words-long-upper-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak"), "KAYAK", "حالة 2")
تأكد_يساوي(ف("radar summer summer apple silver lazy"), "RADARSUMMERSUMMERAPPLESILVERLAZY", "حالة 3")
تأكد_يساوي(ف("tree dog planet market lazy"), "TREEPLANETMARKETLAZY", "حالة 4")
تأكد_يساوي(ف("quick noon ocean tree planet loop"), "QUICKNOONOCEANTREEPLANETLOOP", "حالة 5")
