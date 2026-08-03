-- FROM CHAT GPT 
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'JURIDIQUE', 
'Le bail d’habitation vide est régi par la loi du 6 juillet 1989. Il s’agit d’un contrat civil écrit obligatoire. Le locataire bénéficie d’un droit au maintien dans les lieux. Le contrat doit contenir certaines clauses obligatoires (durée, loyer, dépôt de garantie, etc.) et ne peut pas comporter de clauses abusives (résiliation automatique, renonciation à des droits, etc.).');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'LEGALE', 
'Le bail doit être écrit, durer au minimum 3 ans (ou 6 ans si le bailleur est une personne morale), et être renouvelé tacitement. Le locataire peut donner congé avec un préavis de 3 mois, réduit à 1 mois dans certains cas (zone tendue, perte d’emploi, mutation, etc.). Le bailleur doit notifier son congé 6 mois avant l’échéance pour vente, reprise ou motif légitime. Des annexes obligatoires doivent être jointes.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'FISCALE', 
'Les loyers perçus sont imposés dans la catégorie des revenus fonciers. Le régime micro-foncier s’applique si les recettes annuelles sont inférieures à 15 000 €, avec un abattement forfaitaire de 30 %. Au-delà, le régime réel permet de déduire les charges réelles (intérêts, travaux, taxes…). TVA non applicable sauf exception.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'FINANCIERE', 
'Le loyer peut être encadré en zone tendue, ou plafonné en zone à encadrement renforcé. Le bail peut prévoir une révision annuelle du loyer basée sur l’IRL. Le dépôt de garantie est plafonné à un mois de loyer hors charges. Les charges locatives récupérables sont définies par décret.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'OPERATIONNELLE', 
'Le bail est destiné aux particuliers pour une résidence principale. Il impose la fourniture d’un logement vide, non meublé, et en bon état. L’état des lieux est obligatoire à l’entrée et à la sortie. Le bail doit être conforme au modèle-type et les pièces du locataire doivent être collectées. L’assurance habitation est obligatoire pour le locataire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'URBANISTIQUE', 
'Le bail nu ne confère aucun droit d’aménager ou construire. En copropriété, le locataire doit respecter le règlement. Tout aménagement important par le locataire nécessite l’accord du bailleur. La valorisation patrimoniale du bien repose sur sa stabilité locative.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'RISQUES & CONTENTIEUX', 
'Les principaux risques sont les impayés, les dégradations, ou les litiges autour du congé. L’expulsion requiert une décision judiciaire. Le bail peut être requalifié s’il ne respecte pas les règles (ex : meublé déguisé en nu). Des recours sont possibles via la commission de conciliation ou le tribunal judiciaire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'ACTEURS', 
'Le bailleur peut être une personne physique ou morale. Le locataire doit occuper le logement à titre de résidence principale. D’autres parties interviennent : mairie (zone tendue, permis de louer), agences immobilières, notaires, juges en cas de litige.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'COMPARATIF', 
'Par rapport aux autres baux, le bail nu est le plus stable et encadré. Sa durée est plus longue que le meublé ou le bail mobilité. La fiscalité est souvent moins avantageuse (revenus fonciers) mais il offre une sécurité juridique renforcée.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'HISTORIQUE LEGISLATIF', 
'Créé par la loi de 1989, renforcé par les lois ALUR (2014) et ELAN (2018), le bail nu a vu son formalisme et ses obligations s’étoffer : modèle type, notice informative, zones tendues, diagnostics, encadrement des congés et loyers.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(1, 'CYCLE DE VIE', 
'Signature du contrat → Entrée dans les lieux (état des lieux) → Révision annuelle (IRL) → Renouvellement tacite ou congé → État des lieux de sortie → Restitution du dépôt de garantie → Fin du bail.');

--
--
--
--
--

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'JURIDIQUE', 
'Le bail meublé est régi par la loi du 6 juillet 1989, dans sa version modifiée. Il concerne les logements occupés à titre de résidence principale, loués avec un mobilier suffisant pour y vivre normalement. Le contrat est obligatoirement écrit, avec certaines mentions et clauses imposées.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'LEGALE', 
'La durée minimale du bail meublé est d’un an (ou 9 mois sans reconduction automatique pour les étudiants). Le locataire peut donner congé à tout moment avec 1 mois de préavis. Le bailleur doit respecter un préavis de 3 mois, avec motif valable. Un inventaire du mobilier est obligatoire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'FISCALE', 
'Les loyers issus d’un meublé sont imposés comme des BIC (bénéfices industriels et commerciaux), et non comme des revenus fonciers. Le bailleur peut opter pour le régime micro-BIC (abattement forfaitaire de 50 %) ou réel (déduction des charges). Il peut bénéficier du statut LMNP ou LMP.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'FINANCIERE', 
'Le loyer est libre sauf en zone tendue ou à encadrement renforcé. Il peut être révisé annuellement selon l’IRL. Le dépôt de garantie est limité à deux mois de loyer hors charges. Les charges peuvent être au réel ou forfaitisées.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'OPERATIONNELLE', 
'Le bail meublé est destiné à des locataires recherchant flexibilité et logement clé-en-main. Il impose un mobilier minimum défini par décret (lit, vaisselle, plaques de cuisson, etc.). Un inventaire du mobilier doit être annexé au contrat. Le logement doit être en bon état d’usage.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'URBANISTIQUE', 
'Le bail meublé n’accorde aucun droit de construire ou d’aménager structurellement. Le locataire peut effectuer des aménagements mineurs avec accord du bailleur. Le bail est compatible avec les résidences principales situées en copropriété ou maison individuelle.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'RISQUES & CONTENTIEUX', 
'Les principaux litiges concernent la vétusté du mobilier, le dépôt de garantie, ou la régularité du congé donné. La requalification en bail nu est possible si le logement est insuffisamment meublé. L’expulsion nécessite une décision judiciaire, comme pour le bail vide.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'ACTEURS', 
'Le bailleur peut être une personne physique ou morale. Le locataire est souvent un étudiant, un actif mobile ou un résident temporaire. L’intervention d’un notaire n’est pas requise. Les intermédiaires (agences, plateformes) sont fréquents dans ce type de bail.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'COMPARATIF', 
'Par rapport au bail nu, le bail meublé est plus souple (durée, préavis), fiscalement avantageux (BIC), mais moins protecteur à long terme. Il demande un logement totalement équipé. Il s’adresse souvent à un public plus mobile.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'HISTORIQUE LEGISLATIF', 
'Initialement peu encadré, le bail meublé a été intégré à la loi de 1989 par la loi ALUR en 2014. La loi ELAN a renforcé certaines obligations (modèle type, diagnostics). Le décret de 2015 a défini la liste minimale du mobilier obligatoire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(2, 'CYCLE DE VIE', 
'Signature du bail → Inventaire mobilier + état des lieux → Entrée dans les lieux → Révision annuelle → Préavis donné → État des lieux de sortie → Restitution dépôt de garantie → Fin de contrat.');

