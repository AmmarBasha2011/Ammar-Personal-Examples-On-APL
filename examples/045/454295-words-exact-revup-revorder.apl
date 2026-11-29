# مثال 454295 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454295-words-exact-revup-revorder.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps yellow"), [], "حالة 2")
تأكد_يساوي(ف("loop moon banana over silver kayak"), ["REVO", "NOOM", "POOL"], "حالة 3")
تأكد_يساوي(ف("ocean code dog star loop"), ["POOL", "RATS", "EDOC"], "حالة 4")
تأكد_يساوي(ف("loop eye garden tree item bridge"), ["METI", "EERT", "POOL"], "حالة 5")
