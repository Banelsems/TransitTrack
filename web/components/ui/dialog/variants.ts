import { tv } from 'tailwind-variants'

export const dialogOverlay = tv({
  base: 'fixed inset-0 z-50 bg-black/80 animate-in fade-in-0',
})

export const dialogContent = tv({
  base: 'fixed left-1/2 top-1/2 z-50 grid w-full max-w-lg -translate-x-1/2 -translate-y-1/2 gap-4 border bg-background p-6 shadow-lg duration-200 animate-in fade-in-0 zoom-in-95 slide-in-from-left-1/2 slide-in-from-top-[48%]',
})

export const dialogHeader = tv({
  base: 'flex flex-col space-y-1.5 text-center sm:text-left',
})

export const dialogFooter = tv({
  base: 'flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2',
})

export const dialogTitle = tv({
  base: 'text-lg font-semibold leading-none tracking-tight',
})

export const dialogDescription = tv({
  base: 'text-sm text-muted-foreground',
})
