#!/bin/bash
set -euo pipefail

run_step () {
  local name="$1"
  local cmd="$2"
  echo "========================================"
  echo "[RUN] ${name}"
  echo "[CMD] ${cmd}"
  echo "----------------------------------------"
  bash -lc "$cmd"
  echo "[OK ] ${name}"
}

# 4) retrieval
# run_step "4.retrieval / retrieval_from_train-few.py" \
# "cd /home/mzq/NDSC/hmy/EP-RSR-main/4.retrieval && python retrieval_from_train-few.py"

# # 5) multiple_choice
# run_step "5.multiple_choice / multiple_choice_prompt.py" \
# "cd /home/mzq/NDSC/hmy/EP-RSR-main/5.multiple_choice && python multiple_choice_prompt.py"

# run_step "5.multiple_choice / multiple_choice_run.py" \
# "cd /home/mzq/NDSC/hmy/EP-RSR-main/5.multiple_choice && python multiple_choice_run.py"

# run_step "5.multiple_choice / check_result_multiple_choice_jsonl.py" \
# "cd /home/mzq/NDSC/hmy/EP-RSR-main/5.multiple_choice && python check_result_multiple_choice_jsonl.py"

# run_step "5.multiple_choice / get_multiple_choice_label.py" \
# "cd /home/mzq/NDSC/hmy/EP-RSR-main/5.multiple_choice && python get_multiple_choice_label.py"

# 6) triplet_fact_judgement
run_step "6.triplet_fact_judgement / triplet_fact_judgement_prompt.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/6.triplet_fact_judgement && python triplet_fact_judgement_prompt.py"

run_step "6.triplet_fact_judgement / triplet_fact_judgement_run.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/6.triplet_fact_judgement && python triplet_fact_judgement_run.py"

run_step "6.triplet_fact_judgement / check_result_triplet_fact_judgement_jsonl.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/6.triplet_fact_judgement && python check_result_triplet_fact_judgement_jsonl.py"

run_step "6.triplet_fact_judgement / get_triplet_fact_judgement_label.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/6.triplet_fact_judgement && python get_triplet_fact_judgement_label.py"

# other) evaluation
run_step "other / jsonl_to_json.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/other && python jsonl_to_json.py"

run_step "other / evaluation.py" \
"cd /home/mzq/NDSC/hmy/EP-RSR-main/other && python evaluation.py"

echo "========================================"
echo "ALL DONE"
