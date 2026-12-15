import { Route, Routes } from "react-router";
import PublicLayout from "./components/layout/PublicLayout.jsx";
import Home from "./pages/Home.jsx";
import Accommodations from "./pages/Accommodations.jsx";
import Gallery from "./pages/Gallery.jsx";
import Pricing from "./pages/Pricing.jsx";
import Blog from "./pages/Blog.jsx";
import Contact from "./pages/Contact.jsx";
import Booking from "./pages/Booking.jsx";
import AdminLayout from "./components/layout/AdminLayout.jsx";
import Dashboard from "./pages/admin/Dashboard.jsx";
import Reservations from "./pages/admin/Reservations.jsx";
import Stocks from "./pages/admin/Stocks.jsx";
import Planning from "./pages/admin/Planning.jsx";
import Reports from "./pages/admin/Reports.jsx";

import NotFound from "./pages/NotFound.jsx";

function App() {
    return (
        <Routes>
            <Route path="/" element={<PublicLayout />}>
                <Route index element={<Home />} />
                <Route path="hebergements" element={<Accommodations />} />
                <Route path="galerie" element={<Gallery />} />
                <Route path="tarifs" element={<Pricing />} />
                <Route path="blog" element={<Blog />} />
                <Route path="contact" element={<Contact />} />
                <Route path="reservation" element={<Booking />} />

                <Route path="*" element={<NotFound />} />
            </Route>

            <Route path="admin" element={<AdminLayout />}>
                <Route index element={<Dashboard />} />
                <Route path="reservations" element={<Reservations />} />
                <Route path="stocks" element={<Stocks />} />
                <Route path="planning" element={<Planning />} />
                <Route path="rapports" element={<Reports />} />
            </Route>
            
        </Routes>
    );
}

export default App;