--
--
--
--
--

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'JURIDIQUE', 
'Le bail commercial est régi par les articles L.145-1 et suivants du Code de commerce. Il est destiné à un local utilisé pour l’exploitation d’un fonds de commerce, artisanal ou industriel. Il est obligatoirement écrit et offre au preneur une protection renforcée avec le droit au renouvellement.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'LEGALE', 
'La durée minimale légale du bail commercial est de 9 ans. Le locataire peut résilier à chaque échéance triennale avec un préavis de 6 mois. Le bailleur peut donner congé à l’échéance avec préavis et indemnité d’éviction sauf exceptions. Le bail est soumis à enregistrement si notarié.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'FISCALE', 
'Les loyers commerciaux sont imposés comme des revenus fonciers ou BIC selon le statut du bailleur. La TVA est applicable si le bailleur est assujetti. Le bailleur peut opter pour la TVA ou y être soumis de plein droit selon les situations. Les charges récupérables peuvent être déduites.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'FINANCIERE', 
'Le loyer est librement fixé au départ, révisable tous les 3 ans (révision triennale) ou par indexation (ICC, ILAT). Le dépôt de garantie est négociable. Les charges, impôts et travaux peuvent être contractuellement mis à la charge du locataire, selon la grille de répartition jointe.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'OPERATIONNELLE', 
'Le bail commercial s’adresse aux exploitants d’un fonds de commerce ou artisans inscrits au RCS ou RM. Il doit décrire précisément l’activité autorisée. Le locataire peut demander un changement ou extension d’activité (déspécialisation). L’état des lieux est obligatoire depuis 2014.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'URBANISTIQUE', 
'Le local doit être conforme à la destination commerciale prévue. Certaines activités nécessitent une autorisation d’urbanisme (ERP, sécurité incendie). En copropriété, le règlement doit être respecté. Des travaux peuvent être entrepris par le locataire avec autorisation.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'RISQUES & CONTENTIEUX', 
'Les litiges portent souvent sur les loyers, travaux, refus de renouvellement ou montant de l’indemnité d’éviction. Le bail commercial peut être requalifié (ex : si pas d’exploitation effective). Les conflits relèvent du tribunal judiciaire ou du tribunal de commerce selon les cas.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'ACTEURS', 
'Le bailleur peut être une personne physique ou morale. Le preneur doit être un commerçant, artisan ou professionnel inscrit. Le notaire est requis pour l’acte authentique. L’expert immobilier peut intervenir pour évaluer les loyers ou l’indemnité d’éviction.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'COMPARATIF', 
'Comparé aux baux d’habitation, le bail commercial est plus long, plus librement négocié, mais aussi plus complexe. Il offre une protection forte du locataire (renouvellement) mais avec des obligations spécifiques. Il se distingue du bail professionnel et du bail précaire (bail dérogatoire).');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'HISTORIQUE LEGISLATIF', 
'Institué par le décret de 1953, le bail commercial a été codifié dans le Code de commerce. La loi Pinel de 2014 a apporté des réformes majeures : état des lieux obligatoire, répartition des charges, plafonnement de la garantie, résiliation anticipée encadrée.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(3, 'CYCLE DE VIE', 
'Signature du bail → Entrée dans les lieux → Révision triennale / indexation → Possible résiliation à 3, 6 ou 9 ans → Renouvellement ou congé → Évaluation indemnité d’éviction le cas échéant → Fin du bail ou reconduction.');

-- 
-- 
-- 
--
--

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'JURIDIQUE', 
'Le bail professionnel est régi par l’article 57 A de la loi du 23 décembre 1986. Il est destiné à des professions libérales. Le contrat doit être écrit, préciser la destination des locaux, et s’applique uniquement aux locataires exerçant une activité non commerciale.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'LEGALE', 
'La durée minimale est de 6 ans. Le locataire peut résilier à tout moment avec un préavis de 6 mois. Le bailleur ne peut donner congé qu’à l’échéance du contrat. Il n’ouvre pas droit au renouvellement automatique ni à une indemnité d’éviction, sauf stipulation contraire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'FISCALE', 
'Les loyers perçus sont imposés comme revenus fonciers. La TVA est en principe non applicable, sauf option expresse du bailleur. Le bailleur peut déduire certaines charges dans le régime réel, comme les travaux ou frais de gestion.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'FINANCIERE', 
'Le loyer est librement négocié, avec possibilité d’indexation annuelle (ILC ou IRL). Le dépôt de garantie n’est pas plafonné par la loi. Les charges sont réparties selon les stipulations du contrat.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'OPERATIONNELLE', 
'Le bail est exclusivement destiné aux professions libérales (ex : médecin, avocat, expert-comptable). Il ne peut concerner un commerçant ou artisan. Le contrat doit décrire précisément l’activité autorisée, et peut interdire la sous-location.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'URBANISTIQUE', 
'Le local doit respecter la destination fixée dans le bail et la réglementation d’urbanisme. En copropriété, le règlement peut restreindre certaines activités. Aucun aménagement lourd ne peut être entrepris sans accord du bailleur.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'RISQUES & CONTENTIEUX', 
'Les contentieux portent souvent sur le congé, les travaux, ou l’usage non conforme des locaux. En l’absence de clause, aucun droit au renouvellement ou indemnité d’éviction n’est prévu. Le tribunal judiciaire est compétent pour les litiges.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'ACTEURS', 
'Le locataire doit exercer une profession libérale réglementée ou non. Le bailleur peut être un particulier ou une société. Le recours à un notaire est facultatif, sauf volonté des parties. Une agence ou avocat peut assister à la rédaction.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'COMPARATIF', 
'Contrairement au bail commercial, le bail professionnel n’offre ni droit au renouvellement ni indemnité d’éviction. Il est plus souple que le bail commercial, mais ne convient pas aux activités commerciales ou artisanales. Il est plus protecteur que le bail précaire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'HISTORIQUE LEGISLATIF', 
'Introduit par la loi du 23 décembre 1986, le bail professionnel encadre les relations entre bailleurs et professions libérales, en offrant une alternative plus souple que le bail commercial. Peu modifié depuis sa création, il reste contractuellement très libre.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(4, 'CYCLE DE VIE', 
'Signature du bail → Entrée dans les lieux → Indexation annuelle (si prévue) → Congé possible par le locataire à tout moment (préavis 6 mois) → Congé du bailleur à échéance → Sortie des lieux → Fin du bail.');

