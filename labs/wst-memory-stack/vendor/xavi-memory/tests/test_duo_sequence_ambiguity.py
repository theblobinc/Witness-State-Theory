from xavi_memory.duo_sequence_ambiguity import token_sequence_ambiguity


def test_independent_rotating_modulus_history_count():
    result = token_sequence_ambiguity(["1A", "1Aa", "1Aaa"], max_modulus=20)
    assert result["modulusHistories"]["exact"] == "1000"
    assert result["decodedCountSequences"]["exact"] == "100"
    assert result["authority"] is False


def test_shared_modulus_constant_vector_collapse():
    changing = token_sequence_ambiguity(["1A", "1Aa"], max_modulus=20, mode="shared")
    assert changing["modulusHistories"]["exact"] == "10"
    assert changing["decodedCountSequences"]["exact"] == "10"
    constant = token_sequence_ambiguity(["1A", "2A"], max_modulus=20, mode="shared")
    assert constant["modulusHistories"]["exact"] == "9"
    assert constant["decodedCountSequences"]["exact"] == "1"


def test_large_history_count_is_decimal_exact():
    result = token_sequence_ambiguity(["1a"] * 30, max_modulus=100)
    assert result["modulusHistories"]["exact"] == "1" + "0" * 60
    assert result["modulusHistories"]["safeNumber"] is None
