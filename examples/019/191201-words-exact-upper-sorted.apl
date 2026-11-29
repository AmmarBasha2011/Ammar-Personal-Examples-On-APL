# مثال 191201 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191201-words-exact-upper-sorted.apl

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
    لو طول(w) == 3:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps purple"), [], "حالة 2")
تأكد_يساوي(ف("brown noon jumps summer the tent"), ["THE"], "حالة 3")
تأكد_يساوي(ف("light pencil silver forest forest noon"), [], "حالة 4")
تأكد_يساوي(ف("eye silver eye yellow star eye ocean moon"), ["EYE", "EYE", "EYE"], "حالة 5")
