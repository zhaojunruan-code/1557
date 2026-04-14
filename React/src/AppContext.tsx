import React, { createContext, useContext, useState, useEffect } from 'react';

interface AppState {
  joinedOrgs: string[];
  joinedActivities: string[];
  joinOrg: (orgId: string) => void;
  joinActivity: (activityId: string) => void;
}

const AppContext = createContext<AppState | undefined>(undefined);

export function AppProvider({ children }: { children: React.ReactNode }) {
  const [joinedOrgs, setJoinedOrgs] = useState<string[]>(() => {
    const saved = localStorage.getItem('joinedOrgs');
    return saved ? JSON.parse(saved) : [];
  });

  const [joinedActivities, setJoinedActivities] = useState<string[]>(() => {
    const saved = localStorage.getItem('joinedActivities');
    return saved ? JSON.parse(saved) : [];
  });

  useEffect(() => {
    localStorage.setItem('joinedOrgs', JSON.stringify(joinedOrgs));
  }, [joinedOrgs]);

  useEffect(() => {
    localStorage.setItem('joinedActivities', JSON.stringify(joinedActivities));
  }, [joinedActivities]);

  const joinOrg = (orgId: string) => {
    if (!joinedOrgs.includes(orgId)) {
      setJoinedOrgs([...joinedOrgs, orgId]);
    }
  };

  const joinActivity = (activityId: string) => {
    if (!joinedActivities.includes(activityId)) {
      setJoinedActivities([...joinedActivities, activityId]);
    }
  };

  return (
    <AppContext.Provider value={{ joinedOrgs, joinedActivities, joinOrg, joinActivity }}>
      {children}
    </AppContext.Provider>
  );
}

export function useAppContext() {
  const context = useContext(AppContext);
  if (context === undefined) {
    throw new Error('useAppContext must be used within an AppProvider');
  }
  return context;
}
