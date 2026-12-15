import { Link, NavLink, Outlet } from "react-router";

function AdminLayout() {
    return (
        <div className="admin">
            <aside className="admin-sidebar">
                <p className="admin-title">NaturaCamping - Administration</p>

                <nav>
                    <NavLink to="/admin" end >Tableau de bord</NavLink>
                    <NavLink to="/admin/reservations">Réservations</NavLink>
                    <NavLink to="/admin/stocks">Stocks</NavLink>
                    <NavLink to="/admin/planning">Planning</NavLink>
                    <NavLink to="/admin/rapports">Rapports</NavLink>
                </nav>

                <Link to="/">Retour au site</Link>
            </aside>

            <main className="admin-content">
                <Outlet />
            </main>

        </div>
    );
}

export default AdminLayout;