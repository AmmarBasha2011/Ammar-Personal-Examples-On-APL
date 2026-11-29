# مثال 191695 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191695-words-late-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet stone"), 2, "حالة 2")
تأكد_يساوي(ف("fox silver moon eye over"), 3, "حالة 3")
تأكد_يساوي(ف("banana pencil tent apple orange over list code"), 4, "حالة 4")
تأكد_يساوي(ف("garden tree summer moon orange rocket orange river fox"), 7, "حالة 5")
