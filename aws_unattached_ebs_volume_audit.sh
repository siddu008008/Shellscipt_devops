#!/bin/bash

REPORT="unattached_volumes.csv"

REGIONS="ap-south-1 us-east-1"

# Example estimated rate for gp3 storage
RATE=0.08

echo "Region,VolumeID,SizeGB,VolumeType,CreatedDate,EstimatedMonthlyCostUSD" > "$REPORT"

for REGION in $REGIONS
do

    echo "Checking region: $REGION"

    aws ec2 describe-volumes \
        --region "$REGION" \
        --filters Name=status,Values=available \
        --output json |

    jq -r --arg REGION "$REGION" '

    .Volumes[] |

    [
        $REGION,
        .VolumeId,
        .Size,
        .VolumeType,
        .CreateTime
    ] | @tsv

    ' |

    while IFS=$'\t' read -r REGION ID SIZE TYPE DATE
    do

        # Calculate estimated monthly cost
        COST=$(awk -v size="$SIZE" -v rate="$RATE" \
            'BEGIN {printf "%.2f", size*rate}')

        echo "$REGION,$ID,$SIZE,$TYPE,$DATE,$COST" >> "$REPORT"

    done

done

echo "EBS audit completed!"

cat "$REPORT"
