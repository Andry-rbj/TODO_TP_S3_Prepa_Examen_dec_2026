create database examen;
use examen;

create table livreur (
    id_livreur int AUTO_INCRENENT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    telephone VARCHAR(20)
);

create table moto (
id_moto int AUTO_INCRENENT PRIMARY KEY,
immatriculation VARCHAR(20),
marque VARCHAR(30)
);

create table depot (
id_depot int AUTO_INCRENENT PRIMARY KEY,
nom_depot VARCHAR(50)
);

create table zones (
id_zone int AUTO_INCRENENT PRIMARY KEY,
nom_zone VARCHAR(50)
);

create table trajet (
id_trajet int AUTO_INCRENENT PRIMARY KEY,
id_depot int,
id_zone int,
distance_km decimal,
 FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
 FOREIGN KEY (id_zone) REFERENCES zone(id_zone)

);

create table tournee (
    id_tournee int AUTO_INCRENENT PRIMARY KEY,
    id_livreur int,
    id_moto int,
    id_trajet int,
    date_tournee date,
    heure_tournee datetime,
    heure_fin datetime,

    FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
    FOREIGN KEY (id_trajet) REFERENCES trajet(id_trajet)
);

ALTER TABLE tournee
ADD km_fait decimal;

ALTER TABLE tournee
ADD montant_recette decimal;

ALTER TABLE tournee
ADD montant_carburant decimal;

INSERT INSERT livreur (nom,prenom,telephone) VALUES ("Rakoto", "Aurore",'0340000001'),("Rakoto", "Andry",'0340000002'),("Rakoto", "Jean",'0340000003');
INSERT INTO moto (immatriculation, marque) VALUES ('1234 TAA', 'BMW'),('1123 TAA', 'BMW'),('2234 TAA', 'Audi'),('3345 TAA', 'Toyota'),('2231 TWW', 'Audi');
INSERT INTO depot (nom_depot) VALUES ('Andoharanofotsy'),('Bypass');
INSERT INTO zones (nom_zone) VALUES ('Ivandry'),('Iavoloha'),('Ivato');
INSERT INTO trajet (id_depot, id_zone, distance_km) VALUES (1,1,8),(1,2,5),(2,3,6);
INSERT INTO tournee (id_livreur, id_moto, id_trajet, date_tournee, heure_tournee, heure_fin, km_fait, montant_recette, montant_carburant) VALUES 
(1,1,1,'2026-12-10','2026-12-10 08:00:00', '2026-12-10 09:30:00', 8,30000, 8000),
(2,2,2,'2026-12-10','2026-12-10 08:00:00', '2026-12-10 09:30:00', 5,20000, 8000), 
(1,1,1,'2026-12-11','2026-12-11 08:00:00', '2026-12-11 09:30:00', 8,30000, 6000), 
(3,3,3,'2026-12-11','2026-12-11 08:00:00', '2026-12-11 09:30:00', 6,35000, 7000), 



