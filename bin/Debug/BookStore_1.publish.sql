/*
Script de implementación para Prueba

Una herramienta generó este código.
Los cambios realizados en este archivo podrían generar un comportamiento incorrecto y se perderán si
se vuelve a generar el código.
*/

GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;

SET NUMERIC_ROUNDABORT OFF;


GO
:setvar DatabaseName "Prueba"
:setvar DefaultFilePrefix "Prueba"
:setvar DefaultDataPath "C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\"
:setvar DefaultLogPath "C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\"

GO
:on error exit
GO
/*
Detectar el modo SQLCMD y deshabilitar la ejecución del script si no se admite el modo SQLCMD.
Para volver a habilitar el script después de habilitar el modo SQLCMD, ejecute lo siguiente:
SET NOEXEC OFF; 
*/
:setvar __IsSqlCmdEnabled "True"
GO
IF N'$(__IsSqlCmdEnabled)' NOT LIKE N'True'
    BEGIN
        PRINT N'El modo SQLCMD debe estar habilitado para ejecutar correctamente este script.';
        SET NOEXEC ON;
    END


GO
USE [$(DatabaseName)];


GO
PRINT N'Creando Tabla [dbo].[address_status]...';


GO
CREATE TABLE [dbo].[address_status] (
    [status_id]      INT          NOT NULL,
    [address_status] VARCHAR (30) NULL,
    [rowversion]     TIMESTAMP    NOT NULL,
    CONSTRAINT [pk_addr_status] PRIMARY KEY CLUSTERED ([status_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[author]...';


GO
CREATE TABLE [dbo].[author] (
    [author_id]   INT           NOT NULL,
    [author_name] VARCHAR (400) NULL,
    [rowversion]  TIMESTAMP     NOT NULL,
    CONSTRAINT [pk_author] PRIMARY KEY CLUSTERED ([author_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[book]...';


GO
CREATE TABLE [dbo].[book] (
    [book_id]          INT           NOT NULL,
    [title]            VARCHAR (400) NULL,
    [isbn13]           VARCHAR (13)  NULL,
    [language_id]      INT           NULL,
    [num_pages]        INT           NULL,
    [publication_date] DATE          NULL,
    [publisher_id]     INT           NULL,
    [rowversion]       TIMESTAMP     NOT NULL,
    CONSTRAINT [pk_book] PRIMARY KEY CLUSTERED ([book_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[book_author]...';


GO
CREATE TABLE [dbo].[book_author] (
    [book_id]    INT       NOT NULL,
    [author_id]  INT       NOT NULL,
    [rowversion] TIMESTAMP NOT NULL,
    CONSTRAINT [pk_bookauthor] PRIMARY KEY CLUSTERED ([book_id] ASC, [author_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Actualización completada.';


GO
