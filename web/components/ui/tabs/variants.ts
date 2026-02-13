import { tv } from 'tailwind-variants'

export const tabs = tv({
  base: 'relative',
})

export const tabsList = tv({
  base: 'inline-flex h-10 items-center justify-center rounded-md bg-muted p-1 text-muted-foreground',
  variants: {
    variant: {
      default: 'bg-transparent border-b rounded-none p-0',
      pills: 'bg-secondary-200 dark:bg-secondary-800',
    },
  },
  defaultVariants: {
    variant: 'default',
  },
})

export const tabsTrigger = tv({
  base: 'inline-flex items-center justify-center whitespace-nowrap rounded-sm px-3 py-1.5 text-sm font-medium ring-offset-background transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50',
  variants: {
    variant: {
      default: 'border-b-2 border-transparent data-[state=active]:border-primary-500 data-[state=active]:text-primary-500 data-[state=active]:shadow-none rounded-none',
      pills: 'data-[state=active]:bg-background data-[state=active]:text-foreground data-[state=active]:shadow-sm',
    },
  },
  defaultVariants: {
    variant: 'default',
  },
})

export const tabsContent = tv({
  base: 'mt-2 ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2',
})
