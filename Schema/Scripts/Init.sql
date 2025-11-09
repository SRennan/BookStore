ALTER TABLE [dbo].[address]  WITH CHECK ADD  CONSTRAINT [fk_addr_ctry] FOREIGN KEY([country_id])
REFERENCES [dbo].[country] ([country_id])
GO
ALTER TABLE [dbo].[address] CHECK CONSTRAINT [fk_addr_ctry]
GO
ALTER TABLE [dbo].[book]  WITH CHECK ADD  CONSTRAINT [fk_book_lang] FOREIGN KEY([language_id])
REFERENCES [dbo].[book_language] ([language_id])
GO
ALTER TABLE [dbo].[book] CHECK CONSTRAINT [fk_book_lang]
GO
ALTER TABLE [dbo].[book]  WITH CHECK ADD  CONSTRAINT [fk_book_pub] FOREIGN KEY([publisher_id])
REFERENCES [dbo].[publisher] ([publisher_id])
GO
ALTER TABLE [dbo].[book] CHECK CONSTRAINT [fk_book_pub]
GO
ALTER TABLE [dbo].[book_author]  WITH CHECK ADD  CONSTRAINT [fk_ba_author] FOREIGN KEY([author_id])
REFERENCES [dbo].[author] ([author_id])
GO
ALTER TABLE [dbo].[book_author] CHECK CONSTRAINT [fk_ba_author]
GO
ALTER TABLE [dbo].[book_author]  WITH CHECK ADD  CONSTRAINT [fk_ba_book] FOREIGN KEY([book_id])
REFERENCES [dbo].[book] ([book_id])
GO
ALTER TABLE [dbo].[book_author] CHECK CONSTRAINT [fk_ba_book]
GO
ALTER TABLE [dbo].[cust_order]  WITH CHECK ADD  CONSTRAINT [fk_order_addr] FOREIGN KEY([dest_address_id])
REFERENCES [dbo].[address] ([address_id])
GO
ALTER TABLE [dbo].[cust_order] CHECK CONSTRAINT [fk_order_addr]
GO
ALTER TABLE [dbo].[cust_order]  WITH CHECK ADD  CONSTRAINT [fk_order_cust] FOREIGN KEY([customer_id])
REFERENCES [dbo].[customer] ([customer_id])
GO
ALTER TABLE [dbo].[cust_order] CHECK CONSTRAINT [fk_order_cust]
GO
ALTER TABLE [dbo].[cust_order]  WITH CHECK ADD  CONSTRAINT [fk_order_ship] FOREIGN KEY([shipping_method_id])
REFERENCES [dbo].[shipping_method] ([method_id])
GO
ALTER TABLE [dbo].[cust_order] CHECK CONSTRAINT [fk_order_ship]
GO
ALTER TABLE [dbo].[customer_address]  WITH CHECK ADD  CONSTRAINT [fk_ca_addr] FOREIGN KEY([address_id])
REFERENCES [dbo].[address] ([address_id])
GO
ALTER TABLE [dbo].[customer_address] CHECK CONSTRAINT [fk_ca_addr]
GO
ALTER TABLE [dbo].[customer_address]  WITH CHECK ADD  CONSTRAINT [fk_ca_cust] FOREIGN KEY([customer_id])
REFERENCES [dbo].[customer] ([customer_id])
GO
ALTER TABLE [dbo].[customer_address] CHECK CONSTRAINT [fk_ca_cust]
GO
ALTER TABLE [dbo].[customer_address]  WITH CHECK ADD  CONSTRAINT [fk_customer_address_addres_status_id] FOREIGN KEY([status_id])
REFERENCES [dbo].[address_status] ([status_id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[customer_address] CHECK CONSTRAINT [fk_customer_address_addres_status_id]
GO
ALTER TABLE [dbo].[order_history]  WITH CHECK ADD  CONSTRAINT [fk_oh_order] FOREIGN KEY([order_id])
REFERENCES [dbo].[cust_order] ([order_id])
GO
ALTER TABLE [dbo].[order_history] CHECK CONSTRAINT [fk_oh_order]
GO
ALTER TABLE [dbo].[order_history]  WITH CHECK ADD  CONSTRAINT [fk_oh_status] FOREIGN KEY([status_id])
REFERENCES [dbo].[order_status] ([status_id])
GO
ALTER TABLE [dbo].[order_history] CHECK CONSTRAINT [fk_oh_status]
GO
ALTER TABLE [dbo].[order_line]  WITH CHECK ADD  CONSTRAINT [fk_ol_book] FOREIGN KEY([book_id])
REFERENCES [dbo].[book] ([book_id])
GO
ALTER TABLE [dbo].[order_line] CHECK CONSTRAINT [fk_ol_book]
GO
ALTER TABLE [dbo].[order_line]  WITH CHECK ADD  CONSTRAINT [fk_ol_order] FOREIGN KEY([order_id])
REFERENCES [dbo].[cust_order] ([order_id])
GO
ALTER TABLE [dbo].[order_line] CHECK CONSTRAINT [fk_ol_order]
GO
