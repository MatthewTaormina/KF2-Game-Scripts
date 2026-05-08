/**
 * Owns the periodic timer that drives WebAdmin.cleanupTick(). WebAdmin
 * itself extends Object, so it cannot host SetTimer; this Info actor is
 * the smallest stable host for that timer.
 */
class WebAdminMemWatch extends Info;

var WebAdmin owner_app;

function Tick_MemWatch()
{
	if (owner_app != none)
	{
		owner_app.cleanupTick();
	}
}

event Destroyed()
{
	ClearTimer('Tick_MemWatch');
	owner_app = none;
	super.Destroyed();
}
