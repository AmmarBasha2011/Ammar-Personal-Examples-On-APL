# مثال 716122 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716122-words-vstart-len-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item river window"), ["4"], "حالة 2")
تأكد_يساوي(ف("tree loop light star the data"), [], "حالة 3")
تأكد_يساوي(ف("code orange orange river jumps level"), ["6", "6"], "حالة 4")
تأكد_يساوي(ف("quick jumps fox quick pencil kayak forest"), [], "حالة 5")
