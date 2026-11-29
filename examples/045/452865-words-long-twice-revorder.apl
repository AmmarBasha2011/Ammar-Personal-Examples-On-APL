# مثال 452865 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452865-words-long-twice-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data night radar"), ["radarradar", "nightnight", "datadata"], "حالة 2")
تأكد_يساوي(ف("code summer noon river stone"), ["stonestone", "riverriver", "noonnoon", "summersummer", "codecode"], "حالة 3")
تأكد_يساوي(ف("planet rocket cloud tree river brown forest tent"), ["tenttent", "forestforest", "brownbrown", "riverriver", "treetree", "cloudcloud", "rocketrocket", "planetplanet"], "حالة 4")
تأكد_يساوي(ف("brown moon orange apple pencil garden quick"), ["quickquick", "gardengarden", "pencilpencil", "appleapple", "orangeorange", "moonmoon", "brownbrown"], "حالة 5")
