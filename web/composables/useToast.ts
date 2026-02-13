import { ref, readonly } from 'vue'

export type ToastVariant = 'default' | 'destructive' | 'success'

export type ToastProps = {
  id?: string
  title?: string
  description?: string
  variant?: ToastVariant
  duration?: number
}

type ToastEntry = ToastProps & { id: string }

const toasts = ref<ToastEntry[]>([])

function addToast(props: ToastProps) {
  const id = props.id ?? Math.random().toString(36).substring(2, 9)
  const duration = props.duration ?? 5000
  const entry = { ...props, id }
  toasts.value.push(entry)

  setTimeout(() => {
    dismiss(id)
  }, duration)

  return id
}

function dismiss(id: string) {
  const idx = toasts.value.findIndex((t) => t.id === id)
  if (idx !== -1) toasts.value.splice(idx, 1)
}

export function useToast() {
  /**
   * Full toast with title/description/variant.
   */
  function toast(props: ToastProps) {
    return addToast(props)
  }

  /**
   * Simple shorthand — show a quick message.
   */
  function show(message: string, duration = 3000) {
    return addToast({ description: message, duration })
  }

  return {
    toasts: readonly(toasts),
    toast,
    show,
    dismiss,
  }
}
