# مثال 980421 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980421-words-uniq-same-cat.apl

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
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet ocean"), "planetocean", "حالة 2")
تأكد_يساوي(ف("market brown window radar stone the"), "marketbrownstonethe", "حالة 3")
تأكد_يساوي(ف("stone ocean market jumps bridge"), "stoneoceanmarketjumpsbridge", "حالة 4")
تأكد_يساوي(ف("quick data jumps code orange data window river"), "quickjumpscodeorange", "حالة 5")
