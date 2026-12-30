-- A utiliser DANS Roblox Studio (pas encore teste dans Studio). Ranger sculpteur/ en ModuleScripts (Rojo le fait tout seul), puis :
-- require(dossier.outils.DansStudio)(dossier, "E0191_GrandeSalle_Mur_plein", Vector3.new(0,0,0), workspace)
-- Renvoie un Model. Les battants portent l'attribut Charniere (axe de rotation, en coordonnees locales du modele).
return function(dossier,nom,position,parent)
	local S=require(dossier.Sculpteur)
	if not S.pret then for _,c in {"matieres","formes","motifs","macon","menuiserie","gothique","tour","modeles","etages","meubles"} do require(dossier.communs[c])(S) end S.pret=true end
	local R=require(dossier.recettes[nom])(S)
	local m=Instance.new("Model") m.Name=nom
	for _,p in ipairs(R.pieces) do local o=p.objet
		if not o.cartes then S.peindre(o,o.taille or 1024) end
		local q=S.fondre(o,p.nom,p.mir,Enum.CollisionFidelity.PreciseConvexDecomposition)
		q.CFrame+=(p.pos or Vector3.zero)+position
		if p.charniere then q:SetAttribute("Charniere",p.charniere) end
		if p.nom:find("Flamme") or p.nom=="Lumiere" then q.CastShadow=false q.CanCollide=false end
		q.Parent=m task.wait() end
	m:SetAttribute("Ref",R.ref) m.Parent=parent return m end
