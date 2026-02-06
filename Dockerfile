# Step 1: Base image
FROM python:3.10-slim

# Step 2: Working directory
WORKDIR /app

# Step 3: Copy application file
COPY app.py /app

# Step 4: Copy ML model file
COPY spam_classifier_model.pkl /app

# Step 5: Copy vectorizer file
COPY tfidf_vectorizer.pkl /app

# Step 6: Copy templates folder
COPY templates /app/templates

# Step 7: Install required libraries
RUN pip install --no-cache-dir flask scikit-learn joblib

# Step 8: Expose port
EXPOSE 5000

# Step 9: Start the app
CMD ["python", "app.py"]
