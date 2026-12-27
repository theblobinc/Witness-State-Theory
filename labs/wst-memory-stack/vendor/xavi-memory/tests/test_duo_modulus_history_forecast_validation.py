from xavi_memory.duo_modulus_history_forecast_validation import modulus_history_forecast_validation


def test_holdout_confirmation_block_and_refutation():
    linear=modulus_history_forecast_validation([3,5,7,9],max_modulus=10)
    assert linear["validationStatus"] == "confirmed"
    assert linear["predictedHoldoutModuli"] == [9]
    blocked=modulus_history_forecast_validation([3,5,7],max_modulus=10)
    assert blocked["validationStatus"] == "blocked"
    refuted=modulus_history_forecast_validation([3,5,8],max_modulus=10,allow_interpolation_only_train=True)
    assert refuted["validationStatus"] == "refuted"
    assert refuted["predictedHoldoutModuli"] == [7]
