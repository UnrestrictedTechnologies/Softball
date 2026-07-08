//
//  AppName.swift
//  TempusKit
//
//  Created by Sean Magrann on 12/6/24.
//  Copyright © 2024 Sean Magrann. All rights reserved.

import Foundation

enum AppName {
  case baseball
  case softball

  var drills: [AppDrillModel] {
    switch self {
      case .baseball:
      return [
        .init(
          name: "Elite Speed",
          description: "A simple but incredibly effective at pushing the pace and developing a mental clock for elite baserunners and slappers.",
          timerCount: 1,
          timerOne: 4.31,
          timerTwo: 0,
          timerThree: 0,
          timerImage: "elite-speed",
          image: "baseball1"
        ),
        .init(
          name: "Trailing Runner",
          description: "An outfielders mental clock is critical for decision making when in action. A runner at 2B averages 6s to get to home. This drill has 2 timers both set at 3s. If the first timer expires and sounds, the decision should turn from throwing to Home, to stopping the trailing runner or batter.",
          timerCount: 2,
          timerOne: 4.31,
          timerTwo: 4.48,
          timerThree: 0,
          timerImage: "trailing-runner",
          image: "baseball2"
        ),
        .init(
          name: "Turn it at speed",
          description: "Traditional double play designed to build the mental clock and recognition of pace. Two timers are used to emulate a runner at 1B stealing and the batter that is slapping with sub 3s Home to 1B speed.",
          timerCount: 2,
          timerOne: 2.7,
          timerTwo: 2.95,
          timerThree: 0,
          timerImage: "turn-it-at-speed",
          image: "baseball3"
        ),
        .init(
          name: "Short game at speed",
          description: "A much more impactful method of working your corners and pitchers on bunt defense. This drill is designed to feel the pressure of a speedy short game. Make sure to bunt the ball within both bad bunt distances and good.",
          timerCount: 1,
          timerOne: 2.75,
          timerTwo: 0,
          timerThree: 0,
          timerImage: "short-game-at-speed",
          image: "baseball4"
        ),
        .init(
          name: "Short game decisions",
          description: "Focusing on a very short timer to release the ball by a certain time for a double play. The player will have just 1.55 seconds before the 1st alarm sounds in which the the double play ball is no longer in play and must go to 1B. The trailing timer will sound 1.45s later to get the lead runner.",
          timerCount: 2,
          timerOne: 1.55,
          timerTwo: 1.45,
          timerThree: 0,
          timerImage: "short-game-decisions",
          image: "baseball5"
        ),
        .init(
          name: "Do or Die",
          description: "Runner on 2B and its time to pressure on your OF. Simple do or die but with pressure of beating the clock. One timer set for 3.95s to teach the mental clock of getting to the ball and releasing it within the alarm time.",
          timerCount: 1,
          timerOne: 3.95,
          timerTwo: 0,
          timerThree: 0,
          timerImage: "do-or-die",
          image: "baseball6"
        )
      ]
      case .softball:
        return [
          .init(
            name: "Elite Speed",
            description: "A simple but incredibly effective at pushing the pace and developing a mental clock for elite baserunners and slappers.",
            timerCount: 1,
            timerOne: 2.65,
            timerTwo: 0,
            timerThree: 0,
            timerImage: "elite-speed",
            image: "softball1"
          ),
          .init(
            name: "Trailing Runner",
            description: "An outfielders mental clock is critical for decision making when in action. A runner at 2B averages 6s to get to home. This drill has 2 timers both set at 3s. If the first timer expires and sounds, the decision should turn from throwing to Home, to stopping the trailing runner or batter.",
            timerCount: 2,
            timerOne: 3,
            timerTwo: 3,
            timerThree: 0,
            timerImage: "trailing-runner",
            image: "softball2"
          ),
          .init(
            name: "Turn it at speed",
            description: "Traditional double play designed to build the mental clock and recognition of pace. Two timers are used to emulate a runner at 1B stealing and the batter that is slapping with sub 3s Home to 1B speed.",
            timerCount: 2,
            timerOne: 2.7,
            timerTwo: 2.95,
            timerThree: 0,
            timerImage: "turn-it-at-speed",
            image: "softball3"
          ),
          .init(
            name: "Short game at speed",
            description: "A much more impactful method of working your corners and pitchers on bunt defense. This drill is designed to feel the pressure of a speedy short game. Make sure to bunt the ball within both bad bunt distances and good.",
            timerCount: 1,
            timerOne: 2.75,
            timerTwo: 0,
            timerThree: 0,
            timerImage: "short-game-at-speed",
            image: "softball4"
          ),
          .init(
            name: "Short game decisions",
            description: "Focusing on a very short timer to release the ball by a certain time for a double play. The player will have just 1.55 seconds before the 1st alarm sounds in which the the double play ball is no longer in play and must go to 1B. The trailing timer will sound 1.45s later to get the lead runner.",
            timerCount: 2,
            timerOne: 1.55,
            timerTwo: 1.45,
            timerThree: 0,
            timerImage: "short-game-decisions",
            image: "softball5"
          ),
          .init(
            name: "Do or Die",
            description: "Runner on 2B and its time to pressure on your OF. Simple do or die but with pressure of beating the clock. One timer set for 3.95s to teach the mental clock of getting to the ball and releasing it within the alarm time.",
            timerCount: 1,
            timerOne: 3.95,
            timerTwo: 0,
            timerThree: 0,
            timerImage: "do-or-die",
            image: "softball6"
          )
        ]
    }
  }

  var storeKitProductIDs: [String] {
    switch self {
    case .baseball:
      [SubscriptionID.baseballMonthly.rawValue, SubscriptionID.baseballYearly.rawValue]
    case .softball:
      [SubscriptionID.softballMonthly.rawValue, SubscriptionID.softballYearly.rawValue]
    }
  }
}
