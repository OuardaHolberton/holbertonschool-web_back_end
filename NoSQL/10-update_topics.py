#!/usr/bin/env python3
"""
Update the topics of a school document in a MongoDB collection
"""


def update_topics(mongo_collection, name, topics):
    """Change all topics of the school documents matching the given name.
    """
    mongo_collection.update_many(
        {"name": name},
        {"$set": {"topics": topics}}
    )
