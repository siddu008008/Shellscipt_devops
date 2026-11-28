#!/bin/bash

REPORT="ec2_inventory.csv"

REGIONS="ap-south-1 us-east-1"

# Create CSV header
echo "Region,InstanceID,Name,InstanceType,State,AvailabilityZone,Tags" > "$REPORT"

for REGION in $REGIONS
do

    echo "Checking region: $REGION"

    aws ec2 describe-instances \
        --region "$REGION" \
        --output json |

    jq -r --arg REGION "$REGION" '

    .Reservations[].Instances[] |

    [
        $REGION,
        .InstanceId,
        ([.Tags[]? | select(.Key=="Name") | .Value][0] // "NoName"),
        .InstanceType,
        .State.Name,
        .Placement.AvailabilityZone,
        ([.Tags[]? | "\(.Key)=\(.Value)"] | join(";"))
    ] | @csv

    ' >> "$REPORT"

done

echo "EC2 inventory completed!"

cat "$REPORT"
