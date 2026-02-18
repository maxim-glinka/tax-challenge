# Challenge
An application that prints out the receipt details for shopping baskets

# Requirements

This problem requires some kind of input. You are free to implement any mechanism for feeding the input into your solution. You should provide sufficient evidence that your solution is complete by, as a minimum, indicating that it works correctly against the supplied test data.

Basic sales tax is applicable at a rate of 10% on all goods, except books, food, and medical products that are exempt. Import duty is an additional sales tax applicable on all imported goods at a rate of 5%, with no exemptions.

When I purchase items I receive a receipt which lists the name of all the items and their price (including tax), finishing with the total cost of the items, and the total amounts of sales taxes paid. The rounding rules for sales tax are that for a tax rate of n%, a shelf price of p contains (np/100 rounded up to the nearest 0.05) amount of sales tax.


# How do we run the script
```
rvm install 4.0.1
rvm use 4.0.1

bundle install
ruby init.rb
```

# How do we run specs
```
rspec ./spec
or
bundle exec rspec ./spec
```

# Potential improvements:
The exempt items are now stored as a simple array.
In reall app I would suggest introducing something like a Category
in order to track if we should tax this item.
