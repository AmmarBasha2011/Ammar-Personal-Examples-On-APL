# مثال 980715 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980715-words-nothe-sortw-revorder.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest planet"), ["aelnpt", "eforst"], "حالة 2")
تأكد_يساوي(ف("quick tree loop radar forest"), ["eforst", "aadrr", "loop", "eert", "cikqu"], "حالة 3")
تأكد_يساوي(ف("level ocean noon forest dog fox forest star"), ["arst", "eforst", "fox", "dgo", "eforst", "nnoo", "aceno", "eellv"], "حالة 4")
تأكد_يساوي(ف("tent noon apple stone star code river dog ocean"), ["aceno", "dgo", "eirrv", "cdeo", "arst", "enost", "aelpp", "nnoo", "entt"], "حالة 5")
