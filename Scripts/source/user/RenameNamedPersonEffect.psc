Scriptname RenameNamedPersonEffect extends activemagiceffect

GenerateNPCAlias Property aliasScript Auto Const
FormList Property People Auto Const
FormList Property Names Auto Const ; the name at a person's index in People

Event OnEffectStart(Actor akTarget, Actor akCaster)
	; SPID also gives this to an NPC whose template is one of the people
	int index = People.Find(akTarget.GetActorBase())
	if index >= 0
		GenerateNPCAlias:NamesDatum[] namesLists = new GenerateNPCAlias:NamesDatum[1]
		namesLists[0] = new GenerateNPCAlias:NamesDatum
		namesLists[0].name = Names.GetAt(index) as Message
		aliasScript.generateAlias(akTarget, namesLists)
	endIf
EndEvent
