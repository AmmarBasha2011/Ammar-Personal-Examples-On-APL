# مثال 717025 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717025-words-uniq-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star stone"), "STARSTONE", "حالة 2")
تأكد_يساوي(ف("window list banana noon"), "LIST", "حالة 3")
تأكد_يساوي(ف("ocean the dog brown star window kayak"), "OCEANTHEDOGBROWNSTAR", "حالة 4")
تأكد_يساوي(ف("data window summer bridge the silver kayak jumps garden"), "BRIDGETHESILVERJUMPSGARDEN", "حالة 5")
