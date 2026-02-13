import { useBreakpoints } from '@vueuse/core'

export function useMediaQuery() {
  const breakpoints = useBreakpoints({
    sm: 640,
    md: 768,
    lg: 1024,
    xl: 1280,
    '2xl': 1536,
  })

  const isMobile = breakpoints.smaller('md') // Use 'md' as the breakpoint for mobile

  return { isMobile, breakpoints }
}
