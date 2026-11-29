# مثال 716661 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716661-words-early-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code moon level"), ["CODE", "LEVEL"], "حالة 2")
تأكد_يساوي(ف("eye code summer loop"), ["CODE", "EYE", "LOOP"], "حالة 3")
تأكد_يساوي(ف("data yellow bridge apple list tree planet night"), ["APPLE", "BRIDGE", "DATA", "LIST"], "حالة 4")
تأكد_يساوي(ف("item apple river silver forest orange forest garden"), ["APPLE", "FOREST", "FOREST", "GARDEN", "ITEM"], "حالة 5")
