# frozen_string_literal: true

# 40MB is the minimum mkswap accepts. The acceptance VMs have as little as
# 10G of disk, and every spec runs on the same VM.
SWAPFILE_SIZE = '40MB'
