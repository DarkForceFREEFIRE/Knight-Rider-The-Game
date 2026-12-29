// Script for Track 1, "Training", submission 1
// 2026 Remastered: Ski Mode & Turbo Boost unlocked from the start

alias semiTargetName	= "tm01_semi" ;
alias semiTriggerName	= "Semi_destination" ;
alias lastNamedZone		= object( "kitt" ).( "lastNamedZone" ) ;

alias obstacle01		= "Obstacle01" ;
alias obstacle02a		= "Obstacle02a" ;
alias obstacle02b		= "Obstacle02b" ;
alias obstacle02c		= "Obstacle02c" ;
alias obstacle02d		= "Obstacle02d" ;
alias obstacle03		= "Obstacle03" ;

alias obstacleCamera1	= "ObstacleCamera01" ;
alias obstacleCamera2	= "ObstacleCamera02" ;

monitor entry
{
	condition( always() ) ;

	execute
	{
		disable_mct( ObstacleCamera1 ) ;
		disable_mct( ObstacleCamera2 ) ;

		display_time( "none", 0 ) ;

		enable_ski_mode() ;
		enable_turbo_boost() ;

		toggle_presence( obstacle01,	0 ) ;
		toggle_presence( obstacle02a,	0 ) ;
		toggle_presence( obstacle02b,	1 ) ;
		toggle_presence( obstacle02c,	0 ) ;
		toggle_presence( obstacle02d,	1 ) ;
		toggle_presence( obstacle03,	0 ) ;

		enable_target( semiTargetName ) ;

		reset_last_zone() ;
		activate( kittReachedSemi ) ;
	}
}

monitor kittReachedSemi
{
	condition( string_is_same( lastNamedZone, semiTriggerName ) ) ;

	execute
	{
		submission_success() ;
	}
}