--
--
--
--
--
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'JURIDIQUE', 
'Le bail mixte est régi par la loi du 6 juillet 1989 lorsqu’il est à usage partiellement d’habitation principale. Il permet d’occuper un local à la fois pour y vivre et y exercer une activité professionnelle (souvent libérale). Le contrat doit expressément mentionner la double destination.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'LEGALE', 
'Le bail doit être écrit et prévoir une double affectation du local : habitation principale + activité professionnelle. L’accord du bailleur est indispensable. La durée minimale est de 3 ans (ou 6 ans si bailleur personne morale). Le congé suit les règles du bail d’habitation, avec exceptions selon l’usage.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'FISCALE', 
'Les revenus pour le bailleur sont imposés en revenus fonciers. Le locataire peut déduire une partie des charges s’il est en BNC/BIC, au prorata de la surface ou du temps d’usage professionnel. La TVA ne s’applique pas, sauf cas particuliers. La taxe d’habitation reste due pour la partie habitation.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'FINANCIERE', 
'Le loyer est libre sauf en zone tendue. Il peut faire l’objet d’une révision annuelle selon l’IRL. Le dépôt de garantie est limité à un mois de loyer (si logement vide), ou deux mois (si meublé). Les charges locatives sont récupérables sur justificatif ou selon forfait.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'OPERATIONNELLE', 
'Le locataire doit informer clairement le bailleur de son activité et obtenir son accord. L’activité ne doit pas être incompatible avec la destination du local ou le règlement de copropriété. Certaines activités (bruit, passage) peuvent être interdites. Le bail prévoit la répartition des usages et pièces.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'URBANISTIQUE', 
'L’exercice d’une activité professionnelle à domicile est soumis à des conditions : ne pas recevoir de clientèle ni employés dans certains cas, ne pas modifier la destination du bien. Dans les grandes villes, une autorisation administrative de changement d’usage peut être requise.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'RISQUES & CONTENTIEUX', 
'Les risques concernent l’absence de clause claire, le refus du bailleur d’une activité, ou une requalification du bail. Des conflits naissent aussi en copropriété si l’usage professionnel dérange. Le juge peut annuler le bail ou résilier en cas d’infraction. Prévoir des clauses détaillées.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'ACTEURS', 
'Le bailleur est généralement un particulier ou une SCI. Le locataire est une personne exerçant une activité libérale compatible avec l’habitation. L’accord explicite du bailleur est requis pour l’activité. L’administration municipale peut intervenir sur les usages autorisés.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'COMPARATIF', 
'Le bail mixte combine la souplesse du bail d’habitation avec un usage professionnel limité. Moins protecteur qu’un bail commercial pour l’activité, il reste avantageux pour les professions libérales non commerciales. Il est interdit aux artisans ou commerçants avec clientèle.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'HISTORIQUE LEGISLATIF', 
'La loi de 1989 encadre les baux mixtes dès lors qu’ils comportent un usage d’habitation principale. Plusieurs décisions de jurisprudence ont renforcé l’exigence d’un accord explicite du bailleur. La réglementation s’est précisée avec les lois ALUR et ELAN.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(5, 'CYCLE DE VIE', 
'Signature du bail avec mention d’usage mixte → Remise des clés → Activité exercée dans le cadre autorisé → Révision IRL → Congé par locataire ou bailleur → Sortie et état des lieux → Fin du bail.');

--
--
--
--
--
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'JURIDIQUE', 
'La location de courte durée relève soit du bail dérogatoire (article L.145-5 du Code de commerce), soit d’un contrat meublé hors résidence principale. Il n’est pas soumis aux règles protectrices de la loi de 1989. Le contrat doit être écrit et limité dans le temps, sans reconduction automatique.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'LEGALE', 
'Le contrat doit impérativement mentionner sa durée (maximum 3 ans pour les locaux commerciaux dérogatoires ; souvent quelques semaines à quelques mois pour les meublés saisonniers). Il prend fin automatiquement. Aucun droit au renouvellement ou à l’indemnité d’éviction n’est accordé.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'FISCALE', 
'Les loyers de courte durée sont imposés au titre des BIC (meublés) ou revenus professionnels. Ils peuvent être soumis à la TVA. Le régime micro-BIC s’applique sous conditions de seuil. Des obligations déclaratives s’appliquent (enregistrement en mairie, taxes de séjour).');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'FINANCIERE', 
'Le loyer est libre, sans encadrement, mais doit être fixé contractuellement. Le dépôt de garantie est librement fixé. Les charges sont généralement forfaitisées. En cas de location touristique, des plafonds de durée ou de revenu peuvent s’appliquer selon la commune.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'OPERATIONNELLE', 
'Le bail courte durée vise une occupation temporaire : location saisonnière, bail mobilité, bail dérogatoire commercial. Le bien doit être intégralement équipé (meublé). Un état des lieux, un inventaire et une remise de clés sont essentiels. Aucun usage à titre de résidence principale ne doit être envisagé.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'URBANISTIQUE', 
'Dans certaines villes (zones tendues), la location courte durée nécessite une déclaration préalable, voire une autorisation de changement d’usage. Les copropriétés peuvent interdire ou restreindre ce type de location. Des sanctions administratives sont prévues en cas d’infraction.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'RISQUES & CONTENTIEUX', 
'Les risques concernent le non-respect des règles de changement d’usage, les troubles de voisinage, la requalification du bail en bail d’habitation, ou encore la fiscalité mal déclarée. Les recours judiciaires peuvent mener à des amendes administratives ou à une requalification coûteuse.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'ACTEURS', 
'Le bailleur est souvent un particulier ou une société immobilière. Le locataire est un occupant temporaire (touriste, professionnel en mobilité, entreprise). L’État (commune, préfecture) joue un rôle clé via les autorisations ou régulations. Les plateformes (Airbnb, Booking) sont également des acteurs majeurs.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'COMPARATIF', 
'Ce bail se distingue par sa souplesse et sa brièveté, à l’opposé des baux d’habitation classiques. Il est plus risqué juridiquement et fiscalement. Il offre plus de rentabilité potentielle, mais avec une gestion plus active et encadrée.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'HISTORIQUE LEGISLATIF', 
'Le développement du bail courte durée s’est accéléré avec les plateformes numériques. Depuis 2014 (loi ALUR) et surtout 2018 (loi ELAN), de nombreuses communes ont instauré des règles restrictives. La législation continue d’évoluer pour encadrer ce type de location.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(6, 'CYCLE DE VIE', 
'Signature du bail → Enregistrement administratif (si requis) → Entrée dans les lieux → Séjour de courte durée → Sortie avec état des lieux → Fin du contrat sans renouvellement.');

