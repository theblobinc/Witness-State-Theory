from xavi_memory.faculty import ObserverFaculty, ObserverProfile


def test_faculty_digest_is_deterministic_and_generation_changes():
    a = ObserverFaculty([ObserverProfile(observer_id="a", endpoint="http://a")])
    b = ObserverFaculty([ObserverProfile(observer_id="a", endpoint="http://a")])
    c = ObserverFaculty([ObserverProfile(observer_id="b", endpoint="http://b")])
    assert a.digest() == b.digest()
    assert a.status()["generation"] == b.status()["generation"]
    assert a.digest() != c.digest()
