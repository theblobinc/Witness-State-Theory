from xavi_memory.duo_modulus_history_forecast import modulus_history_forecast


def test_validated_and_interpolation_only_forecasts():
    linear = modulus_history_forecast([3, 5, 7], min_modulus=1, max_modulus=10, forecast_steps=3)
    assert linear["forecastModuli"] == [9, 1, 3]
    assert linear["predictiveOrderValidated"] is True
    blocked = modulus_history_forecast([3, 5], min_modulus=1, max_modulus=10, forecast_steps=2)
    assert blocked["forecastAllowed"] is False
    assumed = modulus_history_forecast([3, 5], min_modulus=1, max_modulus=10, forecast_steps=2, allow_interpolation_only=True)
    assert assumed["forecastModuli"] == [7, 9]
