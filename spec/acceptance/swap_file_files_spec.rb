# frozen_string_literal: true

require 'spec_helper_acceptance'

describe 'swap_file::files defined type' do
  context 'swap_file' do
    context 'ensure => present' do
      it 'works with no errors' do
        pp = <<-EOS
        swap_file::files { 'default':
          ensure   => present,
          swapfilesize => '#{SWAPFILE_SIZE}',
        }
        EOS

        # Run it twice and test for idempotency
        apply_manifest(pp, catch_failures: true)
        apply_manifest(pp, catch_changes: true)
      end

      it 'contains the default swapfile' do
        shell('/sbin/swapon -s | grep /mnt/swap.1', acceptable_exit_codes: [0])
      end

      it 'contains the default fstab setting' do
        shell('cat /etc/fstab | grep /mnt/swap.1', acceptable_exit_codes: [0])
        shell('cat /etc/fstab | grep defaults', acceptable_exit_codes: [0])
      end
    end

    context 'custom parameters' do
      it 'works with no errors' do
        pp = <<-EOS
        swap_file::files { 'tmp file swap':
          ensure   => present,
          swapfile => '/mnt/swapfile',
          swapfilesize => '#{SWAPFILE_SIZE}',
        }
        EOS

        apply_manifest(pp, catch_failures: true)
        apply_manifest(pp, catch_changes: true)
      end

      it 'contains the given swapfile' do
        shell('/sbin/swapon -s | grep /mnt/swapfile', acceptable_exit_codes: [0])
      end

      it 'contains the default fstab setting' do
        shell('cat /etc/fstab | grep /mnt/swapfile', acceptable_exit_codes: [0])
        shell('cat /etc/fstab | grep defaults', acceptable_exit_codes: [0])
      end
    end

    context 'multiple swap_file::files' do
      it 'works with no errors' do
        pp = <<-EOS
        swap_file::files { 'tmp file swap 1':
          ensure   => present,
          swapfile => '/mnt/swapfile1',
          swapfilesize => '#{SWAPFILE_SIZE}',
        }

        swap_file::files { 'tmp file swap 2':
          ensure   => present,
          swapfile => '/mnt/swapfile2',
          swapfilesize => '#{SWAPFILE_SIZE}',
        }
        EOS

        apply_manifest(pp, catch_failures: true)
        apply_manifest(pp, catch_changes: true)
      end

      it 'contains the given swapfiles' do
        shell('/sbin/swapon -s | grep /mnt/swapfile1', acceptable_exit_codes: [0])
        shell('/sbin/swapon -s | grep /mnt/swapfile2', acceptable_exit_codes: [0])
      end

      it 'contains the default fstab setting' do
        shell('cat /etc/fstab | grep /mnt/swapfile1', acceptable_exit_codes: [0])
        shell('cat /etc/fstab | grep /mnt/swapfile2', acceptable_exit_codes: [0])
      end
    end
  end
end
