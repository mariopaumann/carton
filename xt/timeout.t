use strict;
use Test::More;
use Carton::Builder;

{
    local @ENV{qw(PERL_CARTON_CONFIGURE_TIMEOUT PERL_CARTON_BUILD_TIMEOUT)};
    is_deeply [ Carton::Builder->new->timeout_options ], [], 'no options by default';
}

{
    local $ENV{PERL_CARTON_CONFIGURE_TIMEOUT} = 900;
    local $ENV{PERL_CARTON_BUILD_TIMEOUT}     = 0;
    is_deeply [ Carton::Builder->new->timeout_options ],
      [ '--configure-timeout', 900, '--build-timeout', 0 ], 'from environment';

    is_deeply [ Carton::Builder->new(configure_timeout => 30)->timeout_options ],
      [ '--configure-timeout', 30, '--build-timeout', 0 ], 'explicit value overrides environment';
}

{
    local $ENV{PERL_CARTON_CONFIGURE_TIMEOUT} = 'abc';
    eval { Carton::Builder->new->timeout_options };
    like $@, qr/Invalid configure timeout 'abc'/, 'rejects invalid value';
}

done_testing;
