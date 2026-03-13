import { createBrowserRouter } from "react-router";
import { Root } from './components/Root';
import { Splash } from './components/Splash';
import { Onboarding } from './components/Onboarding';
import { Login } from './components/Login';
import { Home } from './components/Home';
import { Explore } from './components/Explore';
import { PlaceDetails } from './components/PlaceDetails';
import { Planner } from './components/Planner';
import { Saved } from './components/Saved';
import { Profile } from './components/Profile';

export const router = createBrowserRouter([
  { path: "/", Component: Splash },
  { path: "/onboarding", Component: Onboarding },
  { path: "/login", Component: Login },
  { path: "/place/:id", Component: PlaceDetails },
  {
    path: "/app",
    Component: Root,
    children: [
      { index: true, Component: Home },
      { path: "explore", Component: Explore },
      { path: "planner", Component: Planner },
      { path: "saved", Component: Saved },
      { path: "profile", Component: Profile },
    ],
  },
]);
