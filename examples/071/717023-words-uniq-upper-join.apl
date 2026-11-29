# مثال 717023 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717023-words-uniq-upper-join.apl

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
تأكد_يساوي(ف("ocean"), "OCEAN", "حالة 2")
تأكد_يساوي(ف("ocean orange dog forest river"), "OCEAN ORANGE DOG FOREST", "حالة 3")
تأكد_يساوي(ف("quick jumps garden orange noon yellow code tree"), "QUICK JUMPS GARDEN ORANGE CODE", "حالة 4")
تأكد_يساوي(ف("purple noon bridge jumps moon over"), "BRIDGE JUMPS OVER", "حالة 5")
