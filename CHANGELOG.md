# Changelog

## 0.3.1.0

### Changed
- **Prices for RLRM 1.5.** RLRM 1.5 values each bird on its meat and on its worth as breeding stock, or a hen on
  her eggs, instead of reading the price off a list by age. Every breed in the pack now has its own values,
  worked out the way RLRM prices its own chicken:
  - Meat follows RLRM's chicken a kg (2 for its hen at 6 months), times the breed's factor. Ducks fetch twice a
    chicken's price a kg, turkeys 2½ times and geese 4 times.
  - Breeding stock keeps its old price next to RLRM's own hen (34): from 21 for a Hybrid Brown Layer hen and 61
    for a Light Brahma hen to 79 for an Embden goose and 125 for a Broad Breasted White turkey hen. Roosters,
    drakes, ganders and toms are valued as breeding stock too, as RLRM's rooster is.
  - A laying hen sells for a year of her eggs when that is worth more, as the Hybrid Brown Layer and the Khaki
    Campbell do.
- **Growth curves.** Chicks grow on RLRM 1.5's chicken growth curves, fast at first, instead of in a straight
  line: sooner for the breeds that lay early and later for the heavy ones. Ducklings, goslings and poults grow at
  their kind's own pace, and the heritage turkeys and the Rouen more slowly.
- **Heaviest weights** follow RLRM 1.5's chicken: a bird can reach about 1.9 times its grown weight.
- **Needs RLRM 1.5** (1.5.0.0 or newer) for these prices. With an older RLRM they won't match the README tables.
- After updating, refresh the animal dealer so its stock is made on the new growth curves.

### Fixed
- **Insemination keeps to each kind.** RLRM's semen dealer sells drake, gander and tom straws next to the
  roosters', and RLRM let any of them inseminate any bird in the coop: a duck could take a rooster's straw, or a
  hen a gander's. Now a duck takes only a drake's straw, a goose a gander's and a turkey a tom's, as in natural
  breeding. Any other straw is refused with RLRM's "same species" message.
- The README no longer says a gander fathers young until 10. RLRM gives every bird in the coop a chicken's lifespan,
  so very few live past 6.

## 0.3.0.1

### Fixed
- **Duck eyes:** every duck and drake has dark eyes again. The Pekin duck and drake had white eyes, and the other
  breeds' eyes barely showed.
- **A fleck by the duck's eye:** the small orange or yellow-green fleck just in front of each duck's eye is gone.
- The duck store pictures show the new eyes.

## 0.3.0.0

### Added
- **4 duck breeds:** the Pekin, the Khaki Campbell, the Rouen and the Cayuga. Each comes as a duck and a drake.
- **4 goose breeds:** the Embden, the Toulouse, the Chinese and the Pilgrim. Each comes as a goose and a gander.
- **4 turkey breeds:** the Broad Breasted White, the Bronze, the Bourbon Red and the Narragansett. Each comes as a
  hen and a tom.
- **Duck, goose and turkey models**, moving with the chicken's animations. They live in the chicken coop.
- **A detailed turkey:** a new turkey model, with its bare head, snood and wattle, and a beard on the tom. The
  turkey hen is a model of her own at 80 % of the tom's size, with a short snood and a small wattle.
- **A detailed duck:** a new, finely sculpted duck model, with its feathers, folded wings, bill and feet modelled
  in relief.
- **Detailed feathers:** the goose's feathers lie in overlapping rows that catch the light. Both birds have eyes
  with an iris and a lid, nostrils, and a nail at the tip of the bill.
- **Natural lying and preening:** a duck, goose or turkey lies level on its belly with its head up, instead of
  sitting back on its rump and tail as a chicken does. A preening bird sits on the ground, not sunk into it. A grazing goose's long neck bends in one smooth curve, and its
  tail and wing feathers stay together as it moves.