--
--
--
--
--
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'JURIDIQUE', 
'Créé par la loi ELAN (2018), le bail mobilité est un contrat de location meublée de courte durée (1 à 10 mois) non renouvelable. Il est exclusivement réservé à des locataires en mobilité (formation, stage, mutation…). Le bail doit être écrit et respecter un modèle réglementaire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'LEGALE', 
'Le bail doit impérativement indiquer le motif de la mobilité du locataire. Sa durée est comprise entre 1 et 10 mois, non renouvelable ni reconductible. Le locataire peut donner congé à tout moment avec 1 mois de préavis. Aucun dépôt de garantie ne peut être exigé par le bailleur.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'FISCALE', 
'Les revenus locatifs sont imposés comme des BIC (location meublée). Le bailleur peut opter pour le régime micro-BIC ou réel. La TVA est en principe non applicable. La location est soumise à la CFE si elle présente un caractère professionnel.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'FINANCIERE', 
'Le loyer est librement fixé, sauf en zone d’encadrement renforcé. Les charges sont forfaitaires. Aucune garantie financière n’est exigée du locataire, mais le bailleur peut demander une garantie Visale. L’absence de dépôt de garantie constitue une exception notable.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'OPERATIONNELLE', 
'Le logement doit être meublé et respecter la liste minimale du décret de 2015. Le bailleur doit s’assurer du statut éligible du locataire (étudiant, stagiaire, en mission temporaire...). Le contrat doit être conforme au modèle imposé. L’assurance habitation peut être requise.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'URBANISTIQUE', 
'Le bail mobilité est soumis aux règles locales d’urbanisme et d’usage. Dans certaines villes, il peut être assimilé à de la location touristique s’il est détourné de sa finalité. En copropriété, des restrictions peuvent s’appliquer sur l’usage meublé temporaire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'RISQUES & CONTENTIEUX', 
'Les principaux risques concernent la requalification du bail (en bail meublé classique), les litiges liés à la non-éligibilité du locataire ou l’absence de contrat écrit. Le bailleur peut être sanctionné en cas de non-respect du cadre strict défini par la loi ELAN.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'ACTEURS', 
'Le bailleur est généralement un particulier ou une SCI. Le locataire doit justifier d’un statut temporaire (formation, études, mission, etc.). La garantie Visale (Action Logement) est fréquemment utilisée. Les agences ou plateformes peuvent encadrer le processus.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'COMPARATIF', 
'Le bail mobilité est plus souple que les baux meublés classiques (pas de dépôt, durée courte, préavis réduit) mais très encadré juridiquement. Il se distingue du bail étudiant ou du bail saisonnier, notamment par son objectif social et la garantie Visale.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'HISTORIQUE LEGISLATIF', 
'Introduit par la loi ELAN de 2018, le bail mobilité répond à un besoin de logement temporaire pour les publics en transition professionnelle ou scolaire. Il s’inscrit dans la politique de logement d’urgence et de simplification contractuelle.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(7, 'CYCLE DE VIE', 
'Signature du bail mobilité → Justification du statut éligible → Entrée dans les lieux → Paiement mensuel du loyer → Congé par le locataire → Sortie sans reconduction → Fin définitive du bail.');

