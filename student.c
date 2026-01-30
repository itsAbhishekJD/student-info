#include <stdio.h>
#include "student.h"

void display_welcome() {
    printf("Accessing Student Database... [OK]\n");
}

void calculate_grade(int score) {
    if (score >= 90) printf("Grade: A\n");
    else if (score >= 80) printf("Grade: B\n");
    else printf("Grade: C\n");
}
