# مثال 980301 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980301-words-uniq-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the orange"), 2, "حالة 2")
تأكد_يساوي(ف("item tree silver fox over"), 4, "حالة 3")
تأكد_يساوي(ف("ocean planet purple brown tree winter bridge"), 5, "حالة 4")
تأكد_يساوي(ف("brown data light rocket quick jumps orange forest stone"), 8, "حالة 5")