--
--
--
--
--
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'JURIDIQUE', 
'Le bail de 1948 est régi par la loi du 1er septembre 1948. Il concerne des logements construits avant 1948, et occupés de manière continue depuis cette époque. Ce régime déroge fortement au droit commun, avec un encadrement très strict en faveur du locataire.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'LEGALE', 
'Les logements concernés sont classés en catégories (I, II, III, IV, V). Le contrat est à durée indéterminée, avec un droit au maintien dans les lieux transmissible aux héritiers dans certains cas. Le congé par le bailleur est extrêmement limité. Aucune expulsion sans relogement n’est permise.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'FISCALE', 
'Les loyers perçus sont très faibles, souvent très inférieurs aux loyers du marché. Ils sont néanmoins imposés comme revenus fonciers. Des exonérations fiscales partielles peuvent s’appliquer. Le propriétaire peut être soumis à la taxe foncière, mais bénéficie parfois d’allègements.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'FINANCIERE', 
'Le loyer est fixé selon une grille réglementée (surface, catégorie, confort) par la préfecture. Les révisions sont très encadrées. Les charges sont récupérables selon le droit commun. Le rendement locatif est extrêmement faible, ce qui rend ce type de bail peu attractif pour les bailleurs.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'OPERATIONNELLE', 
'La gestion d’un logement soumis à la loi de 1948 implique des contraintes importantes : entretien à la charge du bailleur, faibles recettes, contraintes de relogement. Toute tentative de transformation, vente ou rénovation doit respecter le statut protecteur du locataire en place.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'URBANISTIQUE', 
'Ces logements sont souvent situés dans des immeubles anciens, parfois dégradés, en cœur de ville. Toute opération d’urbanisme ou de réhabilitation doit respecter le statut des locataires et passer par des procédures spécifiques (déclassement, relogement, autorisation préfectorale).');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'RISQUES & CONTENTIEUX', 
'Les litiges concernent souvent le classement du logement, la transmission du droit au bail, ou le refus de congé. Les bailleurs peuvent être confrontés à une impossibilité de récupérer leur bien. Les recours sont juridictionnels (tribunal judiciaire) et les procédures longues.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'ACTEURS', 
'Le locataire est en général occupant depuis plusieurs décennies, ou héritier. Le bailleur est souvent contraint dans sa gestion. L’État (préfecture) joue un rôle clé dans l’encadrement de ce régime, ainsi que dans les procédures de sortie ou de réhabilitation.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'COMPARATIF', 
'Ce bail est le plus protecteur pour le locataire, mais aussi le plus contraignant pour le bailleur. Il se distingue radicalement des baux libres (loi de 1989, baux meublés, commerciaux) par son caractère figé, sa fiscalité spécifique et son absence de rentabilité.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'HISTORIQUE LEGISLATIF', 
'La loi du 1er septembre 1948 a été instaurée pour protéger les locataires après la guerre. Son application a été progressivement restreinte. Depuis les années 1990, aucune nouvelle entrée dans le régime n’est possible. Il tend à disparaître naturellement par extinction des droits existants.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(8, 'CYCLE DE VIE', 
'Occupation continue → Encadrement strict du loyer → Transmission possible aux descendants (sous conditions) → Décès ou départ → Fin naturelle du bail → Sortie du régime de 1948.');
--
--
--
--
--
INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'JURIDIQUE', 
'Le bail Pinel est un contrat de location nue classique, encadré par la loi du 6 juillet 1989. Il s’inscrit dans le cadre d’un investissement locatif bénéficiant d’une réduction d’impôt, sous conditions. Le logement doit être loué à titre de résidence principale.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'LEGALE', 
'Le bail doit respecter une durée minimale de 6 ou 9 ans, selon l’engagement pris par le propriétaire. Le locataire doit respecter des plafonds de ressources. Le logement doit être situé en zone éligible (A, Abis, B1) et répondre aux normes énergétiques (RT 2012 ou RE 2020).');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'FISCALE', 
'Le dispositif Pinel permet une réduction d’impôt de 10,5 à 21 % du montant investi, selon la durée de location (6, 9 ou 12 ans). Le loyer est plafonné. Le non-respect des conditions entraîne la reprise de l’avantage fiscal. Le bien doit être conservé pendant toute la durée d’engagement.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'FINANCIERE', 
'Le loyer est plafonné selon la zone géographique (ex : 10,93 €/m² en zone B1 en 2024). Les revenus du locataire doivent être inférieurs à des seuils fixés chaque année. Le bailleur ne peut exiger qu’un mois de dépôt de garantie. Les charges sont récupérables dans le cadre normal du bail.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'OPERATIONNELLE', 
'Le logement doit être loué nu dans les 12 mois suivant l’achèvement ou l’acquisition. Le locataire ne peut pas être un membre du foyer fiscal du bailleur (sauf exceptions). Un état des lieux, une notice énergétique et un bail conforme à la loi de 1989 sont requis.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'URBANISTIQUE', 
'Le logement doit se situer dans une zone tendue définie par décret (A, A bis, B1). Il doit respecter les normes environnementales en vigueur au moment de la construction. La conformité est vérifiée à travers le DPE et l’attestation de respect des normes énergétiques.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'RISQUES & CONTENTIEUX', 
'Les principaux risques sont la perte de l’avantage fiscal (défaut de location dans les délais, dépassement de loyers ou de ressources). Des requalifications fiscales sont possibles en cas d’erreur. Le bailleur doit conserver les justificatifs pendant toute la durée de l’engagement.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'ACTEURS', 
'Le bailleur est un investisseur particulier, souvent via un promoteur ou un conseiller en gestion de patrimoine. Le locataire doit être éligible selon ses revenus. L’administration fiscale contrôle le respect du dispositif. Le notaire peut formaliser l’acte initial d’acquisition.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'COMPARATIF', 
'Le bail Pinel reprend les règles du bail d’habitation classique mais y ajoute des contraintes fiscales et réglementaires. Il est moins flexible que la location libre, mais plus avantageux fiscalement. Il se distingue du bail meublé, exclu du dispositif.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'HISTORIQUE LEGISLATIF', 
'Créé par la loi de finances 2015, le dispositif Pinel remplace le dispositif Duflot, avec plus de souplesse (possibilité de louer à un ascendant/descendant). Il est progressivement réduit depuis 2023 (Pinel+ et limitation des taux). La fin du dispositif est prévue au 31 décembre 2024.');

INSERT INTO type_bail_info (fk_type_bail, label, note)
VALUES 
(9, 'CYCLE DE VIE', 
'Acquisition du logement → Signature du bail dans les 12 mois → Respect des plafonds → Déclaration fiscale annuelle → Suivi pendant 6 à 12 ans → Fin de l’engagement → Fin de l’avantage fiscal ou conservation en patrimoine libre.');
--
--
--
--
--
-- Bail emphytéotique (type_bail = 10)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(10, 'Juridique', 'Le bail emphytéotique est un bail de très longue durée (entre 18 et 99 ans), prévu aux articles L451-1 et suivants du Code rural et de la pêche maritime. Il confère un droit réel immobilier au preneur.'),
(10, 'Légale', 'Le preneur peut construire, percevoir les fruits du bien, et hypothéquer ses droits. À la fin du bail, les constructions reviennent au bailleur sauf stipulation contraire.'),
(10, 'Fiscale', 'Le bail emphytéotique n’entraîne pas de transfert de propriété : le preneur peut déduire les redevances en charges, mais ne peut pas amortir l’immeuble. Le bailleur est imposé sur les revenus fonciers.'),
(10, 'Financière', 'Le loyer est généralement symbolique ou faible. La valeur du droit repose sur la longue durée et les investissements réalisés. Il peut faciliter des montages immobiliers à moindre coût initial.'),
(10, 'Opérationnelle', 'Le preneur agit comme un quasi-propriétaire : il construit, exploite, entretient, et supporte les charges du bien pendant toute la durée du bail.'),
(10, 'Urbanistique', 'Ce bail est souvent utilisé pour des opérations d’aménagement ou de réhabilitation, notamment dans les secteurs publics ou parapublics. Il facilite la dissociation du foncier et du bâti.'),
(10, 'Risques & Contentieux', 'Les principaux contentieux concernent la restitution des lieux, la dégradation des constructions, ou le non-respect des engagements contractuels par le preneur.'),
(10, 'Acteurs', 'Les collectivités territoriales, hôpitaux, établissements publics fonciers, et promoteurs sont souvent impliqués. Le bail est prisé pour les projets d’intérêt général ou d’investissement long terme.'),

