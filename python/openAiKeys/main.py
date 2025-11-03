import os
from dotenv import load_dotenv

from openai import OpenAI


from fastapi import FastAPI, Request
from pydantic import BaseModel

from langchain_community.vectorstores import FAISS
# from langchain_community.embeddings import OpenAIEmbeddings


# from langchain.chat_models import ChatOpenAI
# from langchain.chains import RetrievalQA
# from langchain.document_loaders import TextLoader
# from langchain.text_splitter import CharacterTextSplitter

from langchain_community.document_loaders import CSVLoader

# app = FastAPI()



def openAI():
    client = OpenAI(
        api_key = os.getenv("OPENAI_API_KEY")
    )

    completion = client.chat.completions.create(
        model="gpt-4o-mini",
        store=True,
        messages=[
            {"role": "user", "content": "write a about c++ program that prints 'Hello, World!' to the console."}
     ]
    )
    return completion




def faq_document_loader(file_path = "faq.csv"):
    if not file_path.endswith(".csv"):
        raise ValueError("File must be a CSV file.")
    
    with open(file_path, "r") as f:
        header = f.readline()
        if not header:
            raise ValueError("File must contain a header.")
        if "prompt" not in header or "response" not in header:
            raise ValueError("Your file doesn't contain the required columns.")
    
    loader = CSVLoader(
        file_path=file_path,
        source_column="prompt",
    )
    data = loader.load()
    return data



def convert_into_embeddings(data):
    # Dummy embedding: just assign a list of zeros for each document
    class DummyRetriever:
        def invoke(self, query):
            # Always returns a dummy context for testing
            # Return a list of dummy Document objects as context
            from langchain_core.documents import Document
            return [Document(page_content="No real context, this is a dummy retriever.")]

        def with_config(self, *args, **kwargs):
            # Just return self for chaining
            return self

    class DummyVectorStore:
        def __init__(self, data):
            self.data = data
            self.embeddings = [[0.0] * 10 for _ in data]  # 10-dim zero vector

        def __repr__(self):
            return f"<DummyVectorStore: {len(self.data)} docs, {len(self.embeddings[0])} dims>"

        def as_retriever(self):
            print("Using dummy retriever (no real retrieval).")
            return DummyRetriever()

    print("Using dummy embeddings (no OpenAI API calls).")
    return DummyVectorStore(data)


def convert_into_openai_embeddings(data):
    
    embeddings = OpenAIEmbeddings(
        openai_api_key=os.environ["OPENAI_API_KEY"]
    )
    vectorstore = FAISS.from_documents(data, embeddings)
    return vectorstore


from langchain_openai import ChatOpenAI, OpenAIEmbeddings
from langchain.chains import create_retrieval_chain
from langchain.chains.combine_documents import create_stuff_documents_chain
from langchain_core.prompts import ChatPromptTemplate


def getAnswer_openai(data, query):
    load_dotenv()


    llm = ChatOpenAI(
        model= "gpt-4o-mini", #"gpt-3.5-turbo",  # or "gpt-4o", etc.
        temperature=0.5,
        openai_api_key=os.environ["OPENAI_API_KEY"]
    )

    vectorstore = convert_into_openai_embeddings(data)
    # vectorstore = convert_into_embeddings(data)

    print(f"Vector Store Created: {vectorstore}")

    retriever = vectorstore.as_retriever()

    system_prompt = (
        "Use the given context to answer the question. "
        "If you don't know the answer, say you don't know. "
        "Context: {context}"
    )

    prompt = ChatPromptTemplate.from_messages([
        ("system", system_prompt),
        ("human", "{input}"),
    ])

    question_answer_chain = create_stuff_documents_chain(llm, prompt)
    chain = create_retrieval_chain(retriever, question_answer_chain)

    result = chain.invoke({"input": query})
    return result['answer']

if __name__ == '__main__':
    print("Hello, World!")
    load_dotenv()  # Load environment variables from .env file

    # print(openAI())

    faqData = faq_document_loader()
    print(f"FAQ Data Loaded: {faqData}")
    # faqVectorStore = convert_into_openai_embeddings(faqData)
    # print(f"FAQ Vector Store Created: {faqVectorStore}")

    # faqVectorStore = convert_into_embeddings(faqData)  # Calls the function
    # print(f"FAQ Vector Store Created: {faqVectorStore}")


    faqvectorstore = convert_into_openai_embeddings(faqData)
    print(f"FAQ Vector Store Created: {faqvectorstore}")
    # Example query
    query = "How do I clear cache?"
    # answer = getAnswer_openai(faqData, query)
    # print(f"Answer: {answer}")

    # print(f"OpenAI Response: {openAI()}") 