# مثال 452812 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452812-words-long-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), ["noon"], "حالة 2")
تأكد_يساوي(ف("brown market the eye moon"), ["noom", "nworb", "tekram"], "حالة 3")
تأكد_يساوي(ف("yellow eye kayak noon garden planet moon"), ["kayak", "nedrag", "noom", "noon", "tenalp", "wolley"], "حالة 4")
تأكد_يساوي(ف("level planet winter banana data brown item yellow item"), ["ananab", "atad", "level", "meti", "meti", "nworb", "retniw", "tenalp", "wolley"], "حالة 5")
