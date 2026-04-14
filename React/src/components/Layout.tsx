import { Outlet, NavLink } from 'react-router-dom';
import { Home, Flag, Users, User } from 'lucide-react';
import { clsx, type ClassValue } from 'clsx';
import { twMerge } from 'tailwind-merge';
import { ReactNode } from 'react';

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

export default function Layout() {
  return (
    <div className="flex flex-col h-screen bg-gray-50 overflow-hidden">
      <div className="flex-1 overflow-y-auto pb-16">
        <Outlet />
      </div>
      
      <nav className="fixed bottom-0 w-full bg-white border-t border-gray-200 flex justify-around items-center h-16 px-2 z-50">
        <NavItem to="/home" icon={<Home size={24} />} label="首页" />
        <NavItem to="/activities" icon={<Flag size={24} />} label="活动" />
        <NavItem to="/community" icon={<Users size={24} />} label="社区警务" />
        <NavItem to="/profile" icon={<User size={24} />} label="我的" />
      </nav>
    </div>
  );
}

function NavItem({ to, icon, label }: { to: string; icon: ReactNode; label: string }) {
  return (
    <NavLink
      to={to}
      className={({ isActive }) =>
        cn(
          "flex flex-col items-center justify-center w-full h-full space-y-1 text-xs",
          isActive ? "text-blue-600" : "text-gray-400 hover:text-gray-600"
        )
      }
    >
      {icon}
      <span>{label}</span>
    </NavLink>
  );
}
