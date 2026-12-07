"use client";

import { useMemo, type ReactNode } from "react";
import { CssBaseline } from "@mui/material";
import { createTheme, ThemeProvider } from "@mui/material/styles";

export function MuiProvider({ children }: { children: ReactNode }) {
  const theme = useMemo(
    () => createTheme({
      palette: {
        mode: "light",
        primary: { main: "#b44a2e" },
        secondary: { main: "#36594a" },
        background: { default: "#f2efe7", paper: "#fcfaf4" },
        text: { primary: "#1c211d", secondary: "#6d7168" },
      },
      shape: { borderRadius: 10 },
      typography: {
        fontFamily: '"Avenir Next", "Helvetica Neue", "PingFang SC", "Noto Sans SC", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif',
        button: { textTransform: "none", fontWeight: 600 },
      },
      components: {
        MuiButton: { defaultProps: { disableElevation: true } },
        MuiPaper: { styleOverrides: { root: { backgroundImage: "none" } } },
        MuiCard: { styleOverrides: { root: { boxShadow: "none" } } },
        MuiDialog: { styleOverrides: { paper: { borderRadius: 12 } } },
        MuiTab: { styleOverrides: { root: { textTransform: "none", minHeight: 40 } } },
        MuiTextField: { defaultProps: { size: "small" } },
        MuiChip: { defaultProps: { size: "small" } },
      },
    }),
    [],
  );

  return (
    <ThemeProvider theme={theme}>
      <CssBaseline />
      {children}
    </ThemeProvider>
  );
}
