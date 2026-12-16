defmodule RuberDuckDebug.Challenges do
  @moduledoc "Small, reproducible Python challenges for offline play."

  def get(round) do
    Enum.at(all(), rem(round - 1, length(all())))
  end

  def all do
    [
      %{
        "title" => "The shipping manifest",
        "objective" =>
          "Calculate the total shipping cost for a list of packages. Each kilogram costs 2 dollars. An empty list costs zero.",
        "function" => "calc_shipping_cost",
        "code" =>
          "def calc_shipping_cost(weights):\n    total_cost = 0\n    for weight in weights:\n        total_cost = weight * 2\n    return total_cost\n",
        "solution" =>
          "def calc_shipping_cost(weights):\n    total_cost = 0\n    for weight in weights:\n        total_cost = total_cost + weight * 2\n    return total_cost\n",
        "documentation" =>
          "An accumulator variable holds a running total across loop iterations. The statement total_cost = weight * 2 replaces the previous total with only the current package's cost. The statement total_cost = total_cost + weight * 2 adds the current cost to the running total. Use the second form when you want to combine values across iterations.",
        "symptoms" =>
          "Three packages weighing 3, 5, and 2 kg cost 4 dollars instead of 20. Only the last package seems to be counted.",
        "explanation" =>
          "The assignment total_cost = weight * 2 overwrites the accumulator on every iteration instead of adding to it. The fix is total_cost = total_cost + weight * 2, which preserves the running total.",
        "hint" => "Ask what value total_cost holds after the first iteration, then after the second.",
        "tests" => [
          %{"args" => [[3, 5, 2]], "expected" => 20},
          %{"args" => [[4, 1]], "expected" => 10},
          %{"args" => [[]], "expected" => 0},
          %{"args" => [[6]], "expected" => 12}
        ]
      },
      %{
        "title" => "The velvet rope",
        "objective" =>
          "Return True when age is at least the minimum age; otherwise return False.",
        "function" => "can_enter",
        "code" => "def can_enter(age, minimum):\n    return age > minimum\n",
        "solution" => "def can_enter(age, minimum):\n    return age >= minimum\n",
        "documentation" =>
          "Python comparisons return booleans. > means strictly greater; >= means greater than or equal. Boundary values are useful experiments.",
        "symptoms" =>
          "Guests older than the minimum enter correctly, but a guest exactly at the minimum is turned away.",
        "explanation" =>
          "The original comparison excluded equality. The requirement includes people exactly at the minimum age.",
        "hint" => "Test the exact boundary, then compare it with a value on each side.",
        "tests" => [
          %{"args" => [18, 18], "expected" => true},
          %{"args" => [17, 18], "expected" => false},
          %{"args" => [21, 18], "expected" => true},
          %{"args" => [0, 0], "expected" => true}
        ]
      },
      %{
        "title" => "The grade book",
        "objective" =>
          "Return the average score from a list of scores. The list will always contain at least one score.",
        "function" => "calc_grade_average",
        "code" =>
          "def calc_grade_average(scores):\n    total = 0\n    for score in scores:\n        total = total + score\n    return total / 3\n",
        "solution" =>
          "def calc_grade_average(scores):\n    total = 0\n    for score in scores:\n        total = total + score\n    return total / len(scores)\n",
        "documentation" =>
          "len(values) returns the number of items in a list. To calculate an average, divide the total by the number of items. Using a fixed number instead of len() means the function only works correctly when the list happens to have exactly that many items.",
        "symptoms" =>
          "A class with four scores of 80, 90, 70, and 60 reports an average of 100.0 instead of 75.0. A class with two scores of 50 and 100 reports 50.0 instead of 75.0. A class with exactly three scores seems correct.",
        "explanation" =>
          "The function divides by the constant 3 instead of the actual number of scores. When the list has more than 3 items the divisor is too small and the result is too high; when it has fewer than 3 items the divisor is too large and the result is too low.",
        "hint" => "Ask what happens to the result when you add a fourth score to the list.",
        "tests" => [
          %{"args" => [[80, 90, 70, 60]], "expected" => 75.0},
          %{"args" => [[50, 100]], "expected" => 75.0},
          %{"args" => [[90, 90, 90]], "expected" => 90.0},
          %{"args" => [[60, 80]], "expected" => 70.0}
        ]
      }
    ]
  end
end
