import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { AppProvider } from './AppContext';
import Layout from './components/Layout';
import Home from './pages/Home';
import Activities from './pages/Activities';
import Community from './pages/Community';
import Profile from './pages/Profile';
import ActivityDetail from './pages/ActivityDetail';
import Registration from './pages/Registration';
import Gallery from './pages/Gallery';
import Ranking from './pages/Ranking';
import CommunityDetail from './pages/CommunityDetail';
import MyOrganizations from './pages/MyOrganizations';
import MyActivities from './pages/MyActivities';

export default function App() {
  return (
    <AppProvider>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<Layout />}>
            <Route index element={<Navigate to="/home" replace />} />
            <Route path="home" element={<Home />} />
            <Route path="activities" element={<Activities />} />
            <Route path="community" element={<Community />} />
            <Route path="profile" element={<Profile />} />
          </Route>
          <Route path="/activity/:id" element={<ActivityDetail />} />
          <Route path="/register" element={<Registration />} />
          <Route path="/gallery" element={<Gallery title="义警风采" />} />
          <Route path="/education" element={<Gallery title="教育培训" />} />
          <Route path="/honors" element={<Gallery title="荣誉墙" />} />
          <Route path="/ranking" element={<Ranking />} />
          <Route path="/community/:id" element={<CommunityDetail />} />
          <Route path="/my-organizations" element={<MyOrganizations />} />
          <Route path="/my-activities" element={<MyActivities />} />
        </Routes>
      </BrowserRouter>
    </AppProvider>
  );
}
