// Script for Track 1, "Training", submission 11
// 2026 Remastered: Fixes leftover timer HUD bug on reset, guarantees gadgets enabled

alias endOfLapTargetName	= "tm01_EndOfLap" ;
alias deadline				= get_difficulty_value( "Tm01s11Time" ) ;

// Tip: Change to 2 or 3 for a multi-lap run (and bump deadline if needed!)
alias totalNrOfLaps			= 1 ;

alias obstacle01			= "Obstacle01" ;
alias obstacle02a			= "Obstacle02a" ;
alias obstacle02b			= "Obstacle02b" ;
alias obstacle02c			= "Obstacle02c" ;
alias obstacle02d			= "Obstacle02d" ;
alias obstacle03			= "Obstacle03" ;

alias obstacleCamera1		= "ObstacleCamera01" ;
alias obstacleCamera2		= "ObstacleCamera02" ;

alias jump01Name			= "jump01" ;
alias jump02Name			= "jump02" ;
alias ski01Name				= "ski01" ;

monitor entry
{
	condition( always() ) ;

	execute
	{
		display_time( "none", 0 ) ;

		enable_ski_mode() ;
		enable_turbo_boost() ;

		enable_mct( ObstacleCamera1 ) ;
		enable_mct( ObstacleCamera2 ) ;

		toggle_presence( obstacle01,	1 ) ;
		toggle_presence( obstacle02a,	1 ) ;
		toggle_presence( obstacle02b,	0 ) ;
		toggle_presence( obstacle02c,	1 ) ;
		toggle_presence( obstacle02d,	0 ) ;
		toggle_presence( obstacle03,	1 ) ;

		enable_sound_trigger( jump01Name ) ;
		enable_sound_trigger( jump02Name ) ;
		enable_sound_trigger( ski01Name ) ;

		enable_target( endOfLapTargetName ) ;
		hide_target( endOfLapTargetName ) ;
		set_target_search_method( "prefer forward" ) ;

		reset_kitt_race() ;

		activate( kittStartedLap ) ;
	}
}

monitor kittStartedLap
{
	condition( finished_n_laps( 0 ) ) ;

	execute
	{
		deactivate() ;

		display_time( "backward", deadline ) ;
		set_timer( deadline ) ;

		activate( kittCompletedLap ) ;
		activate( timeOut ) ;

		play_sound("KRC04MIC007");
	}
}

monitor kittCompletedLap
{
	condition( finished_n_laps( totalNrOfLaps ) ) ;

	execute
	{
		deactivate( timeOut ) ;

		display_time( "none", 0 ) ;

		disable_kitt() ;

		submission_success() ;
	}
}

monitor timeOut
{
	condition( timer_reached_zero() ) ;

	execute
	{
		play_sound("KRA01MIC003");

		deactivate() ;
		deactivate( kittCompletedLap ) ;

		display_time( "none", 0 ) ;

		reset_kitt_race() ;

		activate( kittStartedLap ) ;
	}
}