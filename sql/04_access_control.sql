-- Run as a MySQL administrator; example roles, not actual user accounts.
CREATE ROLE IF NOT EXISTS 'library_reader','library_finance','library_staff';
GRANT SELECT ON library_portfolio.catalogue TO 'library_reader';
GRANT SELECT ON library_portfolio.catalogue TO 'library_finance';
GRANT SELECT, UPDATE ON library_portfolio.membership_payment TO 'library_finance';
GRANT SELECT ON library_portfolio.penalty TO 'library_finance';
GRANT SELECT ON library_portfolio.loan TO 'library_finance';
GRANT UPDATE (paid) ON library_portfolio.loan TO 'library_finance';
GRANT SELECT, INSERT, UPDATE, DELETE ON library_portfolio.* TO 'library_staff';