-- Thématiques optionnelles
(10, 'Cycle de vie', '1. Signature du bail (18 à 99 ans) → 2. Prise de possession et travaux éventuels → 3. Exploitation/gestion sur longue durée → 4. Fin du bail : restitution avec ou sans les constructions selon les clauses.'),
(10, 'Comparatif', 'Contrairement aux baux classiques, le bail emphytéotique transfère un droit réel au preneur pour une très longue durée. Il se distingue du bail à construction qui impose une obligation de construire, et du bail civil par sa durée et ses effets.'),
(10, 'Historique législatif', 'Le bail emphytéotique est issu du droit romain et a été codifié dans le Code rural. Il a été modernisé pour répondre aux besoins des collectivités et à l’essor des montages immobiliers publics-privés.');
--
--
--
--
--
-- Bail précaire (type_bail = 11)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(11, 'Juridique', 'Le bail précaire, aussi appelé convention d’occupation précaire, est un contrat dérogatoire de courte durée, basé sur l’article 1709 du Code civil. Il ne constitue pas un véritable bail commercial.'),
(11, 'Légale', 'Ce type de contrat repose sur un besoin temporaire du bailleur (ex : travaux, cession, requalification...). Il doit clairement exprimer cette précarité. La jurisprudence veille au respect du caractère exceptionnel.'),
(11, 'Fiscale', 'Les revenus perçus sont imposés comme revenus fonciers pour le bailleur. Le preneur ne peut amortir les travaux. Les règles fiscales sont souples mais doivent respecter la durée temporaire du contrat.'),
(11, 'Financière', 'Le montant du loyer est librement fixé. Il peut être symbolique ou indexé. Peu de garanties sont exigées du preneur. Ce contrat permet de limiter les coûts en cas d’occupation de courte durée.'),
(11, 'Opérationnelle', 'Utilisé pour occuper temporairement un local sans s’engager sur un bail long. Le preneur assume peu de charges. Idéal pour des phases transitoires ou tests commerciaux.'),
(11, 'Urbanistique', 'Utilisé pour des bâtiments en attente de requalification, ou pour occuper un local avant un chantier. Il permet une valorisation temporaire d’espaces vacants.'),
(11, 'Risques & Contentieux', 'Les risques concernent la requalification en bail commercial si le contrat n’est pas strictement temporaire. Cela entraîne la perte du caractère précaire et l’application du statut des baux commerciaux.'),
(11, 'Acteurs', 'Les bailleurs publics ou privés l’utilisent pour occuper des lieux vacants ou en transition. Les associations, start-ups ou artistes sont souvent preneurs.'),

-- Thématiques optionnelles
(11, 'Cycle de vie', '1. Signature pour une durée courte et motivée (souvent < 1 an) → 2. Occupation temporaire → 3. Fin automatique ou expulsion sans droit au renouvellement ni indemnité.'),
(11, 'Comparatif', 'Le bail précaire se distingue du bail commercial par sa courte durée et l’absence de droit au renouvellement. Contrairement au bail dérogatoire, il n’est pas soumis au statut des baux commerciaux.'),
(11, 'Historique législatif', 'Longtemps ignoré des textes, le bail précaire a été reconnu par la jurisprudence, notamment par la Cour de cassation. Il a été progressivement encadré pour éviter les abus de requalification.');

--
--
--
--
--
-- Comodat (prêt à usage) - type_bail = 12
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(12, 'Juridique', 'Le commodat ou prêt à usage est défini à l’article 1875 du Code civil. Il s’agit d’un contrat par lequel une personne prête un bien à une autre pour qu’elle en fasse usage, à titre gratuit, pendant un certain temps ou pour un usage déterminé.'),
(12, 'Légale', 'Le contrat de commodat est conclu à titre gratuit. Il n’emporte aucun transfert de propriété ni droit réel. Le preneur doit restituer le bien à l’échéance ou à la demande du prêteur si aucun terme n’est prévu.'),
(12, 'Fiscale', 'Le prêt étant gratuit, il n’y a pas de revenu imposable pour le prêteur, sauf si un avantage indirect peut être caractérisé. Le bien reste dans le patrimoine du prêteur pour les impôts.'),
(12, 'Financière', 'Aucun loyer n’est perçu. Le prêteur conserve les charges de propriété (taxes, gros travaux). Le preneur peut assumer les charges d’usage (entretien courant, fluides).'),
(12, 'Opérationnelle', 'Utilisé entre proches, associations, ou pour des occupations de faveur. Il n’offre pas de garanties de stabilité au preneur. Sa souplesse est utile pour des usages temporaires, informels ou à but non lucratif.'),
(12, 'Urbanistique', 'Peut être utilisé pour des occupations temporaires à but social ou culturel dans des bâtiments vacants. Permet de valoriser des espaces sans contrepartie financière.'),
(12, 'Risques & Contentieux', 'Le principal risque est la requalification du contrat en bail si un loyer est exigé ou si l’occupation dure longtemps sans contrôle du prêteur. Le prêteur peut demander la restitution à tout moment sauf durée convenue.'),
(12, 'Acteurs', 'Souvent utilisé par des particuliers entre eux, ou par des collectivités avec des associations. C’est un outil de mise à disposition simple et souple dans un cadre de confiance.'),

-- Thématiques optionnelles
(12, 'Cycle de vie', '1. Conclusion du contrat écrit ou verbal → 2. Mise à disposition gratuite du bien → 3. Usage par l’emprunteur → 4. Restitution à l’échéance ou sur demande du prêteur.'),
(12, 'Comparatif', 'Contrairement au bail, le commodat ne génère aucun loyer ni droit au maintien. Il est gratuit et précaire. Il se distingue du prêt à usage onéreux ou des conventions d’occupation précaire.'),
(12, 'Historique législatif', 'Le commodat est un contrat ancien, codifié dès 1804 dans le Code civil. Sa pratique s’est élargie avec les besoins des collectivités et associations, mais sans réforme structurelle récente.');
--
--
--
--
--
-- Bail à construction (type_bail = 13)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(13, 'Juridique', 'Le bail à construction est régi par les articles L251-1 à L251-4 du Code de la construction et de l’habitation. Il confère au preneur un droit réel immobilier à condition de construire sur le terrain loué.'),
(13, 'Légale', 'Le bail impose au preneur l’obligation de construire sur le terrain. Sa durée minimale est de 18 ans, et peut aller jusqu’à 99 ans. À l’expiration, les constructions reviennent au bailleur, sauf clause contraire.'),
(13, 'Fiscale', 'Le preneur peut amortir les constructions édifiées. Le bailleur peut être imposé au titre des revenus fonciers ou des BIC selon son régime fiscal. Le bail est souvent assorti d’un loyer faible.'),
(13, 'Financière', 'Permet au preneur de valoriser un terrain sans l’acheter. Le coût initial est limité au loyer du bail, qui est souvent faible. Le financement repose surtout sur les constructions à réaliser.'),
(13, 'Opérationnelle', 'Le preneur agit comme un quasi-propriétaire, responsable de la construction, de l’entretien et de la gestion. Le bail est souvent utilisé dans des montages publics-privés ou pour la production de logements.'),
(13, 'Urbanistique', 'Utile pour optimiser l’usage d’un foncier public sans vente. Le bail favorise les politiques d’aménagement urbain durable ou de requalification de friches.'),
(13, 'Risques & Contentieux', 'Les principaux contentieux concernent le non-respect de l’obligation de construire, la qualité des ouvrages, ou la restitution des constructions en fin de bail.'),
(13, 'Acteurs', 'Utilisé par les établissements publics, collectivités, bailleurs sociaux, promoteurs ou entreprises souhaitant développer sans acquérir le foncier.'),

