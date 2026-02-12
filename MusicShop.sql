-- Создаем основные таблицы

CREATE TABLE IF NOT EXISTS Ganres (
	ganre_id SERIAL PRIMARY KEY,
	ganre_name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS Singers (
	singer_id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS Albums (
	album_id SERIAL PRIMARY KEY,
	album_name VARCHAR(60) NOT NULL,
	release_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Tracks (
	track_id SERIAL PRIMARY KEY,
	album_id INTEGER NOT NULL REFERENCES Albums(album_id),
	duration DOUBLE NOT NULL,
	track_name VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS Collection (
	collection_id SERIAL PRIMARY KEY,
	release_date DATE NOT NULL,
	collection_name VARCHAR(60)
);

-- Создаем связи

CREATE TABLE IF NOT EXISTS GanresSingersLink (
	gslink_id SERIAL PRIMARY KEY,
	ganre_id INTEGER NOT NULL REFERENCES Ganres(ganre_id),
	singer_id INTEGER NOT NULL REFERENCES Singers(singer_id)
);

CREATE TABLE IF NOT EXISTS SingersAlbumsLink (
	salink_id SERIAL PRIMARY KEY,
	album_id INTEGER NOT NULL REFERENCES Albums(album_id),
	singer_id INTEGER NOT NULL REFERENCES Singers(singer_id)
);

CREATE TABLE IF NOT EXISTS CollectionTracks (
	link_id SERIAL PRIMARY KEY,
	collection_id INTEGER NOT NULL REFERENCES Collection(collection_id),
	track_id INTEGER NOT NULL REFERENCES Tracks(track_id)
);
