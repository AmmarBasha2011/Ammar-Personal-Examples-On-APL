# مثال 717698 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717698-words-late-cap-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye lazy night"), ["Night"], "حالة 2")
تأكد_يساوي(ف("winter forest moon cloud data winter"), ["Moon", "Winter", "Winter"], "حالة 3")
تأكد_يساوي(ف("item fox dog summer night item moon orange"), ["Moon", "Night", "Orange", "Summer"], "حالة 4")
تأكد_يساوي(ف("dog kayak purple the quick data over night"), ["Night", "Over", "Purple", "Quick", "The"], "حالة 5")