-- Thématiques optionnelles
(13, 'Cycle de vie', '1. Signature du bail → 2. Construction dans le délai prévu → 3. Exploitation par le preneur → 4. Fin du bail : transfert des constructions au bailleur ou prorogation éventuelle.'),
(13, 'Comparatif', 'Contrairement au bail emphytéotique, le bail à construction impose une obligation de construire. Il se distingue aussi du bail commercial, qui ne confère pas de droit réel.'),
(13, 'Historique législatif', 'Créé par la loi du 16 décembre 1964, le bail à construction visait à stimuler l’investissement sans aliéner le foncier. Il a été largement utilisé par les organismes publics dans les années 1980 et connaît un regain d’intérêt avec les projets d’aménagement urbain.');

--
--
--
--
--
-- Bail réel solidaire (type_bail = 14)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(14, 'Juridique', 'Le bail réel solidaire (BRS) est un contrat encadré par l’ordonnance n° 2016-985 du 20 juillet 2016. Il dissocie la propriété du foncier (conservée par un Organisme de Foncier Solidaire - OFS) de celle du bâti (acquise par le ménage).'),
(14, 'Légale', 'Le BRS est conclu pour une durée de 18 à 99 ans. Il impose au preneur des conditions de ressources et un usage exclusif de résidence principale. Le preneur peut céder son droit dans un cadre réglementé.'),
(14, 'Fiscale', 'L’acquéreur du bâti bénéficie d’un prix de sortie plafonné et d’une TVA réduite à 5,5 %. L’OFS reste propriétaire du terrain, qu’il met à disposition via une redevance modérée.'),
(14, 'Financière', 'Permet d’acheter uniquement le bâti à un prix réduit, tout en versant une redevance mensuelle à l’OFS. Rend l’accession à la propriété plus abordable pour les ménages modestes.'),
(14, 'Opérationnelle', 'L’acheteur devient propriétaire du logement, en assure l’entretien, et l’occupe en résidence principale. Il peut revendre son droit selon les plafonds définis, et sous conditions de ressources pour le repreneur.'),
(14, 'Urbanistique', 'Le BRS est un outil de production de logements abordables en zone tendue, favorisant la mixité sociale et la stabilisation de l’occupation résidentielle sur le long terme.'),
(14, 'Risques & Contentieux', 'Les risques concernent le non-respect de l’usage en résidence principale, les impayés de redevance, ou les difficultés à revendre dans les plafonds autorisés.'),
(14, 'Acteurs', 'Les Organismes de Foncier Solidaire (OFS), agréés par l’État, sont les porteurs du foncier. Les opérateurs HLM, collectivités locales et certains promoteurs participent aux opérations BRS.'),

-- Thématiques optionnelles
(14, 'Cycle de vie', '1. Création d’un OFS → 2. Acquisition du foncier par l’OFS → 3. Construction ou réhabilitation du bâti → 4. Cession du bâti en BRS → 5. Occupation en résidence principale → 6. Revente encadrée.'),
(14, 'Comparatif', 'Le BRS diffère des autres baux (comme le bail à construction ou emphytéotique) par sa finalité sociale, sa dissociation foncier/bâti, et ses conditions réglementaires strictes. Il se distingue aussi de l’accession libre par son encadrement du prix de revente.'),
(14, 'Historique législatif', 'Créé par l’ordonnance de 2016, le BRS s’inspire du Community Land Trust anglo-saxon. Son cadre a été renforcé par les lois ELAN (2018) et 3DS (2022) pour faciliter l’essor des OFS et répondre à la crise du logement.');

--
--
--
--
--
-- Bail social / très social (type_bail = 15)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(15, 'Juridique', 'Le bail social est un contrat de location signé entre un bailleur social (généralement un organisme HLM) et un locataire respectant des conditions de ressources. Il est encadré par la loi du 6 juillet 1989 et par le Code de la construction et de l’habitation.'),
(15, 'Légale', 'Le bail est conclu pour une durée de 6 ans (ou 3 ans si le bailleur est une personne physique). Le logement doit être la résidence principale du locataire. Le respect des plafonds de ressources et du loyer conventionné est obligatoire.'),
(15, 'Fiscale', 'Les bailleurs bénéficient d’exonérations fiscales (exonération partielle de taxe foncière, régime du logement social, aides à la pierre). Le locataire peut percevoir des aides (APL).'),
(15, 'Financière', 'Les loyers sont plafonnés en fonction de la zone géographique et du conventionnement (PLAI, PLUS, PLS). Le locataire peut bénéficier d’aides au logement et de dispositifs d’accompagnement social.'),
(15, 'Opérationnelle', 'Le bailleur est responsable de l’entretien et des travaux. Le locataire doit respecter ses obligations (loyer, bon usage du logement). Des dispositifs d’accompagnement peuvent être mis en œuvre.'),
(15, 'Urbanistique', 'Le bail social s’inscrit dans les politiques publiques d’aménagement du territoire et de mixité sociale. Il contribue à équilibrer l’offre de logements sur les territoires, notamment dans les zones tendues.'),
(15, 'Risques & Contentieux', 'Les contentieux les plus fréquents concernent les impayés de loyers, les troubles de voisinage, ou l’inéligibilité aux conditions d’attribution. Des procédures d’expulsion encadrées sont prévues.'),
(15, 'Acteurs', 'Les bailleurs sociaux (OPH, ESH, SEM, coopératives HLM), les services de l’État, les collectivités locales et les réservataires (Action Logement, DALO, etc.) interviennent dans l’attribution et la gestion des logements sociaux.'),

