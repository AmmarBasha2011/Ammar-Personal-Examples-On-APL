# مثال 453983 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453983-words-uniq-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "PENCIL", "حالة 2")
تأكد_يساوي(ف("pencil dog fox the cloud"), "PENCIL DOG FOX THE CLOUD", "حالة 3")
تأكد_يساوي(ف("bridge star market fox code river"), "BRIDGE STAR MARKET FOX CODE", "حالة 4")
تأكد_يساوي(ف("silver banana light item data radar"), "SILVER LIGHT ITEM", "حالة 5")
