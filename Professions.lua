local _, Journal = ...

Journal.guides[#Journal.guides + 1] = {
    id = "engineering-goggles",
    category = "Professions",
    series = "Engineering",
    title = "Engineering Goggles",
    farm = {
        where = "Engineering trainers",
        source = "Learn shows who can learn the recipe. Attune lists everyone who can attune the goggles. Class filters apply to attunement. Estimates use armor proficiency when class data is unavailable.",
        groups = {
            { id = "outland", title = "Engineering 350", note = "The Burning Crusade",
                items = {
                    { id = 32495, name = "Powerheal 4000 Lens", learner = "Priest", requiredArmor = 1 },
                    { id = 32480, name = "Magnified Moon Specs", learner = "Druid", requiredArmor = 2 },
                    { id = 32479, name = "Wonderheal XT40 Shades", learner = "Druid", requiredArmor = 2 },
                    { id = 32476, name = "Gadgetstorm Goggles", learner = "Shaman", requiredArmor = 3 },
                    { id = 32475, name = "Living Replicator Specs", learner = "Shaman", requiredArmor = 3 },
                    { id = 32472, name = "Justicebringer 2000 Specs", learner = "Paladin", requiredArmor = 4 },
                } },
            { id = "northrend", title = "Engineering 440", note = "Wrath of the Lich King",
                items = {
                    { id = 42554, name = "Greensight Gogs", learner = "Druid", requiredArmor = 2 },
                    { id = 42555, name = "Electroflux Sight Enhancers", learner = "Shaman", requiredArmor = 3 },
                    { id = 44949, name = "Unbreakable Healing Amplifiers", learner = "Paladin", requiredArmor = 4 },
                } },
        },
    },
}
