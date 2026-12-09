#!/bin/bash
set -eo pipefail

echo Adding custom history
./.builder/scripts/post_updateHistory.sh

if [[ ${ENV} == "uat" || ${ENV} == "prod" ]]; then
    echo Update uat domain urls
    ./.builder/scripts/post_updateurls.sh
fi;

echo running PlantUML ...
 ./.builder/scripts/post_genPlantumlImages.sh

echo running raw image generation ...
./.builder/scripts/post_copyRawImages.sh

echo versioning ImmSotAPI.yaml

VERSION=$(yq '.version' sushi-config.yaml)
yq -i ".info.version |= \"${VERSION}\"" immsot-ig-template-local/package/content/ImmSoTAPI.yaml

./.builder/scripts/transform_to_marketplace_spec.sh

# copy the openapi spec into the published outputs
cp immsot-ig-template-local/package/content/*.yaml output

# if publisher generated a language folder (e.g. output/en/), also copy the specs there
if [[ -d output/en ]]; then
    cp immsot-ig-template-local/package/content/*.yaml output/en
    cp output/*.zip output/en
fi

echo "✅ post-build.sh complete"
