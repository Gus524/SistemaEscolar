---
name: angular22-signal-forms
description: Angular 22 Signal-based form patterns, signal controls, and reactive state integration. Use when building or refactoring interactive UI forms in Angular 22.
---

# Angular 22 Signal Forms Skill

Signal-based form patterns, signal controls, and reactive state integration for Angular 22 zoneless applications.

## When to use this skill

- Use this skill when implementing form components in Angular 22 using `@angular/forms/signals`.
- Use this skill when connecting input signals (`input()`), `linkedSignal`, and `formField` directives.
- Use this skill when adding form field validation messages and submit controls.

## How to use it

### 1. Code Blueprint

```typescript
import { Component, input, linkedSignal, output } from '@angular/core';
import { form, FormField, min, minLength, required } from '@angular/forms/signals';

export interface LoanFormValue {
  rfc: string;
  monto: number;
}

@Component({
  selector: 'ui-loan-request-form',
  imports: [FormField],
  template: `
    <form (submit)="onSubmit()">
      <label for="rfc-input">Applicant RFC</label>
      <input id="rfc-input" type="text" [formField]="loanForm.rfc" />
      <button type="submit" [disabled]="!loanForm().valid()">Submit</button>
    </form>
  `
})
export class LoanRequestFormComponent {
  readonly initialLoan = input<LoanFormValue | null>(null);
  readonly formSubmitted = output<LoanFormValue>();

  readonly loanModel = linkedSignal<LoanFormValue | null, LoanFormValue>({
    source: this.initialLoan,
    computation: (source) => source ? { ...source } : { rfc: '', monto: 0 }
  });

  readonly loanForm = form<LoanFormValue>(this.loanModel, (schema) => {
    required(schema.rfc, { message: 'RFC is required.' });
    min(schema.monto, 1, { message: 'Amount must be > 0.' });
  });

  onSubmit(): void {
    if (this.loanForm().valid()) {
      this.formSubmitted.emit(this.loanForm().value());
    }
  }
}
```
