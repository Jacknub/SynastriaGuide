local _, Journal = ...

Journal.guides[#Journal.guides + 1] = {
    id = "naxxramas-gold",
    category = "Gold",
    series = "Naxxramas Gold Farm",
    title = "Naxxramas Gold Farm",
    goldFarm = {
        before = "If you still have raid gear to attune in Wrath or TBC, work on those clears first. You'll earn a decent amount of gold while working toward 100% attunement for entire raids.",
        routeIntro = "Farm Naxxramas on 25-player. Aim for runs of at least 1:30 to stay within the 40-instance-per-hour cap. The farm pays off when you can kill bosses quickly and keep moving.",
        routes = {
            { title = "Plague + Arachnid", note = "Start here. Clear the Plague Quarter and take its exit teleporter back to the hub. Clear the Arachnid Quarter, teleport back to the hub, then walk out and reset." },
            { title = "Plague + Construct + Arachnid", note = "Add the first three Construct bosses: Patchwerk, Grobbulus, and Gluth. Pull Gluth from the edge of the pipe with a ranged ability, then run back to the hub and finish in Arachnid. With a mastered Dragonblight Warp or a Warlock's Demonic Circle, you can finish in Construct, drop in to kill Gluth, then teleport out of his room." },
            { title = "Plague + Construct", note = "Clear Plague and the first three Construct bosses. This route is easiest to reset with a teleport out after Gluth. Otherwise, pull him from the pipe and run back." },
        },
        preferred = {
            { title = "Shadowstep Rogue", note = "Once Preparation + Shadowstep hits for 9.2 million damage, you can one-shot every boss in the Plague and Arachnid Quarters except Loatheb, the final Plague boss. For Loatheb, swap specs or use Shadow Dance and hit him with Shadowstep again." },
            { title = "Arcane Mage", note = "One-shot bosses as you move through the Plague and Arachnid Quarters." },
        },
        specs = {
            { class = "DEATHKNIGHT", spec = "Frost/Lich or Unholy Rune" },
            { class = "DRUID", spec = "Sage/Balance farming build" },
            { class = "HUNTER", spec = "Volley or Volley hybrid (4 Survival or Marksmanship, 1 movement-speed Volley)" },
            { class = "MAGE", spec = "Arcane" },
            { class = "ROGUE", spec = "Subtlety (Shadowstep)" },
            { class = "SHAMAN", spec = "Elemental with Summon Waving" },
            { class = "WARLOCK", spec = "Hellfire" },
            { class = "WARRIOR", spec = "Charge build" },
        },
        poorSpecs = {
            { class = "PALADIN", spec = "Shadow for ranged and AoE damage" },
            { class = "PRIEST", spec = "Shadow or Spirits" },
        },
    },
}
