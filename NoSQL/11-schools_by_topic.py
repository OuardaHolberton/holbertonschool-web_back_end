#!/usr/bin/env python3
"""
Find the schools having a specific topic in a MongoDB collection
"""


def schools_by_topic(mongo_collection, topic):
    """Return the list of schools whose topics contain the given topic.
    """
    return list(mongo_collection.find({"topics": topic}))
