import { NavLink } from "react-router";

function Header() {
    return (
        <header>

            <NavLink to="/" className="logo">NaturaCamping</NavLink>

            <nav>
            <NavLink to="/" end >Accueil</NavLink>
            <NavLink to="/hebergements">Hébergements</NavLink>
            <NavLink to="/galerie">Galerie</NavLink>
            <NavLink to="/tarifs">Tarifs</NavLink>
            <NavLink to="/blog">Blog</NavLink>
            <NavLink to="/contact">Contact</NavLink>
                </nav>

            <NavLink to="/reservation">Réserver</NavLink>

        </header>
    );
}

export default Header;