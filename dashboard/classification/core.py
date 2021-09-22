# library
import pandas as pd
import string
import pickle
import numpy as np
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.feature_extraction.text import TfidfTransformer
from sklearn.naive_bayes import MultinomialNB
from sklearn.model_selection import train_test_split
from nltk.corpus import stopwords
from string import digits
from sklearn import metrics
from sklearn.metrics import accuracy_score, recall_score, classification_report
from dashboard.models import Report

# Dataset
news_data = pd.read_csv("staticfiles/data/mk_dataset.csv") # read data
del news_data['Unnamed: 0'] # menghapus kolom indeks panda
# count_news_data = (len(news_data)) # returns the number of items in an object
news_data=news_data[~news_data['post_content'].duplicated()] # remove the duplicate using duplicated() function
news_data=news_data.reset_index(drop=True)
new_count_news_data = (len(news_data))
post_content = news_data.post_content
new_sentence = [word.lower() for word in post_content] # lower case process using lower() function
string.punctuation
new_sentences = []

for words in new_sentence:
    for punctuation in string.punctuation:
        words = words.replace(punctuation, "") # remove punctuation
    for number in '1234567890':
        words = words.replace(number, "") # remove number
    new_sentences.append(words)

# word vector - Assign a unique number to each word as: also known as "Tokenize"
count_vect = CountVectorizer(stop_words=stopwords.words('indonesian')) #stopword kata yang di abaikan
X_train_counts = count_vect.fit_transform(news_data.post_content)

# save word vector
pickle.dump(count_vect.vocabulary_, open("staticfiles/data/count_vector.pkl","wb"))

# transform word vector to tfidf
tfidf_transformer = TfidfTransformer(use_idf=True)
X_train_tfidf = tfidf_transformer.fit_transform(X_train_counts)

print_tfidf = pd.DataFrame(X_train_tfidf[0].T.todense(), index=count_vect.get_feature_names(),columns=["TF-IDF"])
print_tfidf = print_tfidf.sort_values('TF-IDF', ascending=False)


#save tfidf
pickle.dump(tfidf_transformer, open("staticfiles/data/tfidf.pkl", "wb"))

clf = MultinomialNB()
X_train, X_test, y_train, y_test = train_test_split(X_train_tfidf, news_data.ref_id, test_size=0.25, random_state=0) # use 0.25% of data for test   
clf.fit(X_train_tfidf, news_data.ref_id)

#save model
pickle.dump(clf, open("staticfiles/data/nb_model.pkl", "wb"))

predicted = clf.predict(X_test)
result_nb = pd.DataFrame( {'true_ref_id': y_test, 'predicted_ref_id': predicted} ) # compare the actual category and prediction category
result_nb.to_csv('staticfiles/data/result_nb.csv', sep = ',') # save the result to the file csv


def classification(input_text):
    category_list = ["teknologi", "pariwisata", "hiburan", "olahraga", "internasional"]
    docs_news_raw = input_text
    docs_news = [docs_news_raw]
    
    #load model
    load_vect = CountVectorizer(vocabulary=pickle.load(open("staticfiles/data/count_vector.pkl", "rb")))
    load_tfidf = pickle.load(open("staticfiles/data/tfidf.pkl", "rb"))
    load_model_nb = pickle.load(open("staticfiles/data/nb_model.pkl", "rb"))

    X_new_counts = load_vect.transform(docs_news)
    X_new_tfidf = load_tfidf.transform(X_new_counts)
    predicted_nb = load_model_nb.predict(X_new_tfidf)
    category_report = category_list[predicted_nb[0]]

    #save to report db
    save_db = Report(category=category_report, content=docs_news_raw)
    save_db.save()

    return category_report

#confusion matrix
def report_cf():
    confusion_matrix = metrics.confusion_matrix(y_test, predicted)
    return confusion_matrix

# akurasi
def report_acc():
    y_pred = clf.predict(X_test)
    accuracy = accuracy_score(y_test, y_pred) * 100
    return accuracy

def report_rcs():
    y_pred = clf.predict(X_test)
    rcs_score = recall_score(y_test, y_pred, average='macro')
    return rcs_score
def report_classification():
    category_list = ["teknologi", "pariwisata", "hiburan", "olahraga", "internasional"]
    y_pred = clf.predict(X_test)
    report_cls = classification_report(y_test, y_pred, target_names=category_list)
    return report_cls