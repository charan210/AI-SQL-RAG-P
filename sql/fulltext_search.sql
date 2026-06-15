-- CONTAINS

SELECT TOP 10
ReviewTitle,
ReviewText,
Rating
FROM dbo.ProductReview
WHERE CONTAINS(ReviewText,'puncture');
GO

-- FREETEXT

SELECT TOP 10
ReviewTitle,
ReviewText,
Rating
FROM dbo.ProductReview
WHERE FREETEXT(
    ReviewText,
    'warm gloves for winter riding'
);
GO