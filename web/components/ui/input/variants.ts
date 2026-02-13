import { tv } from 'tailwind-variants'

export const inputVariants = tv({
  base: 'flex h-10 w-full rounded-md border border-input bg-transparent px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-text-muted focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-primary-500 focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50 transition-colors',
  variants: {
    variant: {
      default: 'border-border',
      filled: 'border-transparent bg-surface-elevated',
      underline: 'border-0 border-b-2 rounded-none px-1 focus-visible:ring-0 focus-visible:border-primary-500',
    },
    hasError: {
      true: 'border-error focus-visible:border-error focus-visible:ring-error',
    },
  },
  defaultVariants: {
    variant: 'default',
  },
})
