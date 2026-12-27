Scriptname RenameNpcEffect extends activemagiceffect

GenerateNPCAlias Property aliasScript Auto Const
GenerateNPCAlias:NamesDatum[] Property NamesLists Auto Const

Event OnEffectStart(Actor akTarget, Actor akCaster)
	if !akTarget.HasKeyword(aliasScript.NamedPerson)
		aliasScript.generateAlias(akTarget, NamesLists)
	endIf
EndEvent

