# مثال 190030 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190030-words-short-tail-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["tone"], "حالة 2")
تأكد_يساوي(ف("radar cloud kayak the forest dog"), ["og", "he", "ayak", "loud", "adar"], "حالة 3")
تأكد_يساوي(ف("garden over loop bridge stone"), ["tone", "oop", "ver"], "حالة 4")
تأكد_يساوي(ف("star quick tent dog the brown banana data code"), ["ode", "ata", "rown", "he", "og", "ent", "uick", "tar"], "حالة 5")
