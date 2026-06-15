DECLARE @searchText NVARCHAR(1000) =
'comfortable bike seat for long rides';

DECLARE @searchVector VECTOR(1536);

SELECT @searchVector =
AI_GENERATE_EMBEDDINGS(
    @searchText
    USE MODEL my_embedding_model
);

SELECT TOP 5
ReviewTitle,
ReviewText,
Rating,
VECTOR_DISTANCE(
    'cosine',
    @searchVector,
    ReviewVector
) AS Distance
FROM dbo.ProductReview
ORDER BY Distance;
GO