ALTER TABLE dbo.ProductReview
ADD ReviewVector VECTOR(1536);
GO

UPDATE r
SET ReviewVector =
AI_GENERATE_EMBEDDINGS(
    r.ReviewTitle + ': ' + r.ReviewText
    USE MODEL my_embedding_model
)
FROM dbo.ProductReview r
WHERE ReviewVector IS NULL;
GO

SELECT
COUNT(*) AS TotalReviews,
COUNT(ReviewVector) AS ReviewsWithEmbeddings
FROM dbo.ProductReview;
GO