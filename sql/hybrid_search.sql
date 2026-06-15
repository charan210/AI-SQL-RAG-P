DECLARE @searchText NVARCHAR(1000) =
'durable tires for rough terrain';

DECLARE @searchVector VECTOR(1536);

SELECT @searchVector =
AI_GENERATE_EMBEDDINGS(
    @searchText
    USE MODEL my_embedding_model
);

WITH keyword_search AS
(
    SELECT TOP 50
        r.ReviewID,
        RANK() OVER
        (
            ORDER BY ft.[RANK] DESC
        ) AS keyword_rank
    FROM dbo.ProductReview r
    INNER JOIN FREETEXTTABLE
    (
        dbo.ProductReview,
        (ReviewTitle,ReviewText),
        @searchText
    ) ft
    ON r.ReviewID = ft.[KEY]
)
SELECT *
FROM keyword_search;
GO