// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.0;

import "./Libraries/SafeMaths.sol";
import "./Interfaces/interface_InterestRate_Microloans.sol";

contract P2B_MicroLoan_InterestRate_Factory {

    uint256 public CURRENT_BASE_ECONOMIC_MICROLOAN_INTEREST_RATE = 0;
	uint256 public PAST_BASE_ECONOMIC_MICROLOAN_INTEREST_RATE = 0;
	uint256 public FORECAST_BASE_ECONOMIC_MICROLOAN_INTEREST_RATE = 0;

    uint256 public ECONOMIC_MICROLOAN_INTEREST_RATE_CEILING = 0;
    uint256 public ECONOMIC_MICROLOAN_INTEREST_RATE_FLOOR = 0;

    uint256 public ECONOMIC_MICROLOAN_CEILING_DEFICIT = 0;
    uint256 public ECONOMIC_MICROLOAN_FLOOR_SURPLUS = 0;

    uint256 public AVERAGE_3_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_6_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_12_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_24_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_36_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_48_MONTH_MICROLOAN_INTEREST_RATE = 0;
	uint256 public AVERAGE_60_MONTH_MICROLOAN_INTEREST_RATE = 0;

    uint256 public AVERAGE_3_MONTH_ECONOMIC_MICROLOAN_CEILING_DEFICIT = 0;
    uint256 public AVERAGE_6_MONTH_ECONOMIC_MICROLOAN_CEILING_DEFICIT = 0;
    uint256 public AVERAGE_12_MONTH_ECONOMIC_MICROLOAN_CEILING_DEFICIT = 0;

    uint256 public AVERAGE_3_MONTH_ECONOMIC_MICROLOAN_FLOOR_SURPLUS = 0;
    uint256 public AVERAGE_6_MONTH_ECONOMIC_MICROLOAN_FLOOR_SURPLUS = 0;
    uint256 public AVERAGE_12_MONTH_ECONOMIC_MICROLOAN_FLOOR_SURPLUS = 0;

	uint256 public TOTAL_3_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_6_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_12_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_24_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_36_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_48_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;
	uint256 public TOTAL_60_MONTH_MICROLOAN_INTEREST_RATE_CHANGES = 0;

	address private proprietaryAgent;

	struct RATE_CHANGE {
		uint256 _currentRate;
		uint256 _rateChange;
		uint256 _pointChange;
		uint256 _newRate;
		uint256 _timeStamp;
		bool _rateExecution;
	}

	struct FORECAST {
		uint256 _forecastNumber;
		uint256 _currentRate;
		uint256 _anticipatedResult;
		uint256 _anticipatedPointChange;
		uint256 _forecastTimestamp;
		bool _positive;
		bool _negative;
	}

	RATE_CHANGE[] _rate_changes;
	FORECAST[] _forecasts;

	event SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event IncreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event DecreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
	event NewEconomicBaseRateForecast(uint256 _currentRate, uint256 _anticipatedResult, uint256 _anticipatedPointChange, bool _forecastSentiment);
	event ForecastSuccess(uint256 _result, bool _forecastSuccess);

	modifier() proprietaryAgentAccess {
		require (proprietaryAgent == msg.sender, "sender is not the authorised proprietary agent");
		_;
	}

	constructor() {

	}

	function setNewEconomicBaseRateForecast(uint256 _anticipatedResult, uint256 _anticipatedPointChange) public proprietaryAgentAccess() {

		emit NewEconomicBaseRateForecast(uint256 _currentRate, uint256 _anticipatedResult, uint256 _anticipatedPointChange, bool _forecastSentiment);

	}

	function setNewInterestRate(uint256 _newRate) public proprietaryAgentAccess() {

		CurrentBaseInterestRateMeasurement()

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);
		
		emit ForecastSuccess(uint256 _result, bool _forecastSuccess);

	}

	function increaseInterestRate(uint256 _newRate) internal {

		emit IncreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function decereaseInterestRate(uint256 _newRate) internal {

		emit DecreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function setNewCeilingBaseRate() internal {

		CurrentCeilingBaseRateMeasurement()

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function raiseCeilingRate() internal returns (uint256 _newRate) {

		emit IncreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function decreaseCeiliingRate() internal returns (uint256 _newRate) {

		emit DecreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);


	}

	function setNewFloorBaseRate() internal {

		CurrentFloorBaseRateMeasurement()

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function raiseFloorRate() internal returns (uint256 _newRate) {

		emit IncreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	function decreaseFloorRate() internal returns (uint256 _newRate) {

		emit DecreaseInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

		emit SetNewInterestRate(uint256 _newRate, uint256 _oldRate, uint256 _rateChange);

	}

	// Mathematics 

	function CurrentBaseInterestRateMeasurement() internal returns (uint256 _newRate) {

	}

	function CurrentCeilingBaseRateMeasurement() internal returns (uint256 _newRate) {

	}

	function CurrentFloorBaseRateMeasurement() internal returns (uint256 _newRate) {

	}
	
}

	
}
