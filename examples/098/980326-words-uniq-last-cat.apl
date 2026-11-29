# مثال 980326 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980326-words-uniq-last-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market jumps"), "ts", "حالة 2")
تأكد_يساوي(ف("kayak jumps banana dog light"), "sgt", "حالة 3")
تأكد_يساوي(ف("loop river forest over yellow quick moon"), "trk", "حالة 4")
تأكد_يساوي(ف("moon planet river radar purple quick loop pencil purple"), "tkl", "حالة 5")
