// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./VolatilityCircuitBreaker.sol";
contract VolatilityMarketMock is IVolAdapter,IVolEmergency{
 uint256 public oraclePrice=1e18;uint256 public ammSpotPrice=1e18;uint256 public ammTwapPrice=1e18;uint256 public poolLiquidity=1_000_000e18;uint256 public totalBorrowed=500_000e18;uint256 public borrowCapacity=1_000_000e18;uint256 public openInterest;uint256 public oracleUpdatedAt;bool public closeOnly;bool public newBorrowsPaused;bool public safetyMode;address public response;constructor(){oracleUpdatedAt=block.timestamp;}function setResponse(address r)external{response=r;}function setPrices(uint256 o,uint256 t)external{oraclePrice=o;ammTwapPrice=t;}function setExposure(uint256 b,uint256 c)external{totalBorrowed=b;borrowCapacity=c;}function setLiquidity(uint256 l)external{poolLiquidity=l;}function setOracleUpdatedAt(uint256 t)external{oracleUpdatedAt=t;}
 function enableCloseOnly(bytes calldata)external{require(msg.sender==response);closeOnly=true;}function pauseNewBorrows(bytes calldata)external{require(msg.sender==response);newBorrowsPaused=true;}function enableSafetyMode(bytes calldata)external{require(msg.sender==response);safetyMode=true;}
 function volatilitySnapshot()external view returns(VolTypes.Snapshot memory s){s.market=address(this);s.oraclePrice=oraclePrice;s.ammSpotPrice=ammSpotPrice;s.ammTwapPrice=ammTwapPrice;s.poolLiquidity=poolLiquidity;s.totalBorrowed=totalBorrowed;s.borrowCapacity=borrowCapacity;s.openInterest=openInterest;s.oracleUpdatedAt=oracleUpdatedAt;s.paused=newBorrowsPaused?1:0;}
}

