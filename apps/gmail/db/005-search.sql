-- The default search no longer names `category:primary`: a mailbox with
-- Gmail's tabs turned off has mail in no category at all, so that search
-- matched none of it and Replies answered nothing there. A person on the old
-- default moves to the new one (DEFAULT_SEARCH, steps/_replies.ts); a search
-- a person wrote themselves stays as it is.
UPDATE people
SET search = 'in:inbox to:me -category:promotions -category:social -category:updates -category:forums'
WHERE search = 'in:inbox category:primary to:me';