- **Breed shapes:**
  - the Pekin stands upright, with a full breast and its tail held up
  - the Khaki Campbell is slim and upright
  - the Rouen is broad and low, with a deep keel
  - the Toulouse has a dewlap under its bill and a low double paunch
  - the Chinese goose has a knob on its bill and a slender, upright neck
  - every drake has curled tail feathers
- **Feather patterns:** the Toulouse, Chinese and Pilgrim geese show rows of pale-edged feathers, and the Rouen
  duck is finely pencilled. The Bronze and Narragansett turkeys have barred wings and a banded tail, and the
  Bronze hen white-edged breast feathers.
- **Plumage for each breed and each sex.** The Khaki Campbell and Rouen drakes have their own colours, and the
  Pilgrim gander is white while the goose is grey.
- **Ducklings, goslings and poults:** the chick with a flat duck's bill, or with its own beak for the poults, in
  each breed's own down. Goslings and poults are a size bigger. The Pilgrim's young ganders and young geese
  differ.
- **Stats, laying and hatch sizes for each breed.** Duck, goose and turkey eggs are larger than a hen's, so each
  egg adds more to the pallet. A turkey lays best in its first two seasons.
- **Breeding by kind:** ducks breed only with drakes, geese only with ganders and turkeys only with toms, and
  roosters sire only chicks. A drake stays fertile until 6 years old, a gander until 10 and a tom until 5.
- **Store pictures** for each duck, goose and turkey breed: the young, the female and the male.
- **Livestock trailer:** the ducks, geese and turkeys ride in the trailer in their own plumage.
- **Calls of their own:** ducks quack, drakes rasp, geese honk (the Chinese goose with its own high trumpet), toms
  gobble and turkey hens cluck, and the ducklings, goslings and poults peep. The calls are cut from public-domain
  (CC0) recordings, cleaned and levelled to the chickens' calls.
- **Footsteps:** the ducks, geese and turkeys and their young patter as they walk and run, a step each time a foot
  comes down (the chicken's footsteps, which the base game's chickens never play).

## 0.2.0.0

### Added
- **Feathered legs for the Light Brahma:** feathers down the outside of the legs and along the outer toe.
- **Booted feet for the Pekin:** long feathers all round the legs, over the outer and middle toes.
- **A rose comb for the Silver Laced Wyandotte:** low, broad and flat, with a spike behind.
- **A pea comb for the Light Brahma:** small and low, with smaller wattles.
- **A rounder, lower body for the Pekin:** a fuller underside that hides the thighs.
- Each new look is on the hen and the rooster, in the pen and in the livestock trailer, and the leg feathers take
  each bird's own plumage.

### Changed
- The store pictures of the Light Brahma, the Pekin and the Silver Laced Wyandotte show their new looks.

## 0.1.0.0

The first version.

### Added
- **11 chicken breeds for RLRM.** The commercial layers are the Hybrid Brown Layer and the White Leghorn. The
  dual-purpose breeds are the Rhode Island Red, Australorp, Light Sussex, Buff Orpington, Barred Plymouth Rock,
  Cuckoo Marans and Silver Laced Wyandotte. The Light Brahma is the heavy breed, and the Pekin the bantam. Each
  comes as a hen and a rooster.
- **Plumage for each breed**, on the hen, the rooster and the chick. The Pekin comes in five colours.
- **Stats for each breed:** weight, price, feed, straw, manure, and the age a bird first lays or breeds.
- **A laying curve for each breed:** eggs a year, the age of the first egg, and how long a hen keeps laying
  well. The hybrid lays the most and is worn out soonest; the Pekin lays few, small eggs.
- **A hatch size for each breed.** Only the pack's hens are changed.
- **Sizes.** The Hybrid and the Leghorn are 90 % of the base game's hen, the Buff Orpington 108 %, the Light
  Brahma 116 % and the Pekin 62 %, in the pen and in the livestock trailer, with their chicks sized to match.
  Each moves with the base game's animations at its size.
- **Store pictures** for each breed: chick, hen and rooster.
- **Livestock trailer:** each bird wears its breed's plumage in the trailer.
