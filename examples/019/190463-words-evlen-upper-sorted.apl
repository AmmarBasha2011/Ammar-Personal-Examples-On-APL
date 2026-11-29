# مثال 190463 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190463-words-evlen-upper-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver code banana"), ["BANANA", "CODE", "SILVER"], "حالة 2")
تأكد_يساوي(ف("market orange level over dog silver"), ["MARKET", "ORANGE", "OVER", "SILVER"], "حالة 3")
تأكد_يساوي(ف("the night eye loop noon"), ["LOOP", "NOON"], "حالة 4")
تأكد_يساوي(ف("brown over list summer yellow moon moon summer level"), ["LIST", "MOON", "MOON", "OVER", "SUMMER", "SUMMER", "YELLOW"], "حالة 5")
