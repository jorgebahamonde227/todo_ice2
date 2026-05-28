import AddTaskIcon from '@mui/icons-material/AddTask';
import Box from '@mui/material/Box';
import Button from '@mui/material/Button';
import Container from '@mui/material/Container';
import Paper from '@mui/material/Paper';
import Stack from '@mui/material/Stack';
import Typography from '@mui/material/Typography';

function App(): JSX.Element {
  return (
    <Box component="main" sx={{ minHeight: '100vh', py: { xs: 4, md: 6 } }}>
      <Container maxWidth="lg">
        <Stack spacing={4}>
          <Stack
            direction={{ xs: 'column', sm: 'row' }}
            spacing={2}
            sx={{ alignItems: { xs: 'flex-start', sm: 'center' }, justifyContent: 'space-between' }}
          >
            <Box>
              <Typography component="h1" variant="h1" color="primary">
                Ice Task Manager
              </Typography>
              <Typography color="text.secondary" sx={{ mt: 1 }}>
                Prioriza tareas con Impacto, Confianza y Facilidad.
              </Typography>
            </Box>
            <Button variant="contained" startIcon={<AddTaskIcon />} disabled>
              Nueva tarea
            </Button>
          </Stack>

          <Paper
            elevation={0}
            sx={{
              border: 1,
              borderColor: 'divider',
              p: { xs: 3, md: 4 },
            }}
          >
            <Stack spacing={1}>
              <Typography component="h2" variant="h5">
                Base del MVP lista
              </Typography>
              <Typography color="text.secondary">
                La estructura React, TypeScript, Vite y Material UI está preparada para las
                siguientes tareas.
              </Typography>
            </Stack>
          </Paper>
        </Stack>
      </Container>
    </Box>
  );
}

export default App;
