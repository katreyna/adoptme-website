
drop table if exists pets;

create table pets (
    pet_id    int auto_increment primary key,
    name      varchar(20) not null,
    location  varchar(255) not null,
    age int not null,
    pet_type varchar(20) not null,
    url varchar(255) not null
);

create table messages (
    id int AUTO_INCREMENT primary key,
    pet_name varchar(50) not null,
    user_message text not null
);

insert into pets (name, location, age, pet_type, url) values
("Chanel", "New Haven, CT", 1, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/55fdf427-b9fc-4b69-9769-54abf1013912/image/39c1e033-9d98-45bf-8328-3793933a3e14.jpg?versionId=gUq37mHiVDvs9MJ4BPgJmap2tNPlCt5p&bust=1741796594&width=1080"),
("Izzy", "New Haven, CT", 5, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/1cfd62c9-f0b0-4721-ab36-841c7aa48e82/image/3186545e-d858-4520-94bc-672f9805fe57.jpg?versionId=S8JAWV6rRDvcYbsXcotwcLt3rJKexnNY&bust=1735330414&width=1080"),
("Bear", "New Haven, CT", 2, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/b2958eab-7196-4454-b414-9ca21942c0fc/image/0df23224-f651-41b6-a840-c753261b748b.jpg?versionId=oOp3vIpKK.7SeOxYAkZGYH52wgO7OhyY&bust=1741971640&width=1080"),
("Max", "New Haven, CT", 3, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/0394bece-279d-415f-89c9-2fd3aeb13d65/image/2484e3f7-edbd-45a2-b940-7464ea542554.jpg?versionId=gWxsOKUyVOI12jKP7r0jZVF0W3ml1y5B&bust=1741878401&width=1080"),
("Bella", "New Haven, CT", 1, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/8de4c044-1c71-4c1a-b84e-6e865a633590/image/3eb054b2-ca01-4724-91bf-173b7c6366e0.jpg?versionId=fxlZiVtSQvKgZjmemBb8DftG4M1Rakrd&bust=1744828180&width=1080"),
("Bug", "New Haven, CT", 1, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/85b7bd80-f7bb-4d22-85f6-8ede5be3b095/image/2ea3a8b4-6901-47fc-bc21-f2281c144493.jpeg?versionId=zYnzWPn8QmZjnywGP9tzDqhpaeRGqH1J&bust=1744927356&width=1080"),
("Blue", "New Haven, CT", 2, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/6e201062-b318-4dcf-8457-de28b3881f2a/image/8fc5ebfd-089b-40d8-a287-3efa822a3688.jpg?versionId=dvOTUTtVdf022.AG03iQb2qcp2d11Qgv&bust=1742786969&width=1080"),
("Annie", "New Haven, CT", 12, "dog", "https://dl5zpyw5k3jeb.cloudfront.net/photos/pets/76181496/1/?bust=1746846331&width=1080"),
("Trixie", "New Haven, CT", 1, "dog", "https://dbw3zep4prcju.cloudfront.net/animal/787675e5-1c8a-4918-82e9-54a94d947ce5/image/e8def5c6-777e-4b7e-9588-296a51a930b0.jpeg?versionId=K6Gg.Gn.iSILUBygCuozb9u8zKvTD64l&bust=1744667035&width=1080");

insert into pets (name, location, age, pet_type, url) values
("Luna", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/d049f4ad-be04-4c34-9196-7f893e139ac0/image/3c9382c8-62b1-4fab-9052-a7cee54ab1a6.jpg?versionId=xkCzn1QbStog.93yFuu17MkRxkJAAzEZ&bust=1730495232&width=1080"),
("Charlie", "New Haven, CT", 2, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/3d47b0d6-76bd-4a04-b56f-f8c4e7a7360f/image/be7cd8b2-1c88-4b1b-820c-6b870cf2f88b.jpg?versionId=1i.jl5R.WMTOKF8oXAyBM.LeaQ0_4WBb&bust=1723137528&width=1080"),
("Milo", "New Haven, CT", 2, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/47813657-9b31-49d9-a2df-85814af71b11/image/a07e2513-d08f-4951-a143-0bfe35911493.jpg?versionId=_uBTMyIwKkexYFNCKSiWPjpI2uiHx761&bust=1711924306&width=1080"),
("Willow", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/f3b76642-3c5a-4f19-b77c-85b6bc9fc6a9/image/1ce70de4-4c4e-4e09-80bb-4d109e4c8ada.jpg?versionId=5WQG1jeMfStuZy3W4PKSedu4lVz4Fk8f&bust=1715368362&width=1080"),
("Juju", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/0dfba5a3-4ee4-4f23-82f9-9109b374505f/image/b6bfdd62-5fa2-422e-ae38-0650d3d19e6c.jpg?versionId=vcRiI4_rj3jLWL3GjsmIpA_.S6.w1oGV&bust=1712031792&width=1080"),
("Poppy", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/4cd6bc44-486d-4cae-91e9-48139a40b4f9/image/20bc6463-9c4f-4766-834b-75c1fb5fef1e.jpg?versionId=34LSL7.IHA8TeRKX1OAbpoWXPrRI2GYJ&bust=1711907393&width=1080"),
("Whiskers", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/f344d08c-0fa6-431c-8534-992c2eb3df4e/image/628c2d93-00d2-4b23-ac8b-ce04a5f4a824.jpeg?versionId=af2FU4pG0a_yeRto9b.CBXNafLG0VLNE&bust=1744825158&width=1080"),
("Misty", "New Haven, CT", 1, "cat", "https://dl5zpyw5k3jeb.cloudfront.net/photos/pets/75040243/1/?bust=1747022497&width=1080"),
("Fluffy", "New Haven, CT", 1, "cat", "https://dbw3zep4prcju.cloudfront.net/animal/d244161d-1ab7-47d3-8edc-d3a907389b11/image/6d1b57df-d0f3-43c0-b618-ad125f972291.jpg?versionId=Va83SvrzuyP2Nq6z9mxSbv271sciCQUq&bust=1719262295&width=1080");

insert into pets (name, location, age, pet_type, url) values
("Gizmo", "New Haven, CT", 1, "ferret","https://dbw3zep4prcju.cloudfront.net/animal/eb921601-a92f-4eed-8134-bc8da320c414/image/63ed8a5c-afa7-4d72-a414-fe5afb54537c.jpg?versionId=vsp9Guj.5VwjqF5iicCV3bdganYDszDY&bust=1732164577&width=1080"),
("Noodle", "New Haven, CT", 5, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/e900d3c8-92b3-4d26-a36d-40852d42a56e/image/fe50977a-7ec6-4ef2-9443-ff38f55c6ab8.jpg?versionId=l4YdaxB7dq26YoA34oz1V2vrr3XT_zUZ&bust=1712656848&width=1080"),
("Pepper", "New Haven, CT", 2, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/b063ce96-f24e-4830-a075-68cc4da19ab2/image/3c8519ce-d4f4-4c0a-8b09-1443fc75bc54.jpg?versionId=M8oI8an01og8vT2fUVjEU18q_yOb6_qc&bust=1732165115&width=1080"),
("Ziggy", "New Haven, CT", 3, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/0fec9d00-d8a6-4ccd-b81a-1708ff326a9d/image/611019c2-4a04-4122-aac0-dc6910165259.jpg?versionId=JIg5SvL2.5O_ed7dUakmC30eaPjmQuUm&bust=1731526680&width=1080"),
("Bandit", "New Haven, CT", 1, "ferret", "https://dl5zpyw5k3jeb.cloudfront.net/photos/pets/54795593/1/?bust=1646104872&width=1080"),
("Cece", "New Haven, CT", 1, "ferret", "https://dl5zpyw5k3jeb.cloudfront.net/photos/pets/61645864/1/?bust=1679868926&width=1080"),
("Wiggles", "New Haven, CT", 1, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/dc80b3e7-51b4-4aa2-b2f1-b4567978d27c/image/28ae9e7d-bc9f-49c0-abb4-f5dc9fefc573.jpg?versionId=mLoNbenIIpEA4Ns2F.7qtsgppYq4hVTk&bust=1732163855&width=1080"),
("Georgie", "New Haven, CT", 1, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/a70cdc2a-c779-460f-a129-1d96666e5462/image/9a079a74-c0e8-46dd-98b5-e65443826091.jpg?versionId=QqSjpLIMJStJ71.7QjLbP8hdQzvqoPW6&bust=1712602516&width=1080"),
("Paul", "New Haven, CT", 1, "ferret", "https://dbw3zep4prcju.cloudfront.net/animal/bb9d3535-b895-4723-b98e-269e52f46aaf/image/5b245fb4-ebda-48bf-8980-93ea6d51de0c.jpg?versionId=I4WEDFURWlSAjdPNP9GDgtF8foc_kdz1&bust=1712625073&width=1080");

insert into pets (name, location, age, pet_type, url) values
("Daisy", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/408104b7-6d9b-4256-8ab7-9a1f22157049/image/0be09454-3366-4ff8-ba41-8da4f01e168d.jpg?versionId=n90eDUV830a2E8GZLhlgmboCOwr6xv2z&bust=1713292831&width=1080"),
("Bella", "New Haven, CT", 5, "bunny", "https://dl5zpyw5k3jeb.cloudfront.net/photos/pets/76025685/1/?bust=1744981103&width=1080"),
("Bugs", "New Haven, CT", 2, "bunny",  "https://dbw3zep4prcju.cloudfront.net/animal/2f810928-38b9-4395-83ab-95c7b4603ed4/image/dc36a06b-5695-49c7-aa41-8639bf93ce2d.jpg?versionId=JdbEdAEXIm4_Ehh7Pnp4VKwu1HW4HDlu&bust=1735187024&width=1080"),
("Coco", "New Haven, CT", 3, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/b0499739-f934-4c36-9cbc-23c27e12884b/image/c1aa29d0-96ff-4ff9-8379-114eb2b2b4b2.jpg?versionId=HVfjG4dGTNlEZV0r_mdoEYdazD7_pyWX&bust=1735185778&width=1080"),
("Peanut", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/d9f064a3-7b96-45e4-8473-1406fc7f1fd0/image/eba1d60d-d59b-4b30-b0cf-d278ce74ac36.jpg?versionId=_yZM6Cn5wgCPZwqx44XosgFMARQevIIJ&bust=1738806103&width=1080"),
("Snowball", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/55fdf427-b9fc-4b69-9769-54abf1013912/image/39c1e033-9d98-45bf-8328-3793933a3e14.jpg?versionId=gUq37mHiVDvs9MJ4BPgJmap2tNPlCt5p&bust=1741796594&width=1080"),
("Dutch", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/ae097845-8534-4513-8cdb-9c4c07a7f08f/image/c051ff97-26c0-4e38-a82c-bb401e4a0796.jpg?versionId=Cdo7uCc6ZXCh6f9g0dPWhYu9Wkj6NUWq&bust=1735185673&width=1080"),
("Angela", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/bbf439f7-8a25-44ab-b11b-7adb4f7b3c3b/image/729c5a89-94dd-4d94-a769-47af389a17d9.jpg?versionId=YwTxTsTKn3H2GYhv6yjJz1c8fa5dd_0d&bust=1746041383&width=1080"),
("Michael Jackson", "New Haven, CT", 1, "bunny", "https://dbw3zep4prcju.cloudfront.net/animal/ae097845-8534-4513-8cdb-9c4c07a7f08f/image/38f84554-e30e-4e71-bc9a-a461a2cef8a3.jpg?versionId=xFv94JBF0nk1IYy8rVxAivLbsq3Q76.7&bust=1735185672&width=1080");