-- Thématiques optionnelles
(15, 'Cycle de vie', '1. Demande et instruction du dossier → 2. Attribution par une commission → 3. Signature du bail et entrée dans les lieux → 4. Suivi de l’occupation et des droits → 5. Fin du bail ou relogement.'),
(15, 'Comparatif', 'Le bail social se distingue du bail libre par ses loyers plafonnés, ses critères d’attribution et l’implication d’un bailleur social. Il est à opposer au bail réel solidaire (BRS) ou aux conventions d’occupation précaire.'),
(15, 'Historique législatif', 'Le logement social trouve ses racines dans les politiques publiques du XXe siècle. Les lois de 1989 (relations locatives), 2000 (SRU), 2007 (DALO) et 2018 (ELAN) ont progressivement structuré et renforcé les obligations en matière de logement social.');
--
--
--
--
--
-- Bail à réhabilitation (type_bail = 16)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(16, 'Juridique', 'Le bail à réhabilitation est prévu par l’article L252-1 du Code de la construction et de l’habitation. C’est un contrat par lequel un propriétaire (souvent public) confie un immeuble à un preneur chargé de sa réhabilitation, sans transfert de propriété.'),
(16, 'Légale', 'Il s’agit d’un contrat de droit public ou privé, selon la nature des parties. La durée est généralement de 12 à 30 ans. Le preneur (souvent un organisme social) s’engage à réaliser des travaux et à gérer le bien réhabilité.'),
(16, 'Fiscale', 'Le bailleur conserve la propriété et peut bénéficier d’une exonération de taxe foncière. Le preneur peut percevoir des loyers (dans le cas d’une sous-location sociale) et bénéficier d’aides à la réhabilitation.'),
(16, 'Financière', 'Le preneur finance les travaux avec des subventions publiques ou sur fonds propres. Il perçoit généralement les loyers issus de la gestion locative pendant la durée du bail pour amortir l’investissement.'),
(16, 'Opérationnelle', 'Le preneur assure les travaux, la gestion locative, l’entretien et la maintenance. Il rend le bien en bon état au terme du bail. Le bail est un outil d’intervention rapide sur le parc immobilier dégradé.'),
(16, 'Urbanistique', 'Utilisé dans le cadre des politiques de requalification du bâti ancien ou vacant, souvent en centre-ville. Il permet d’éviter la vente d’immeubles appartenant à des personnes publiques.'),
(16, 'Risques & Contentieux', 'Les litiges concernent souvent l’exécution ou la qualité des travaux, le respect des délais, ou les conditions de restitution du bien. Une mauvaise évaluation des coûts ou du patrimoine peut compromettre l’équilibre du projet.'),
(16, 'Acteurs', 'Les propriétaires sont souvent des collectivités, hôpitaux, ou institutions publiques. Les preneurs sont des bailleurs sociaux, associations ou opérateurs agréés en charge de la réhabilitation.'),

-- Thématiques optionnelles
(16, 'Cycle de vie', '1. Signature du bail entre propriétaire et preneur → 2. Travaux de réhabilitation → 3. Mise en location et gestion → 4. Fin du bail : restitution du bien au propriétaire, en bon état.'),
(16, 'Comparatif', 'Contrairement au bail à construction ou emphytéotique, le bail à réhabilitation ne donne pas de droit réel au preneur. Il est axé sur la rénovation et la gestion temporaire, sans transfert de propriété ni revente possible.'),
(16, 'Historique législatif', 'Introduit par la loi du 23 décembre 1986, le bail à réhabilitation répondait aux besoins de valorisation du patrimoine public vacant ou dégradé. Il a été renforcé par les politiques de rénovation urbaine (ANRU, Plan Action Cœur de Ville).');
--
--
--
--
--
-- Bail commercial dérogatoire (type_bail = 17)
INSERT INTO type_bail_info (fk_type_bail, label, note) VALUES
-- Thématiques principales
(17, 'Juridique', 'Le bail commercial dérogatoire est prévu à l’article L145-5 du Code de commerce. Il permet de louer un local à usage commercial sans appliquer le statut protecteur des baux commerciaux, pour une durée maximale de 3 ans.'),
(17, 'Légale', 'Ce bail doit obligatoirement être écrit et signé avant l’entrée dans les lieux. Il n’est pas renouvelable au-delà de 3 ans sans requalification automatique en bail commercial soumis au statut.'),
(17, 'Fiscale', 'Le régime fiscal est similaire à celui d’un bail commercial classique : loyers imposés chez le bailleur, charges récupérables possibles. Le locataire ne peut amortir les travaux sauf accord spécifique.'),
(17, 'Financière', 'Le loyer est librement fixé. Il peut être plus élevé qu’un bail classique du fait de la souplesse du contrat. Les charges, dépôts de garantie et conditions peuvent être négociés librement.'),
(17, 'Opérationnelle', 'Ce bail est souvent utilisé pour tester une activité commerciale, occuper un local temporairement ou pendant des travaux. Il permet une sortie rapide sans les contraintes d’un bail de 9 ans.'),
(17, 'Urbanistique', 'Peut être mobilisé pour valoriser temporairement un local vacant ou en attente de reconversion. Il favorise l’occupation commerciale flexible en centre-ville.'),
(17, 'Risques & Contentieux', 'Les risques concernent principalement la requalification du bail en bail commercial si la durée ou la reconduction tacite excèdent les seuils légaux. La rédaction doit être rigoureuse.'),
(17, 'Acteurs', 'Utilisé par des commerçants, artisans, pop-up stores, ou bailleurs souhaitant éviter l’engagement long du statut commercial. Souvent mobilisé par des opérateurs privés ou collectivités pour l’activation de friches.'),

-- Thématiques optionnelles
(17, 'Cycle de vie', '1. Signature du bail écrit avant entrée dans les lieux → 2. Occupation pour une durée maximale de 3 ans → 3. Fin du contrat sans droit au renouvellement → 4. Possibilité de signer un bail commercial statutaire.'),
(17, 'Comparatif', 'Contrairement au bail commercial classique, le bail dérogatoire ne donne aucun droit au renouvellement ni à l’indemnité d’éviction. Il est limité à 3 ans, sans prorogation tacite. À l’inverse du bail précaire, il suppose un usage commercial réel.'),
(17, 'Historique législatif', 'Le régime du bail dérogatoire a été introduit pour assouplir le droit commercial. Il a été clarifié par la loi Pinel (2014), qui a renforcé les conditions formelles pour éviter les requalifications.');
