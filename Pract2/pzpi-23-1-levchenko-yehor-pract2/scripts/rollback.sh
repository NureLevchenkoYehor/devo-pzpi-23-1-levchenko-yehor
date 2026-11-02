#!/bin/bash
# 1. Поточний колір, на який вказує Service
kubectl -n production get service mis-backend \
  -o jsonpath='{.spec.selector.color}'

# 2. Повернення на попередній колір (приклад: blue)
kubectl -n production patch service mis-backend -p '{"spec":{"selector":{"color":"blue"}}}'