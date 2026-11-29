# مثال 717278 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717278-words-exact-twice-join.apl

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
    لو طول(w) == 5:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog code rocket"), "", "حالة 2")
تأكد_يساوي(ف("market fox star market"), "", "حالة 3")
تأكد_يساوي(ف("quick purple jumps planet window"), "quickquick jumpsjumps", "حالة 4")
تأكد_يساوي(ف("yellow quick ocean radar tree light list"), "quickquick oceanocean radarradar lightlight", "حالة 5")
