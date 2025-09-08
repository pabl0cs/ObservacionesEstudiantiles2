/*==============================================================*/
/* DBMS name:      Sybase SQL Anywhere 12                       */
/* Created on:     18-08-2025 11:00:33                          */
/*==============================================================*/

/*==============================================================*/
/* Table: ESTUDIANTE                                            */
/*==============================================================*/
create table ESTUDIANTE 
(
   ID_ESTUDIANTE        integer                        not null AUTO_INCREMENT,
   NOMBRE_ESTUDIANTE    char(15)                       not null,
   APELLIDO1_ESTUDIANTE char(15)                       not null,
   APELLIDO2_ESTUDIANTE char(15)                       not null,
   RUT_ESTUDIANTE       varchar(14)                    not null,
   CURSO                varchar(5)                     not null,
   constraint PK_ESTUDIANTE primary key (ID_ESTUDIANTE)
);

/*==============================================================*/
/* Index: ESTUDIANTE_PK                                         */
/*==============================================================*/
create unique index ESTUDIANTE_PK on ESTUDIANTE (
ID_ESTUDIANTE ASC
);

/*==============================================================*/
/* Table: OBSERVACIONES                                         */
/*==============================================================*/
create table OBSERVACIONES 
(
   OBSERVACION_ID       integer                        not null AUTO_INCREMENT,
   ID_ESTUDIANTE        integer                        not null,
   ID_PROFESOR          integer                        not null,
   FECHA_OBSERVACION    timestamp                      not null,
   OBSERVACION          varchar(200)                   not null,
   INDICADOR            varchar(20)                    not null,
   constraint PK_OBSERVACIONES primary key (OBSERVACION_ID, ID_ESTUDIANTE, ID_PROFESOR)
);

/*==============================================================*/
/* Index: OBSERVACIONES_PK                                      */
/*==============================================================*/
create unique index OBSERVACIONES_PK on OBSERVACIONES (
OBSERVACION_ID ASC,
ID_ESTUDIANTE ASC,
ID_PROFESOR ASC
);

/*==============================================================*/
/* Index: OBSERVACIONES2_FK                                     */
/*==============================================================*/
create index OBSERVACIONES2_FK on OBSERVACIONES (
ID_PROFESOR ASC
);

/*==============================================================*/
/* Index: OBSERVACIONES_FK                                      */
/*==============================================================*/
create index OBSERVACIONES_FK on OBSERVACIONES (
ID_ESTUDIANTE ASC
);

/*==============================================================*/
/* Table: PROFESOR                                              */
/*==============================================================*/
create table PROFESOR 
(
   ID_PROFESOR          integer                        not null AUTO_INCREMENT,
   NOMBRE_PROFESOSR     char(45)                       not null,
   ASIGNATURA_PROFESOR  char(25)                       not null,
   CORREO_PROFESOR      varchar(35)                    not null,
   PASSWORD_PROFESOR    varchar(160)                   not null,
   TIPO                 varchar(30)                    not null,
   constraint PK_PROFESOR primary key (ID_PROFESOR)
);

/*==============================================================*/
/* Index: PROFESOR_PK                                           */
/*==============================================================*/
create unique index PROFESOR_PK on PROFESOR (
ID_PROFESOR ASC
);

alter table OBSERVACIONES
   add constraint FK_OBSERVAC_OBSERVACI_ESTUDIAN foreign key (ID_ESTUDIANTE)
      references ESTUDIANTE (ID_ESTUDIANTE)
      on update restrict
      on delete restrict;

alter table OBSERVACIONES
   add constraint FK_OBSERVAC_OBSERVACI_PROFESOR foreign key (ID_PROFESOR)
      references PROFESOR (ID_PROFESOR)
      on update restrict
      on delete restrict;

