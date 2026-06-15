DECLARE @userQuestion NVARCHAR(1000) =
'Which bike is best for long distance touring?';

DECLARE @context NVARCHAR(MAX);

SET @context =
(
    SELECT TOP 3
        ReviewTitle,
        ReviewText,
        Rating
    FROM dbo.ProductReview
    FOR JSON PATH
);

DECLARE @payload NVARCHAR(MAX);

SET @payload =
JSON_OBJECT
(
    'messages':
    JSON_ARRAY
    (
        JSON_OBJECT
        (
            'role','system',
            'content',
            'You are a product assistant. Use only provided information.'
        ),
        JSON_OBJECT
        (
            'role','user',
            'content',
            'Context: ' + @context +
            CHAR(10) +
            'Question: ' + @userQuestion
        )
    ),
    'temperature',0.5,
    'max_tokens',500
);

SELECT @payload;
GO