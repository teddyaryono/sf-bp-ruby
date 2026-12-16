# sf-bp-ruby

A tiny Ruby library used by the Software Factory blueprints staging check.
It needs Ruby 3.4 and the `bigdecimal` gem, which builds a C extension.

    bundle config set --local path vendor/bundle
    bundle install
    bundle exec rake test
Checked by the integrations test.
