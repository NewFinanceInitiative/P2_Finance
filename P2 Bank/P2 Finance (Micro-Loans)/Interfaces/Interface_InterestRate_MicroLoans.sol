// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.0;

interface InterestRate_MicroLoans {

	event SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event IncreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event DecreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event NewEconomicBaseRateForecast(uint256 _currentRate, uint256 _anticipatedResult, uint256 _anticipatedPointChange, bool _forecastSentiment);
	event ForecastSuccess(uint256 _result, bool _forecastSuccess);


	function setNewEconomicBaseRateForecast(uint256 _anticipatedResult, uint256 _anticipatedPointChange);
	function setNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	function changeInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

}
