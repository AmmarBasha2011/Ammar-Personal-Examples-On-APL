# مثال 454666 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454666-words-late-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level tree"), ["eert"], "حالة 2")
تأكد_يساوي(ف("orange quick cloud the light yellow"), ["egnaro", "eht", "kciuq", "wolley"], "حالة 3")
تأكد_يساوي(ف("yellow ocean tree banana radar planet garden garden"), ["eert", "naeco", "radar", "tenalp", "wolley"], "حالة 4")
تأكد_يساوي(ف("bridge tent market bridge river brown noon noon"), ["noon", "noon", "revir", "tekram", "tnet"], "حالة 5")
