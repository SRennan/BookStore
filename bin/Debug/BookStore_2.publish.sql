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
PRINT N'Creando Tabla [dbo].[book_language]...';


GO
CREATE TABLE [dbo].[book_language] (
    [language_id]   INT          NOT NULL,
    [language_code] VARCHAR (8)  NULL,
    [language_name] VARCHAR (50) NULL,
    [rowversion]    TIMESTAMP    NOT NULL,
    CONSTRAINT [pk_language] PRIMARY KEY CLUSTERED ([language_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[country]...';


GO
CREATE TABLE [dbo].[country] (
    [country_id]   INT           NOT NULL,
    [country_name] VARCHAR (200) NULL,
    [rowversion]   TIMESTAMP     NOT NULL,
    CONSTRAINT [pk_country] PRIMARY KEY CLUSTERED ([country_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[cust_order]...';


GO
CREATE TABLE [dbo].[cust_order] (
    [order_id]           INT       IDENTITY (1, 1) NOT NULL,
    [order_date]         DATETIME  NULL,
    [customer_id]        INT       NULL,
    [shipping_method_id] INT       NULL,
    [dest_address_id]    INT       NULL,
    [rowversion]         TIMESTAMP NOT NULL,
    CONSTRAINT [pk_custorder] PRIMARY KEY CLUSTERED ([order_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[customer]...';


GO
CREATE TABLE [dbo].[customer] (
    [customer_id] INT           NOT NULL,
    [first_name]  VARCHAR (200) NULL,
    [last_name]   VARCHAR (200) NULL,
    [email]       VARCHAR (350) NULL,
    [rowversion]  TIMESTAMP     NOT NULL,
    CONSTRAINT [pk_customer] PRIMARY KEY CLUSTERED ([customer_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[customer_address]...';


GO
CREATE TABLE [dbo].[customer_address] (
    [customer_id] INT       NOT NULL,
    [address_id]  INT       NOT NULL,
    [status_id]   INT       NULL,
    [rowversion]  TIMESTAMP NOT NULL,
    CONSTRAINT [pk_custaddr] PRIMARY KEY CLUSTERED ([customer_id] ASC, [address_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[order_history]...';


GO
CREATE TABLE [dbo].[order_history] (
    [history_id]  INT       IDENTITY (1, 1) NOT NULL,
    [order_id]    INT       NULL,
    [status_id]   INT       NULL,
    [status_date] DATETIME  NULL,
    [rowversion]  TIMESTAMP NOT NULL,
    CONSTRAINT [pk_orderhist] PRIMARY KEY CLUSTERED ([history_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[order_line]...';


GO
CREATE TABLE [dbo].[order_line] (
    [line_id]    INT            IDENTITY (1, 1) NOT NULL,
    [order_id]   INT            NULL,
    [book_id]    INT            NULL,
    [price]      DECIMAL (5, 2) NULL,
    [rowversion] TIMESTAMP      NOT NULL,
    CONSTRAINT [pk_orderline] PRIMARY KEY CLUSTERED ([line_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[order_status]...';


GO
CREATE TABLE [dbo].[order_status] (
    [status_id]    INT          NOT NULL,
    [status_value] VARCHAR (20) NULL,
    [rowversion]   TIMESTAMP    NOT NULL,
    CONSTRAINT [pk_orderstatus] PRIMARY KEY CLUSTERED ([status_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Creando Tabla [dbo].[publisher]...';


GO
CREATE TABLE [dbo].[publisher] (
    [publisher_id]   INT           NOT NULL,
    [publisher_name] VARCHAR (400) NULL,
    [rowversion]     TIMESTAMP     NOT NULL,
    CONSTRAINT [pk_publisher] PRIMARY KEY CLUSTERED ([publisher_id] ASC) ON [PRIMARY]
) ON [PRIMARY];


GO
PRINT N'Actualización completada.';


GO
