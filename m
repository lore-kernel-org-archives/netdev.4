Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028741;
	b=jldvmJSDoFrAUBnPWE1eFKFVEafp/cX5Bk6puzMe7b/7h4rlW54/StGBq57YXcD9Zf9G
	 risOXXvmQqoBvPFawYSXGGOKvaCrQW+5TLhrh3D4vk9nQkJYP8w2QOZemWdTSiumizID5
	 8sOjH1uARkLO/D1IioDyZAcoy7XiUiXRVpRV3lcuzLDXXay/fNi9js6YR9k/j7Tno1i8v
	 RzkoNqtqjqwfNU2YFH/sSUtcpfqtSrjReyaYru4rLYjCpzEhNoAcje30x03qCoWOJv+kH
	 DAu1ZtUPPPJ94Z0AcHlKrzG/yFt2K0uD2vfcA8+v9rxZTe3PbsG3Vit8T0b8vV7dRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028741;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mznWHo8yCCSQcdwrqhbxmdozOVDQWtqk0m3BeP79ACE=;
	b=L5hdCkoDh/wq9mfKTSpfOZNk6Pr7wiVqLxbiicx9v6lAh4Mt2BAKhxYwNTFznc0ZymrG
	 KUMnDNNvRrtpjm/NM6RdPoZnpPP5OMgIbQqhXO4KkLt9xUj5tem6XpjsCv7KutNLRebuG
	 AZMRWR+I/8itnNQMIW0RKeHCrbrGMaBcmkqo9kWGYR08F+nLIG1Et+FiBS5MT6Tm3Zlmt
	 Bv8A0xjXINBsT8Q/MzdPYYkLhHQxmSeMtRwRUw41NinhB1qXBituza5uVSnoInQwExUgy
	 FvUrXmGpBx+SX/gPnpj6pRGrk81vCNSzMw9sfP75SW5D1wrq8WXJZi7/frXG/Xf4uAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rgumaetq;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4CA606A338
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rgumaetq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798028740; x=1829564740;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mznWHo8yCCSQcdwrqhbxmdozOVDQWtqk0m3BeP79ACE=;
  b=RgumaetqVj8SdA6in15dhSCB8JGExZDkc535dKO6BiRjR+/LGIvSBq/W
   azgSbeuWt5j4aRhRJq0sfcXtogIZrfUR1E4oMqFJNuxIMS+/nXK5kQqpR
   h2v3KPw0zsAKKdr2NQvDDVW6xPA1IzPe43iEBrtfcIXAyX67y/UxXndjt
   KORGY7eFu7necFbmU2MszhhaRo/GvyGl7TjCcgAGT71etxoXfJnAF/pGi
   cFNLHDhixJZ2W4w1nNKqIbx9MYSgZCYVtIFWgKknPHcT6+OD7FS22LhPU
   zYZpHzbANgX5bNA+tsmMB56XNQFB7NPVZlpcOudLFPcWnul54ygHYtBkm
   Q==;
X-CSE-ConnectionGUID: a3xVkaSmT+CGz7HexuFSQQ==
X-CSE-MsgGUID: TZRD/v8IT4CJc8vUXQX2gw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7161886"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7161886"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:25:39 -0800
X-CSE-ConnectionGUID: dehgJA15RtiVnYNEXM0qHA==
X-CSE-MsgGUID: Y7SloYykSCm9WPQdXRuVEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19303507"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 04:25:32 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.158])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 9AFA02FC47;
	Wed, 23 Dec 2026 12:25:30 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	Jiri Pirko <jiri@resnulli.us>,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jonathan Corbet <corbet@lwn.net>,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	jedrzej.jagielski@intel.com,
	anzaki@gmail.com,
	brett.creeley@amd.com,
	Petr Oros <poros@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [RFC net-next v9 13/13] ice: support up to 256 VF queues
Date: Wed, 23 Dec 2026 13:14:42 +0100
Message-ID: <20261223122453.121382-14-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
References: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add support for up to 256 VF queues. To enable more than usual 16, user
needs to give the VF a bigger RSS LUT, via devlink resource "rss_lut" of
the VF port: size 512 (one of GLOBAL LUTs) for 64 queues, or size 2048
(the PF LUT of its PF) for maximum of 256 queues. The PF LUT is initially
used by the PF, so the PF has to switch to a GLOBAL LUT first, see
examples further below. iavf asks for one queue pair per CPU when it
initializes on a VF with a bigger RSS LUT. A VF that is already up keeps
its queue count, until more queues are requested by usual ethtool -L
command.

Hook up the VIRTCHNL_OP_ENABLE_QUEUES_V2, VIRTCHNL_OP_DISABLE_QUEUES_V2
and VIRTCHNL_OP_MAP_QUEUE_VECTOR handlers, with the get_q_vector
callback of SR-IOV VFs, add the VIRTCHNL_OP_GET_MAX_RSS_QREGION handler,
and grant VIRTCHNL_VF_LARGE_NUM_QPAIRS to VFs with a GLOBAL or PF LUT.

Register the devlink port of each VF also in the legacy eswitch mode,
with no netdev and no port function ops there, and put the VF resources
on it. The port lives as long as the VF, a representor only binds its
netdev to it.

A PF reset keeps the RSS LUT size of a VF set by the user, as for the PF.
If it can't be restored, the VF gets its VSI LUT and at most 16 queues.

Number of MSI-X vectors assigned to VF is orthogonal to this.

Note that VF reset is deferred to service task. A message from the VF
while that reset is pending does the reset instead, without a reply, so
the VF never sees a half-applied change.

Raise the VIRTCHNL_OP_REQUEST_QUEUES limit of 16 queues to what the RSS
LUT of the VF can address. A VF request for more queues is granted only
when the VF fits in one free range of PF queues (its own queues count as
free), as scattered queue mapping is not implemented for VFs. A write
to sriov_vf_msix_count fails with -ENOSPC when the VF would not fit,
and with -EBUSY while a reset is in progress or the VF is not ready; it
sets no more queues than the RSS LUT of the VF can address. When the
MSI-X allocation for a VF fails, its vectors are skipped later on, so
the registers of PF vectors are not touched. A VF without
VIRTCHNL_VF_LARGE_NUM_QPAIRS can still request at most 16 queues, and
its RSS LUT of 64 entries is repeated to fill the bigger LUT of its VSI.

Mark VFs disabled when preparing for a PF reset, until
ice_reset_all_vfs() rebuilds them, so devlink does not change the RSS
LUT of a VF in between. If the VSI rebuild of a VF fails, clear that
mark anyway, so a VFLR can still reset the VF.

How to use:
0. find the devlink port of the VF, pci/0000:18:00.0/3 below:
   devlink port show | grep 'pfnum 0 vfnum 0'

1. Up to 64 queues
   a. give the VF one of 16 GLOBAL LUTs:
      sudo devlink resource set pci/0000:18:00.0/3 path rss_lut size 512
   b. if more queues are wanted:
      sudo ethtool -L $vfiface combined $more

2. Up to 256 queues
   a. switch the PF to a GLOBAL LUT, that frees its PF LUT:
      sudo devlink resource set pci/0000:18:00.0 path rss_lut size 512
   b. give the PF LUT to the VF:
      sudo devlink resource set pci/0000:18:00.0/3 path rss_lut size 2048
   c. if more queues are wanted:
      sudo ethtool -L $vfiface combined $more

3. display current RSS LUT or RSS table:
   a. see if RSS is mapped correctly (e.g. for size 512 there are 512
      entries expected):
      ethtool -x $vfiface
   b. see what devlink devices are present:
      devlink dev show # note the "whole dev aggregate" device over your pci netdevs
   c. see PF, VF, and "whole device aggregate" resources:
      devlink resource show pci/0000:18:00.0 # PF
      devlink resource show pci/0000:18:00.0/3 # VF port
      devlink resource show devlink_index/3 # whole dev

output will look like below, for a VF with a GLOBAL LUT:
pci/0000:18:00.0/3:
  name rss_lut size 512 unit entry size_min 64 size_max 2048 size_gran 64 dpipe_tables none

Big thanks to Mateusz for working together on the whole story for long
time! Big thanks to Alex Loktionov for pointing the reason of one nasty
bug with the message size!

Co-developed-by: Mateusz Polchlopek <mateusz.polchlopek@intel.com>
Signed-off-by: Mateusz Polchlopek <mateusz.polchlopek@intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v9:
 * the "rss_lut" resource of a VF is on its devlink port, registered
   also in legacy mode, instead of on a VF devlink instance nested in
   the PF one (Jakub)
 * keep the RSS LUT size of a VF set by the user across a PF reset,
   instead of going back to the VSI LUT (Jakub)

v8:
 * a VF with a granted queue count that does not fit at the reset keeps
   its previous count, instead of being left without a VSI (me)
 * ice_vf_max_contig_qs(): skip the queue maps of a VF whose VSI rebuild
   failed and freed them (me)
 * move ice_vf_max_contig_qs() to ice_vf_lib.c, return -ENOMEM when it
   can't allocate its bitmaps, instead of 0 that looked like no free
   range; handle that in both callers (Sashiko)
 * drop the sriov_vf_msix_count check against all free PF queues, it
   didn't count the VF's own queues as free and failed with -EINVAL
   where the one free range check passes; that check covers it (Sashiko)
 * sriov_vf_msix_count: fail with -EBUSY while a reset is in progress or
   the VF is not ready, and cap the queue count at what the RSS LUT of
   the VF can address (me)
 * rebase on "ice: lock VF config while changing its MSI-X vector
   count": release vf->cfg_lock on the -ENOSPC path of
   sriov_vf_msix_count
 * skip the vectors of a VF whose MSI-X allocation failed, instead of
   clearing bits before the IRQ tracker bitmap and writing the
   registers of PF vectors (me)
 * mark VFs disabled before a PF reset under their cfg_lock, so a VF
   reset in progress can't clear the mark (me)
 * take the VF's cfg_lock in ice_rebuild_rss_luts() when it switches
   the VF back to its VSI LUT and caps num_req_qs (me)
 * warn when the VF devlink instance can't be created (Sashiko)
 * doc: a VF request that doesn't fit is answered with how many queues
   the VF can get, the driver doesn't always log it (me)

v7:
 * one runtime "rss_lut" resource per VF, like for the PF, the size of
   its RSS LUT in entries (Jakub); a VF switches between LUTs in one
   step, and goes back to its VSI LUT with size 64
 * move capping the RSS queue count by the RSS LUT type to a new patch,
   "ice: prepare RSS LUT config for runtime LUT changes" (Jakub)
 * move the PF rss_size limit on a LUT change, with its changelog
   entries, to "ice: represent RSS LUTs as devlink resources", which
   needs it already (me)
 * raise the VIRTCHNL_OP_REQUEST_QUEUES limit here, not in "ice: bump to
   256qs for VF", which lacked the check that the queues fit in one free
   range (me)
 * don't join the ret and len declarations in ice_vc_get_vf_res_msg(),
   this patch doesn't touch them otherwise (me)
 * unregister the VF devlink instances before pci_disable_sriov(), not
   after the VF PCI devices they belong to are gone (me)
 * clear the disabled state of a VF whose VSI rebuild failed on a PF
   reset, it blocked the VFLR that can recover the VF (me)
 * check that the VF queues fit in one free range of PF queues also when
   sriov_vf_msix_count changes their count, and return -ENOSPC before
   anything is torn down (me)
 * commit message: describe the deferred VF reset done by the next VF
   message, the queue range check, the 16 queue limit without
   VIRTCHNL_VF_LARGE_NUM_QPAIRS, and VFs marked disabled on PF reset
   (Sashiko)
 * commit message: a VF that is already up keeps its queue count when it
   gets a bigger RSS LUT, until ethtool -L asks for more; list the LARGE
   VF opcodes hooked up here (me)

v6:
 * document in ice.rst that VF queues must fit in one free range of PF
   queues, so with many VFs only a few get 64 queues, and 256 may not be
   available even with a PF LUT (Petr)

v5:
 * keep reporting the 64 entry RSS LUT to VFs without
   VIRTCHNL_VF_LARGE_NUM_QPAIRS, and repeat their LUT over the bigger
   LUT of the VSI; iavf before this series allocates its LUT buffer
   only once, and overflowed it after a bigger LUT was assigned (Petr)
 * grant REQUEST_QUEUES only when the VF fits in one free range of Tx
   and Rx queues, counting its own queues as free; scattered mapping
   is not implemented for VFs, and requests of 64 or 256 queues
   fragmented the PF queue space, so VFs came up with unprogrammed
   queues (Petr)
 * offer no more queues than that in the reply to a too big request,
   not just the RSS LUT limit (Sashiko)
 * drop the check against ICE_MAX_QS_PER_VF, the RSS LUT limit is never
   bigger (me)
 * mark VFs disabled when preparing for PF reset, until
   ice_reset_all_vfs() rebuilds them; devlink could change the RSS LUT
   of a VF just after the PF rebuild, and the VF VSI rebuild then went
   back to the VSI LUT, with the LUT still taken in the table (Sashiko)
 * register VF devlink resources before devl_register(), and unregister
   them after devl_unregister(), under one devl lock section, so the
   VF devlink instance is never visible without them (Sashiko)
 * drop the second ice_get_vf_vsi() call in ice_vc_config_rss_lut(),
   the VSI is now looked up before the LUT size check (Sashiko)

v4:
 * after a PF reset, lower the queue count only of VFs that lost a bigger
   RSS LUT, and only to 16; ice_vsi_decfg() set every VF back to the
   default count, dropping queues granted by REQUEST_QUEUES or set via
   sriov_vf_msix_count, and took the PF from vsi->back, which is not the
   VF's PF for the SR-IOV LAG placeholder VSIs (Sashiko)
 * cap REQUEST_QUEUES at 16 for VFs without VIRTCHNL_VF_LARGE_NUM_QPAIRS,
   also when they use a bigger RSS LUT (Sashiko)
 * report ICE_VF_VSI_ID as vport_id in GET_MAX_RSS_QREGION reply, not the
   HW VSI number (Sashiko)
 * clear ICE_VF_STATE_NEEDS_RESET on every VF reset, so a VF is not reset
   again for a change that was already applied (Sashiko)
 * don't create VF devlink instance without VF pci_dev, e.g. on s390
   (Sashiko)
 * document the VF devlink instance and its RSS LUT resources in ice.rst
   (Sashiko)
 * do a pending deferred VF reset before handling the next message from
   that VF, instead of answering it from a half-applied RSS LUT change
   (GET_VF_RESOURCES offered 64 queues without LARGE_NUM_QPAIRS)
 * re-run service task at once if a deferred VF reset was scheduled
   during its pass, after ice_handle_deferred_vf_reset(); the wake-up
   from ice_schedule_vf_reset() is a no-op while the task runs, so the
   reset waited for the service timer, up to 1 s (me)
 * report the VF queue allocation in num_queue_pairs also with
   VIRTCHNL_VF_LARGE_NUM_QPAIRS, as in legacy mode and as the
   out-of-tree ice does, instead of the RSS LUT queue limit; VF learns
   the limit from GET_MAX_RSS_QREGION or from a REQUEST_QUEUES denial
   (Sashiko)
 * declare ret and len in one line in ice_vc_get_vf_res_msg()

v3:
 * allocate VF devlink with ice as the owning driver, via new
   devlink_alloc_drv(); VF device could be unbound or bound to iavf at
   that point (me)
 * create VF devlinks only after all VFs are started, not while
   ice_start_vfs() can still fail and release their VSIs (me)
 * check VF VSI for NULL in ice_vc_request_qs_msg() (me)
 * restore default RSS LUT assignment of VFs after PF reset, FW drops it
 * wake up service task when scheduling a deferred VF reset (Sashiko)
 * lower VF queue count to the capacity of its new RSS LUT when the LUT
   shrinks, instead of keeping the queues allocated and offering them
   to iavf without VIRTCHNL_VF_LARGE_NUM_QPAIRS (me)

v2:
 * drop getting VF ref around vf->needs_deferred_reset, it only opened
   a window for resource leak and was not needed anyway (Sashiko)
 * replace needs_deferred_reset bitfield with ICE_VF_STATE_NEEDS_RESET
   bit, consumed by test_and_clear_bit() before the reset, so a request
   coming in during the reset is not lost
 * take vfs.table_lock in service task only when a deferred VF reset
   is pending, so freshly enabled VFs do not time out on
   VIRTCHNL_OP_VERSION
 * add !CONFIG_PCI_IOV stub for ice_schedule_vf_reset()
 * create VF devlink in ice_start_vfs() under vfs.table_lock instead
   of lazily from the virtchnl handler; take PF devlink lock around
   devl_nested_devlink_set(); handle VF without devlink on teardown
 * take cfg_lock before the adapter devlink lock in VF resource setters,
   and reject changes while the VF is not ready (ice_vf_is_ready())
 * switch VF VSI context to the new LUT synchronously, so HW no longer
   uses the old LUT when it is released
 * use logical_pf_id for VF allocation of PF LUT slots
 * report the RSS qregion width from LUT capacity, and reject VF queue
   requests above it
 * drop ICE_VSI_FLAG_RELOAD, it was set but never tested (and
   overwritten on VF reset anyway)
 * use ice_get_vf_vsi() instead of open coding it (Sashiko)
 * commit message: the whole device aggregate is a shared devlink
   instance (devlink_index/N), not a faux device
 * check devl_nested_devlink_set() return value (Sashiko)
---
 Documentation/networking/devlink/ice.rst      |  31 +++-
 .../net/ethernet/intel/ice/devlink/resource.h |   4 +
 drivers/net/ethernet/intel/ice/ice.h          |   1 +
 drivers/net/ethernet/intel/ice/ice_irq.h      |   2 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.h   |  13 ++
 .../ethernet/intel/ice/ice_vf_lib_private.h   |   1 +
 drivers/net/ethernet/intel/ice/virt/rss.h     |   1 +
 .../net/ethernet/intel/ice/virt/virtchnl.h    |   4 +
 drivers/net/ethernet/intel/ice/devlink/port.c |  22 ++-
 .../net/ethernet/intel/ice/devlink/resource.c | 151 +++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_irq.c      |   6 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |  29 +++-
 drivers/net/ethernet/intel/ice/ice_repr.c     |  10 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c    |  58 ++++++-
 drivers/net/ethernet/intel/ice/ice_vf_lib.c   |  83 +++++++++-
 drivers/net/ethernet/intel/ice/virt/queues.c  |  47 ++++--
 drivers/net/ethernet/intel/ice/virt/rss.c     |  54 ++++++-
 .../net/ethernet/intel/ice/virt/virtchnl.c    |  36 +++++
 18 files changed, 502 insertions(+), 51 deletions(-)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 9c343f4a1186..f6024d5dd830 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -503,8 +503,9 @@ a global LUT, and 256 with a PF LUT.
       - Instance
       - Description
     * - ``rss_lut``
-      - PF
-      - The size of the RSS LUT of the function, 512 or 2048 for a PF.
+      - PF, VF port
+      - The size of the RSS LUT of the function, 512 or 2048 for a PF, and
+        64, 512 or 2048 for a VF.
         Only these sizes are accepted, not every multiple of ``size_gran``.
         A new size applies immediately (``runtime`` configuration mode).
     * - ``rss_lut_512``
@@ -517,6 +518,25 @@ a global LUT, and 256 with a PF LUT.
         in use. Read-only.
 
 The whole device devlink instance is shared by all PFs of the device.
+The resource of a VF is on its devlink port (``pci/<PF BDF>/<port index>``,
+flavour ``pcivf``), which the PF registers in both eswitch modes. A VF can
+use a global LUT, or the PF LUT of its PF, once the PF switched to a global
+LUT.
+
+A VF uses its VSI LUT by default, which spreads traffic over up to 16
+queues. With a global LUT the VF can use up to 64 queues, and up to 256 with
+a PF LUT. Changing the LUT of a VF resets the VF, and lowers its queue count
+if the new LUT can't spread traffic over all of them. The VF driver picks
+the queue count as usual, more queues are requested with ``ethtool -L``.
+More than 16 queues need a VF driver that supports
+``VIRTCHNL_VF_LARGE_NUM_QPAIRS``, like ``iavf``.
+
+The queues of a VF must be one contiguous range of the PF Tx and Rx queues,
+so a request is granted only when the VF fits in one free range (its own
+queues count as free), otherwise the VF is told how many queues it can get.
+The queues of other VFs fragment that space, so with many VFs only a few
+of them can get 64 queues, and a VF may not get 256 queues even with a PF
+LUT.
 
 Changing the LUT of a PF keeps the RSS indirection table set with
 ``ethtool -X``, also across a reset. The table is repeated to fill a bigger
@@ -546,3 +566,10 @@ progress.
     pci/0000:18:00.0:
       name rss_lut size 512 unit entry size_min 512 size_max 2048 size_gran 512
         dpipe_tables none
+
+    # give the freed PF LUT to the first VF of that PF, and use 256 queues there
+    $ devlink port show pci/0000:18:00.0/3
+    pci/0000:18:00.0/3: type notset flavour pcivf controller 0 pfnum 0 vfnum 0
+      external false splittable false
+    $ devlink resource set pci/0000:18:00.0/3 path rss_lut size 2048
+    $ ethtool -L $VF_NETDEV combined 256
diff --git a/drivers/net/ethernet/intel/ice/devlink/resource.h b/drivers/net/ethernet/intel/ice/devlink/resource.h
index 18f73fadb4c0..e310fe886e7e 100644
--- a/drivers/net/ethernet/intel/ice/devlink/resource.h
+++ b/drivers/net/ethernet/intel/ice/devlink/resource.h
@@ -10,7 +10,9 @@ struct devlink;
 struct ice_adapter;
 struct ice_hw;
 struct ice_pf;
+struct ice_vf;
 
+void ice_devl_vf_resources_register(struct ice_vf *vf);
 void ice_devl_pf_resources_register(struct ice_pf *pf);
 void ice_devl_whole_dev_resources_register(const struct ice_hw *hw,
 					   struct ice_adapter *adapter);
@@ -21,6 +23,8 @@ void ice_release_rss_lut_pf(struct ice_pf *pf);
 void ice_prepare_rss_luts_for_reset(struct ice_pf *pf);
 int ice_rebuild_rss_luts(struct ice_pf *pf);
 void ice_restore_rss_lut_pf(struct ice_pf *pf);
+void ice_restore_rss_lut_vf(struct ice_vf *vf);
 void ice_free_rss_lut_flr(struct ice_pf *pf);
+void ice_free_rss_lut_vf(struct ice_vf *vf);
 
 #endif /* _ICE_DEVL_RESOURCE_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 8563f10c5348..1f55c62b0645 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -298,6 +298,7 @@ enum ice_pf_state {
 	ICE_SIDEBANDQ_EVENT_PENDING,
 	ICE_MDD_EVENT_PENDING,
 	ICE_VFLR_EVENT_PENDING,
+	ICE_VF_RESET_PENDING,
 	ICE_FLTR_OVERFLOW_PROMISC,
 	ICE_VF_DIS,
 	ICE_CFG_BUSY,
diff --git a/drivers/net/ethernet/intel/ice/ice_irq.h b/drivers/net/ethernet/intel/ice/ice_irq.h
index b2f9dbafd57e..f59791a4e80b 100644
--- a/drivers/net/ethernet/intel/ice/ice_irq.h
+++ b/drivers/net/ethernet/intel/ice/ice_irq.h
@@ -32,5 +32,5 @@ struct msi_map ice_alloc_irq(struct ice_pf *pf, bool dyn_only);
 void ice_free_irq(struct ice_pf *pf, struct msi_map map);
 
 int ice_virt_get_irqs(struct ice_pf *pf, u32 needed);
-void ice_virt_free_irqs(struct ice_pf *pf, u32 index, u32 irqs);
+void ice_virt_free_irqs(struct ice_pf *pf, int index, u32 irqs);
 #endif
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.h b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
index 396dfb2b2d97..d31226ea8da6 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.h
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
@@ -40,6 +40,7 @@ enum ice_vf_states {
 	ICE_VF_STATE_DIS,
 	ICE_VF_STATE_MC_PROMISC,
 	ICE_VF_STATE_UC_PROMISC,
+	ICE_VF_STATE_NEEDS_RESET,	/* reset deferred to service task */
 	ICE_VF_STATES_NBITS
 };
 
@@ -191,6 +192,7 @@ struct ice_vf {
 	u16 num_mac;
 	u16 num_mac_lldp;
 	u16 num_vf_qs;			/* num of queue configured per VF */
+	u32 rss_lut_user_size;		/* set via devlink, 0 for default */
 	u8 vlan_strip_ena;		/* Outer and Inner VLAN strip enable */
 #define ICE_INNER_VLAN_STRIP_ENA	BIT(0)
 #define ICE_OUTER_VLAN_STRIP_ENA	BIT(1)
@@ -243,6 +245,12 @@ static inline bool ice_vf_is_lldp_ena(struct ice_vf *vf)
 	return vf->num_mac_lldp && vf->trusted;
 }
 
+static inline bool ice_vf_is_ready(struct ice_vf *vf)
+{
+	return test_bit(ICE_VF_STATE_INIT, vf->vf_states) &&
+	       !test_bit(ICE_VF_STATE_DIS, vf->vf_states);
+}
+
 /* VF Hash Table access functions
  *
  * These functions provide abstraction for interacting with the VF hash table.
@@ -319,6 +327,7 @@ int
 ice_vf_clear_vsi_promisc(struct ice_vf *vf, struct ice_vsi *vsi, u8 promisc_m);
 int ice_reset_vf(struct ice_vf *vf, u32 flags);
 void ice_reset_all_vfs(struct ice_pf *pf);
+void ice_schedule_vf_reset(struct ice_vf *vf);
 struct ice_vsi *ice_get_vf_ctrl_vsi(struct ice_pf *pf, struct ice_vsi *vsi);
 void ice_vf_update_mac_lldp_num(struct ice_vf *vf, struct ice_vsi *vsi,
 				bool incr);
@@ -393,6 +402,10 @@ static inline void ice_reset_all_vfs(struct ice_pf *pf)
 {
 }
 
+static inline void ice_schedule_vf_reset(struct ice_vf *vf)
+{
+}
+
 static inline struct ice_vsi *
 ice_get_vf_ctrl_vsi(struct ice_pf *pf, struct ice_vsi *vsi)
 {
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib_private.h b/drivers/net/ethernet/intel/ice/ice_vf_lib_private.h
index 321d29c25b7c..125eb13176a7 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib_private.h
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib_private.h
@@ -26,6 +26,7 @@
 void ice_initialize_vf_entry(struct ice_vf *vf);
 void ice_deinitialize_vf_entry(struct ice_vf *vf);
 void ice_dis_vf_qs(struct ice_vf *vf);
+int ice_vf_max_contig_qs(struct ice_vf *vf, struct ice_vsi *vsi);
 void ice_reset_interrupts(struct ice_vsi *vsi);
 int ice_check_vf_init(struct ice_vf *vf);
 enum virtchnl_status_code ice_err_to_virt_err(int err);
diff --git a/drivers/net/ethernet/intel/ice/virt/rss.h b/drivers/net/ethernet/intel/ice/virt/rss.h
index 784d4c43ce8b..388f980b4cdf 100644
--- a/drivers/net/ethernet/intel/ice/virt/rss.h
+++ b/drivers/net/ethernet/intel/ice/virt/rss.h
@@ -14,5 +14,6 @@ int ice_vc_config_rss_lut(struct ice_vf *vf, u8 *msg);
 int ice_vc_config_rss_hfunc(struct ice_vf *vf, u8 *msg);
 int ice_vc_get_rss_hashcfg(struct ice_vf *vf);
 int ice_vc_set_rss_hashcfg(struct ice_vf *vf, u8 *msg);
+int ice_vc_get_max_rss_qregion(struct ice_vf *vf);
 
 #endif /* _ICE_VIRT_RSS_H_ */
diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.h b/drivers/net/ethernet/intel/ice/virt/virtchnl.h
index d11789b3ae1f..18024f13fb5d 100644
--- a/drivers/net/ethernet/intel/ice/virt/virtchnl.h
+++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.h
@@ -78,6 +78,10 @@ struct ice_virtchnl_ops {
 	int (*get_ptp_cap)(struct ice_vf *vf,
 			   const struct virtchnl_ptp_caps *msg);
 	int (*get_phc_time)(struct ice_vf *vf);
+	int (*get_max_rss_qregion)(struct ice_vf *vf);
+	int (*ena_qs_v2_msg)(struct ice_vf *vf, u8 *msg, u16 msglen);
+	int (*dis_qs_v2_msg)(struct ice_vf *vf, u8 *msg, u16 msglen);
+	int (*map_q_vector_msg)(struct ice_vf *vf, u8 *msg, u16 msglen);
 };
 
 #ifdef CONFIG_PCI_IOV
diff --git a/drivers/net/ethernet/intel/ice/devlink/port.c b/drivers/net/ethernet/intel/ice/devlink/port.c
index 3ede24649002..e53c853b3743 100644
--- a/drivers/net/ethernet/intel/ice/devlink/port.c
+++ b/drivers/net/ethernet/intel/ice/devlink/port.c
@@ -6,6 +6,7 @@
 #include "ice.h"
 #include "devlink.h"
 #include "port.h"
+#include "resource.h"
 #include "ice_lib.h"
 #include "ice_fltr.h"
 
@@ -437,12 +438,14 @@ static const struct devlink_port_ops ice_devlink_vf_port_ops = {
  * ice_devlink_create_vf_port - Create a devlink port for this VF
  * @vf: the VF to create a port for
  *
- * Create and register a devlink_port for this VF.
+ * Create and register a devlink_port for this VF, with the VF resources.
+ * Takes the devlink instance lock of the PF.
  *
  * Return: zero on success or an error code on failure.
  */
 int ice_devlink_create_vf_port(struct ice_vf *vf)
 {
+	const struct devlink_port_ops *ops = NULL;
 	struct devlink_port_attrs attrs = {};
 	struct devlink_port *devlink_port;
 	struct devlink *devlink;
@@ -462,14 +465,21 @@ int ice_devlink_create_vf_port(struct ice_vf *vf)
 	attrs.flavour = DEVLINK_PORT_FLAVOUR_PCI_VF;
 	attrs.pci_vf.pf = pf->hw.pf_id;
 	attrs.pci_vf.vf = vf->vf_id;
+	if (ice_is_eswitch_mode_switchdev(pf))
+		ops = &ice_devlink_vf_port_ops;
+	else
+		attrs.type_optional = 1;
 
 	ice_devlink_set_switch_id(pf, &attrs.switch_id);
 
 	devlink_port_attrs_set(devlink_port, &attrs);
 	devlink = priv_to_devlink(pf);
 
-	err = devl_port_register_with_ops(devlink, devlink_port, vsi->idx,
-					  &ice_devlink_vf_port_ops);
+	devl_lock(devlink);
+	err = devl_port_register_with_ops(devlink, devlink_port, vsi->idx, ops);
+	if (!err)
+		ice_devl_vf_resources_register(vf);
+	devl_unlock(devlink);
 	if (err) {
 		dev_err(dev, "Failed to create devlink port for VF %d, error %d\n",
 			vf->vf_id, err);
@@ -484,11 +494,17 @@ int ice_devlink_create_vf_port(struct ice_vf *vf)
  * @vf: the VF to cleanup
  *
  * Unregisters the devlink_port structure associated with this VF.
+ * Takes the devlink instance lock of the PF.
  */
 void ice_devlink_destroy_vf_port(struct ice_vf *vf)
 {
+	struct devlink *devlink = priv_to_devlink(vf->pf);
+
+	devl_lock(devlink);
 	devl_rate_leaf_destroy(&vf->devlink_port);
+	devl_port_resources_unregister(&vf->devlink_port);
 	devl_port_unregister(&vf->devlink_port);
+	devl_unlock(devlink);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/devlink/resource.c b/drivers/net/ethernet/intel/ice/devlink/resource.c
index 1fee7abcdf4a..6e560e2404d8 100644
--- a/drivers/net/ethernet/intel/ice/devlink/resource.c
+++ b/drivers/net/ethernet/intel/ice/devlink/resource.c
@@ -132,6 +132,16 @@ void ice_free_rss_lut_flr(struct ice_pf *pf)
 		ice_free_rss_lut_flr_locked(pf);
 }
 
+void ice_free_rss_lut_vf(struct ice_vf *vf)
+{
+	struct ice_pf *pf = vf->pf;
+
+	scoped_guard(ice_adapter_devl, pf->adapter) {
+		ice_devl_res_free(pf, ICE_RSS_LUT_GLOBAL, vf);
+		ice_devl_res_free(pf, ICE_RSS_LUT_PF, vf);
+	}
+}
+
 static int ice_devl_res_owned_idx(struct ice_pf *pf,
 				  enum ice_devl_resource_id res_id, void *owner)
 {
@@ -191,6 +201,20 @@ static u64 ice_rss_lut_pf_size_get(void *priv)
 	}
 }
 
+static u64 ice_rss_lut_vf_size_get(void *priv)
+{
+	struct ice_vf *vf = priv;
+	struct ice_pf *pf;
+
+	pf = vf->pf;
+	scoped_guard(ice_adapter_devl, pf->adapter) {
+		/* a reset restores it */
+		if (vf->rss_lut_user_size)
+			return vf->rss_lut_user_size;
+		return ice_lut_type_to_size(ice_rss_lut_type(pf, vf));
+	}
+}
+
 static int ice_rss_lut_user_resize(struct ice_vsi *vsi,
 				   enum ice_lut_type lut_type, u8 **user_lut,
 				   struct netlink_ext_ack *extack)
@@ -245,13 +269,25 @@ static int ice_rss_lut_user_resize(struct ice_vsi *vsi,
 	return err;
 }
 
+static bool ice_vf_trim_req_qs(struct ice_vf *vf, enum ice_lut_type lut_type)
+{
+	u16 max_qs = ice_lut_type_to_qs_num(lut_type);
+
+	if ((vf->num_req_qs ?: vf->num_vf_qs) <= max_qs)
+		return false;
+
+	vf->num_req_qs = max_qs;
+	return true;
+}
+
 static int ice_change_rss_lut(struct ice_pf *pf, void *owner,
 			      enum ice_lut_type lut_type,
 			      struct netlink_ext_ack *extack)
 {
 	struct ice_aq_get_set_rss_lut_params params = {};
 	struct ice_hw *hw = &pf->hw;
 	int err, lut_size, lut_id;
+	struct ice_vf *vf = NULL;
 	struct ice_vsi *vsi;
 	u8 *user_lut = NULL;
 	u16 rss_size;
@@ -268,7 +304,8 @@ static int ice_change_rss_lut(struct ice_pf *pf, void *owner,
 	if (pf == owner) {
 		vsi = ice_get_main_vsi(pf);
 	} else {
-		return -EOPNOTSUPP;
+		vf = owner;
+		vsi = ice_get_vf_vsi(vf);
 	}
 
 	lut_size = ice_lut_type_to_size(lut_type);
@@ -285,7 +322,7 @@ static int ice_change_rss_lut(struct ice_pf *pf, void *owner,
 	if (err)
 		goto out;
 	/* PF with RXHASH disabled keeps its LUT zeroed */
-	if (!vsi->netdev || vsi->netdev->features & NETIF_F_RXHASH) {
+	if (vf || !vsi->netdev || vsi->netdev->features & NETIF_F_RXHASH) {
 		if (user_lut)
 			memcpy(lut, user_lut, lut_size);
 		else
@@ -309,6 +346,10 @@ static int ice_change_rss_lut(struct ice_pf *pf, void *owner,
 	vsi->rss_table_size = lut_size;
 	vsi->rss_lut_type = lut_type;
 	vsi->rss_size = rss_size;
+	if (vf) {
+		ice_vf_trim_req_qs(vf, lut_type);
+		ice_schedule_vf_reset(vf);
+	}
 out:
 	mutex_unlock(&pf->rss_lut_lock);
 	devm_kfree(ice_pf_to_dev(pf), user_lut);
@@ -343,7 +384,12 @@ static int ice_rss_lut_set(struct ice_pf *pf, void *owner, u64 size,
 		new_type = ICE_LUT_PF;
 		break;
 	default:
-		NL_SET_ERR_MSG_MOD(extack, "RSS LUT size must be 512 or 2048");
+		if (owner == pf)
+			NL_SET_ERR_MSG_MOD(extack,
+					   "RSS LUT size must be 512 or 2048");
+		else
+			NL_SET_ERR_MSG_MOD(extack,
+					   "RSS LUT size must be 64, 512 or 2048");
 		return -EINVAL;
 	}
 
@@ -430,6 +476,24 @@ static int ice_rss_lut_pf_size_set(void *priv, u64 size,
 	return err;
 }
 
+static int ice_rss_lut_vf_size_set(void *priv, u64 size,
+				   struct netlink_ext_ack *extack)
+{
+	struct ice_vf *vf = priv;
+	struct ice_pf *pf;
+
+	pf = vf->pf;
+	scoped_guard(mutex, &vf->cfg_lock) {
+		if (!ice_vf_is_ready(vf))
+			return -EBUSY;
+
+		scoped_guard(ice_adapter_devl, pf->adapter)
+			return ice_rss_lut_user_set(pf, vf, size,
+						    &vf->rss_lut_user_size,
+						    extack);
+	}
+}
+
 /**
  * ice_rss_lut_is_reassigned - check if RSS LUTs of PF are in non-default state
  * @pf: the PF to check
@@ -556,24 +620,43 @@ static int ice_rebuild_rss_lut_pf(struct ice_pf *pf)
  * @pf: the PF that was reset
  *
  * Wrapper of ice_rebuild_rss_lut_pf() that also tells the ethtool core when
- * the user RSS LUT was dropped. Must be called without rtnl held.
+ * the user RSS LUT was dropped, and makes the VF VSIs use their default LUTs.
+ * Must be called without rtnl held.
  *
  * Return: 0 on success, negative on error.
  */
 int ice_rebuild_rss_luts(struct ice_pf *pf)
 {
 	struct ice_vsi *vsi = ice_get_main_vsi(pf);
+	struct ice_vf *vf;
+	unsigned int bkt;
 	int err;
 
 	/* ethtool core sizes RSS buffers by rss_table_size under rtnl */
 	rtnl_lock();
 	err = ice_rebuild_rss_lut_pf(pf);
 	if (vsi && vsi->netdev && !vsi->rss_lut_user &&
 	    netif_is_rxfh_configured(vsi->netdev))
 		ethtool_rxfh_indir_lost(vsi->netdev);
 	rtnl_unlock();
+	if (err)
+		return err;
 
-	return err;
+	mutex_lock(&pf->vfs.table_lock);
+	ice_for_each_vf(pf, bkt, vf) {
+		mutex_lock(&vf->cfg_lock);
+		mutex_lock(&pf->rss_lut_lock);
+		vsi = ice_get_vf_vsi(vf);
+		if (vsi && vsi->rss_lut_type != ICE_LUT_VSI) {
+			vsi->rss_table_size = ice_lut_type_to_size(ICE_LUT_VSI);
+			vsi->rss_lut_type = ICE_LUT_VSI;
+		}
+		mutex_unlock(&pf->rss_lut_lock);
+		mutex_unlock(&vf->cfg_lock);
+	}
+	mutex_unlock(&pf->vfs.table_lock);
+
+	return 0;
 }
 
 /**
@@ -602,6 +685,39 @@ void ice_restore_rss_lut_pf(struct ice_pf *pf)
 	rtnl_unlock();
 }
 
+/**
+ * ice_restore_rss_lut_vf - restore the RSS LUT size set by the user
+ * @vf: the VF that was reset with its PF
+ *
+ * Must be called with cfg_lock of @vf held, after the VF VSI is rebuilt.
+ */
+void ice_restore_rss_lut_vf(struct ice_vf *vf)
+{
+	struct ice_pf *pf = vf->pf;
+	int err;
+
+	lockdep_assert_held(&vf->cfg_lock);
+	if (!vf->rss_lut_user_size)
+		return;
+
+	scoped_guard(ice_adapter_devl, pf->adapter) {
+		err = ice_rss_lut_set(pf, vf, vf->rss_lut_user_size, NULL);
+		if (!err) {
+			/* the ongoing reset tells the VF about the new LUT */
+			clear_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states);
+			return;
+		}
+
+		dev_warn(ice_pf_to_dev(pf),
+			 "failed to restore RSS LUT size %u of VF %u, using the default: %d\n",
+			 vf->rss_lut_user_size, vf->vf_id, err);
+		vf->rss_lut_user_size = 0;
+	}
+
+	if (ice_vf_trim_req_qs(vf, ICE_LUT_VSI))
+		ice_schedule_vf_reset(vf);
+}
+
 static void ice_devl_hw_res_register(struct devlink *devlink, const char *name,
 				     enum ice_devl_resource_id res_id, u64 cnt,
 				     devlink_resource_occ_get_t *occ_get,
@@ -669,3 +785,28 @@ void ice_devl_pf_resources_register(struct ice_pf *pf)
 	devl_resource_runtime_register(devlink, ICE_RSS_LUT,
 				       &ice_rss_lut_pf_ops, pf);
 }
+
+static const struct devlink_resource_ops ice_rss_lut_vf_ops = {
+	.size_get = ice_rss_lut_vf_size_get,
+	.size_set = ice_rss_lut_vf_size_set,
+};
+
+void ice_devl_vf_resources_register(struct ice_vf *vf)
+{
+	struct devlink_port *devlink_port = &vf->devlink_port;
+	struct devlink_resource_size_params size_params;
+	int err;
+
+	devlink_resource_size_params_init(&size_params, ICE_LUT_VSI_SIZE,
+					  ICE_LUT_PF_SIZE, ICE_LUT_VSI_SIZE,
+					  DEVLINK_RESOURCE_UNIT_ENTRY);
+	err = devl_port_resource_register(devlink_port, "rss_lut",
+					  ICE_LUT_VSI_SIZE, ICE_RSS_LUT,
+					  ICE_TOP_RESOURCE, &size_params);
+	if (WARN_ONCE(err, "failed to register devlink resource rss_lut: %d\n",
+		      err))
+		return;
+
+	devl_port_resource_runtime_register(devlink_port, ICE_RSS_LUT,
+					    &ice_rss_lut_vf_ops, vf);
+}
diff --git a/drivers/net/ethernet/intel/ice/ice_irq.c b/drivers/net/ethernet/intel/ice/ice_irq.c
index cd59579568b7..b2f5807f266f 100644
--- a/drivers/net/ethernet/intel/ice/ice_irq.c
+++ b/drivers/net/ethernet/intel/ice/ice_irq.c
@@ -269,8 +269,12 @@ int ice_virt_get_irqs(struct ice_pf *pf, u32 needed)
  * @index: first index to be free
  * @irqs: number of irqs to free
  */
-void ice_virt_free_irqs(struct ice_pf *pf, u32 index, u32 irqs)
+void ice_virt_free_irqs(struct ice_pf *pf, int index, u32 irqs)
 {
+	/* nothing to free after a failed ice_virt_get_irqs() */
+	if (index < 0)
+		return;
+
 	bitmap_clear(pf->virt_irq_tracker.bm, index - pf->virt_irq_tracker.base,
 		     irqs);
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9755f2cc874f..0bcfe9c1e06c 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -554,7 +554,8 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 	/* Disable VFs until reset is completed */
 	mutex_lock(&pf->vfs.table_lock);
 	ice_for_each_vf(pf, bkt, vf)
-		ice_set_vf_state_dis(vf);
+		scoped_guard(mutex, &vf->cfg_lock)
+			ice_set_vf_state_dis(vf);
 	mutex_unlock(&pf->vfs.table_lock);
 
 	if (ice_is_eswitch_mode_switchdev(pf)) {
@@ -2286,6 +2287,30 @@ static void ice_check_media_subtask(struct ice_pf *pf)
 	}
 }
 
+static void ice_handle_deferred_vf_reset(struct ice_pf *pf)
+{
+	struct ice_vf *vf;
+	unsigned int bkt;
+	int err;
+
+	if (!test_and_clear_bit(ICE_VF_RESET_PENDING, pf->state))
+		return;
+
+	mutex_lock(&pf->vfs.table_lock);
+	ice_for_each_vf(pf, bkt, vf) {
+		if (!test_and_clear_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states))
+			continue;
+
+		dev_info(ice_pf_to_dev(pf), "doing deferred reset of VF %d\n",
+			 vf->vf_id);
+		err = ice_reset_vf(vf, ICE_VF_RESET_NOTIFY | ICE_VF_RESET_LOCK);
+		if (err)
+			dev_warn(ice_pf_to_dev(pf), "deferred reset of VF %d failed: %d\n",
+				 vf->vf_id, err);
+	}
+	mutex_unlock(&pf->vfs.table_lock);
+}
+
 static void ice_service_task_recovery_mode(struct work_struct *work)
 {
 	struct ice_pf *pf = container_of(work, struct ice_pf, serv_task);
@@ -2368,6 +2393,7 @@ static void ice_service_task(struct work_struct *work)
 		return;
 	}
 
+	ice_handle_deferred_vf_reset(pf);
 	ice_process_vflr_event(pf);
 	ice_clean_mailboxq_subtask(pf);
 	ice_clean_sbq_subtask(pf);
@@ -2384,6 +2410,7 @@ static void ice_service_task(struct work_struct *work)
 	if (time_after(jiffies, (start_time + pf->serv_tmr_period)) ||
 	    test_bit(ICE_MDD_EVENT_PENDING, pf->state) ||
 	    test_bit(ICE_VFLR_EVENT_PENDING, pf->state) ||
+	    test_bit(ICE_VF_RESET_PENDING, pf->state) ||
 	    test_bit(ICE_MAILBOXQ_EVENT_PENDING, pf->state) ||
 	    test_bit(ICE_FD_VF_FLUSH_CTX, pf->state) ||
 	    test_bit(ICE_SIDEBANDQ_EVENT_PENDING, pf->state) ||
diff --git a/drivers/net/ethernet/intel/ice/ice_repr.c b/drivers/net/ethernet/intel/ice/ice_repr.c
index 096566c697f4..e378b5ba729a 100644
--- a/drivers/net/ethernet/intel/ice/ice_repr.c
+++ b/drivers/net/ethernet/intel/ice/ice_repr.c
@@ -340,7 +340,7 @@ static void ice_repr_rem_vf(struct ice_repr *repr)
 	ice_eswitch_decfg_vsi(repr->src_vsi, repr->parent_mac);
 	ice_pass_vf_tx_lldp(repr->src_vsi, true);
 	unregister_netdev(repr->netdev);
-	ice_devlink_destroy_vf_port(repr->vf);
+	devl_rate_leaf_destroy(&repr->vf->devlink_port);
 	ice_virtchnl_set_dflt_ops(repr->vf);
 }
 
@@ -411,14 +411,10 @@ static int ice_repr_add_vf(struct ice_repr *repr)
 	struct devlink *devlink;
 	int err;
 
-	err = ice_devlink_create_vf_port(vf);
-	if (err)
-		return err;
-
 	SET_NETDEV_DEVLINK_PORT(repr->netdev, &vf->devlink_port);
 	err = ice_repr_reg_netdev(repr->netdev, &ice_repr_vf_netdev_ops);
 	if (err)
-		goto err_netdev;
+		return err;
 
 	err = ice_drop_vf_tx_lldp(repr->src_vsi, true);
 	if (err)
@@ -439,8 +435,6 @@ static int ice_repr_add_vf(struct ice_repr *repr)
 	ice_pass_vf_tx_lldp(repr->src_vsi, true);
 err_drop_lldp:
 	unregister_netdev(repr->netdev);
-err_netdev:
-	ice_devlink_destroy_vf_port(vf);
 	return err;
 }
 
diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index 044cd585690c..3d2924565906 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -13,6 +13,7 @@
 #include "ice_flex_pipe.h"
 #include "ice_vf_vsi_vlan_ops.h"
 #include "ice_vlan.h"
+#include "devlink/port.h"
 
 /**
  * ice_free_vf_entries - Free all VF entries from the hash table
@@ -73,7 +74,7 @@ static void ice_free_vf_res(struct ice_vf *vf)
 	memset(&vf->mdd_rx_events, 0, sizeof(vf->mdd_rx_events));
 
 	/* Disable interrupts so that VF starts in a known state */
-	for (i = vf->first_vector_idx; i <= last_vector_idx; i++) {
+	for (i = vf->first_vector_idx; i >= 0 && i <= last_vector_idx; i++) {
 		wr32(&pf->hw, GLINT_DYN_CTL(i), GLINT_DYN_CTL_CLEARPBA_M);
 		ice_flush(&pf->hw);
 	}
@@ -105,7 +106,7 @@ static void ice_dis_vf_mappings(struct ice_vf *vf)
 
 	first = vf->first_vector_idx;
 	last = first + vf->num_msix - 1;
-	for (v = first; v <= last; v++) {
+	for (v = first; v >= 0 && v <= last; v++) {
 		u32 reg;
 
 		reg = FIELD_PREP(GLINT_VECT2FUNC_IS_PF_M, 1) |
@@ -166,6 +167,7 @@ void ice_free_vfs(struct ice_pf *pf)
 		mutex_unlock(&vf->cfg_lock);
 
 		ice_eswitch_detach_vf(pf, vf);
+		ice_devlink_destroy_vf_port(vf);
 
 		mutex_lock(&vf->cfg_lock);
 
@@ -248,6 +250,9 @@ static void ice_ena_vf_msix_mappings(struct ice_vf *vf)
 	struct ice_hw *hw;
 	u32 reg;
 
+	if (vf->first_vector_idx < 0)
+		return;
+
 	hw = &pf->hw;
 	pf_based_first_msix = vf->first_vector_idx;
 	pf_based_last_msix = (pf_based_first_msix + vf->num_msix) - 1;
@@ -498,11 +503,18 @@ static int ice_start_vfs(struct ice_pf *pf)
 			goto teardown;
 		}
 
+		retval = ice_devlink_create_vf_port(vf);
+		if (retval) {
+			ice_vf_vsi_release(vf);
+			goto teardown;
+		}
+
 		if (ice_is_eswitch_mode_switchdev(pf)) {
 			retval = ice_eswitch_attach_vf(pf, vf);
 			if (retval) {
 				dev_err(ice_pf_to_dev(pf), "Failed to attach VF %d to eswitch, error %d",
 					vf->vf_id, retval);
+				ice_devlink_destroy_vf_port(vf);
 				ice_vf_vsi_release(vf);
 				goto teardown;
 			}
@@ -537,6 +549,7 @@ static int ice_start_vfs(struct ice_pf *pf)
 
 		/* detach outside of cfg_lock, see ice_free_vfs() */
 		ice_eswitch_detach_vf(pf, vf);
+		ice_devlink_destroy_vf_port(vf);
 
 		mutex_lock(&vf->cfg_lock);
 		ice_dis_vf_mappings(vf);
@@ -690,6 +703,15 @@ static void ice_sriov_post_vsi_rebuild(struct ice_vf *vf)
 	wr32(&vf->pf->hw, VFGEN_RSTAT(vf->vf_id), VIRTCHNL_VFR_VFACTIVE);
 }
 
+static struct ice_q_vector *ice_sriov_get_q_vector(struct ice_vsi *vsi,
+						   u16 vector_id)
+{
+	/* Subtract non queue vector from vector_id passed by VF
+	 * to get actual number of VSI queue vector array index
+	 */
+	return vsi->q_vectors[vector_id - ICE_NONQ_VECS_VF];
+}
+
 static const struct ice_vf_ops ice_sriov_vf_ops = {
 	.reset_type = ICE_VF_RESET,
 	.free = ice_sriov_free_vf,
@@ -700,6 +722,7 @@ static const struct ice_vf_ops ice_sriov_vf_ops = {
 	.clear_reset_trigger = ice_sriov_clear_reset_trigger,
 	.irq_close = NULL,
 	.post_vsi_rebuild = ice_sriov_post_vsi_rebuild,
+	.get_q_vector = ice_sriov_get_q_vector,
 };
 
 /**
@@ -947,7 +970,7 @@ static void ice_sriov_remap_vectors(struct ice_pf *pf, u16 restricted_id)
 }
 
 /**
- * ice_sriov_set_msix_vec_count
+ * ice_sriov_set_msix_vec_count - set the MSI-X vector count of a VF
  * @vf_dev: pointer to pci_dev struct of VF device
  * @msix_vec_count: new value for MSI-X amount on this VF
  *
@@ -968,6 +991,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	bool needs_rebuild = false;
 	struct ice_vsi *vsi;
 	struct ice_vf *vf;
+	int need_qs, max_qs;
 
 	if (!ice_get_num_vfs(pf))
 		return -ENOENT;
@@ -981,33 +1005,53 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	/* add 1 MSI-X for OICR */
 	msix_vec_count += 1;
 
-	if (queues > min(ice_get_avail_txq_count(pf),
-			 ice_get_avail_rxq_count(pf)))
-		return -EINVAL;
-
 	if (msix_vec_count < ICE_MIN_INTR_PER_VF)
 		return -EINVAL;
 
 	vf = ice_get_vf_by_dev(pf, vf_dev);
 	if (!vf)
 		return -ENOENT;
 
 	mutex_lock(&vf->cfg_lock);
 
+	if (!ice_vf_is_ready(vf) || ice_is_reset_in_progress(pf->state)) {
+		mutex_unlock(&vf->cfg_lock);
+		ice_put_vf(vf);
+		return -EBUSY;
+	}
+
 	vsi = ice_get_vf_vsi(vf);
 	if (!vsi) {
 		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -ENOENT;
 	}
+	queues = min(queues, ice_lut_type_to_qs_num(vsi->rss_lut_type));
 
 	/* No need to rebuild if we're setting to the same value */
 	if (msix_vec_count == vf->num_msix) {
 		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return 0;
 	}
 
+	max_qs = ice_vf_max_contig_qs(vf, vsi);
+	if (max_qs < 0) {
+		mutex_unlock(&vf->cfg_lock);
+		ice_put_vf(vf);
+		return max_qs;
+	}
+
+	need_qs = queues;
+	if (vf->num_req_qs)
+		need_qs = vf->num_req_qs;
+	/* VSI rebuild takes one free range for all queues of the VF */
+	if (need_qs > max_qs) {
+		mutex_unlock(&vf->cfg_lock);
+		ice_put_vf(vf);
+		return -ENOSPC;
+	}
+
 	prev_msix = vf->num_msix;
 	prev_queues = vf->num_vf_qs;
 
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index 4a3ee0279506..82a3d6b8e869 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -6,6 +6,7 @@
 #include "ice_lib.h"
 #include "ice_fltr.h"
 #include "virt/allowlist.h"
+#include "devlink/resource.h"
 
 /* Public functions which may be accessed by all driver files */
 
@@ -261,17 +262,25 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
 {
 	struct ice_vsi *vsi = ice_get_vf_vsi(vf);
 	struct ice_pf *pf = vf->pf;
-	int err;
+	int prev_qs, err;
 
 	if (WARN_ON(!vsi))
 		return -EINVAL;
 
 	vsi->flags = ICE_VSI_FLAG_NO_INIT;
 
 	ice_vsi_decfg(vsi);
 	ice_fltr_remove_all(vsi);
 
+	prev_qs = vf->num_vf_qs;
 	err = ice_vsi_cfg(vsi);
+	if (err && vf->num_req_qs && vf->num_req_qs != prev_qs) {
+		dev_warn(ice_pf_to_dev(pf), "VF %u got no room for %u queues, keeping %u\n",
+			 vf->vf_id, vf->num_req_qs, prev_qs);
+		vf->num_req_qs = 0;
+		vf->num_vf_qs = prev_qs;
+		err = ice_vsi_cfg(vsi);
+	}
 	if (err) {
 		dev_err(ice_pf_to_dev(pf),
 			"Failed to reconfigure the VF%u's VSI, error %d\n",
@@ -806,6 +815,8 @@ void ice_reset_all_vfs(struct ice_pf *pf)
 
 		vf->driver_caps = 0;
 		ice_vc_set_default_allowlist(vf);
+		/* the VSI rebuild applies what a deferred reset was for */
+		clear_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states);
 
 		ice_vf_fdir_exit(vf);
 		ice_vf_fdir_init(vf);
@@ -819,9 +830,12 @@ void ice_reset_all_vfs(struct ice_pf *pf)
 		if (ice_vf_rebuild_vsi(vf)) {
 			dev_err(dev, "VF %u VSI rebuild failed, leaving VF disabled\n",
 				vf->vf_id);
+			/* INIT stays clear, but let a VFLR reset the VF */
+			clear_bit(ICE_VF_STATE_DIS, vf->vf_states);
 			mutex_unlock(&vf->cfg_lock);
 			continue;
 		}
+		ice_restore_rss_lut_vf(vf);
 		ice_vf_post_vsi_rebuild(vf);
 
 		mutex_unlock(&vf->cfg_lock);
@@ -948,6 +962,8 @@ int ice_reset_vf(struct ice_vf *vf, u32 flags)
 
 	/* Set VF disable bit state here, before triggering reset */
 	set_bit(ICE_VF_STATE_DIS, vf->vf_states);
+	/* this reset applies what a deferred reset was requested for */
+	clear_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states);
 	ice_trigger_vf_reset(vf, flags & ICE_VF_RESET_VFLR, false);
 
 	vsi = ice_get_vf_vsi(vf);
@@ -1025,14 +1041,29 @@ int ice_reset_vf(struct ice_vf *vf, u32 flags)
 	return err;
 }
 
+/**
+ * ice_schedule_vf_reset - reset VF, deferred to next service_task context
+ * @vf: VF to reset
+ */
+void ice_schedule_vf_reset(struct ice_vf *vf)
+{
+	set_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states);
+	/* pairs with test_and_clear_bit() in ice_handle_deferred_vf_reset() */
+	smp_mb__after_atomic();
+	set_bit(ICE_VF_RESET_PENDING, vf->pf->state);
+	ice_service_task_schedule(vf->pf);
+}
+
 /**
  * ice_set_vf_state_dis - Set VF state to disabled
  * @vf: pointer to the VF structure
  */
 void ice_set_vf_state_dis(struct ice_vf *vf)
 {
 	ice_set_vf_state_qs_dis(vf);
 	vf->vf_ops->clear_reset_state(vf);
+	/* until ice_reset_all_vfs() rebuilds the VF */
+	set_bit(ICE_VF_STATE_DIS, vf->vf_states);
 }
 
 /* Private functions only accessed from other virtualization files */
@@ -1079,6 +1110,8 @@ void ice_deinitialize_vf_entry(struct ice_vf *vf)
 {
 	struct ice_pf *pf = vf->pf;
 
+	ice_free_rss_lut_vf(vf);
+
 	if (!ice_is_feature_supported(pf, ICE_F_MBX_LIMIT))
 		list_del(&vf->mbx_info.list_entry);
 }
@@ -1100,6 +1133,54 @@ void ice_dis_vf_qs(struct ice_vf *vf)
 	ice_set_vf_state_qs_dis(vf);
 }
 
+/**
+ * ice_vf_max_contig_qs - get the most queues VF could get in one range
+ * @vf: pointer to the VF info
+ * @vsi: VSI of the VF
+ *
+ * Scattered queue mapping is not implemented for VFs. Queues of the VF count
+ * as free, as VSI rebuild releases them before it takes the new range.
+ *
+ * Return: length of the longest range of free Tx queues and Rx queues,
+ * or -ENOMEM.
+ */
+int ice_vf_max_contig_qs(struct ice_vf *vf, struct ice_vsi *vsi)
+{
+	struct ice_pf *pf = vf->pf;
+	unsigned long *txqs, *rxqs;
+	int max_tx = 0, max_rx = 0;
+	int b, e;
+
+	txqs = bitmap_alloc(pf->max_pf_txqs, GFP_KERNEL);
+	rxqs = bitmap_alloc(pf->max_pf_rxqs, GFP_KERNEL);
+	if (!txqs || !rxqs) {
+		bitmap_free(txqs);
+		bitmap_free(rxqs);
+		return -ENOMEM;
+	}
+
+	scoped_guard(mutex, &pf->avail_q_mutex) {
+		bitmap_copy(txqs, pf->avail_txqs, pf->max_pf_txqs);
+		bitmap_copy(rxqs, pf->avail_rxqs, pf->max_pf_rxqs);
+	}
+	if (vsi->txq_map && vsi->rxq_map) {
+		for (int i = 0; i < vsi->alloc_txq; i++)
+			clear_bit(vsi->txq_map[i], txqs);
+		for (int i = 0; i < vsi->alloc_rxq; i++)
+			clear_bit(vsi->rxq_map[i], rxqs);
+	}
+
+	for_each_clear_bitrange(b, e, txqs, pf->max_pf_txqs)
+		max_tx = max(max_tx, e - b);
+	for_each_clear_bitrange(b, e, rxqs, pf->max_pf_rxqs)
+		max_rx = max(max_rx, e - b);
+
+	bitmap_free(txqs);
+	bitmap_free(rxqs);
+
+	return min(max_tx, max_rx);
+}
+
 /**
  * ice_err_to_virt_err - translate errors for VF return code
  * @err: error return code
diff --git a/drivers/net/ethernet/intel/ice/virt/queues.c b/drivers/net/ethernet/intel/ice/virt/queues.c
index e8635236cb6c..3836cdefcefb 100644
--- a/drivers/net/ethernet/intel/ice/virt/queues.c
+++ b/drivers/net/ethernet/intel/ice/virt/queues.c
@@ -987,7 +987,7 @@ int ice_vc_cfg_qs_msg(struct ice_vf *vf, u8 *msg)
 }
 
 /**
- * ice_vc_request_qs_msg
+ * ice_vc_request_qs_msg - handle a VF request for a new number of queues
  * @vf: pointer to the VF info
  * @msg: pointer to the msg buffer
  *
@@ -1004,33 +1004,46 @@ int ice_vc_request_qs_msg(struct ice_vf *vf, u8 *msg)
 	u16 req_queues = vfres->num_queue_pairs;
 	struct ice_pf *pf = vf->pf;
 	u16 max_allowed_vf_queues;
-	u16 tx_rx_queue_left;
+	struct ice_vsi *vsi;
 	struct device *dev;
-	u16 cur_queues;
+	u16 max_lut_queues;
+	int max_contig_qs;
 
 	dev = ice_pf_to_dev(pf);
 	if (!test_bit(ICE_VF_STATE_ACTIVE, vf->vf_states)) {
 		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
 		goto error_param;
 	}
 
-	cur_queues = vf->num_vf_qs;
-	tx_rx_queue_left = min_t(u16, ice_get_avail_txq_count(pf),
-				 ice_get_avail_rxq_count(pf));
-	max_allowed_vf_queues = tx_rx_queue_left + cur_queues;
+	vsi = ice_get_vf_vsi(vf);
+	if (!vsi) {
+		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
+		goto error_param;
+	}
+
+	/* without LARGE_NUM_QPAIRS, VF can only use the v1 queue opcodes */
+	if (vf->driver_caps & VIRTCHNL_VF_LARGE_NUM_QPAIRS)
+		max_lut_queues = ice_lut_type_to_qs_num(vsi->rss_lut_type);
+	else
+		max_lut_queues = ICE_MAX_QS_PER_VF_VCV1;
+	max_contig_qs = ice_vf_max_contig_qs(vf, vsi);
+	if (max_contig_qs < 0) {
+		v_ret = VIRTCHNL_STATUS_ERR_NO_MEMORY;
+		goto error_param;
+	}
+	max_allowed_vf_queues = min(max_contig_qs, max_lut_queues);
+	if (req_queues > max_lut_queues) {
+		vfres->num_queue_pairs = max_allowed_vf_queues;
+		goto error_param;
+	}
+
 	if (!req_queues) {
 		dev_err(dev, "VF %d tried to request 0 queues. Ignoring.\n",
 			vf->vf_id);
-	} else if (req_queues > ICE_MAX_QS_PER_VF_VCV1) {
-		dev_err(dev, "VF %d tried to request more than %d queues.\n",
-			vf->vf_id, ICE_MAX_QS_PER_VF_VCV1);
-		vfres->num_queue_pairs = ICE_MAX_QS_PER_VF_VCV1;
-	} else if (req_queues > cur_queues &&
-		   req_queues - cur_queues > tx_rx_queue_left) {
-		dev_warn(dev, "VF %d requested %u more queues, but only %u left.\n",
-			 vf->vf_id, req_queues - cur_queues, tx_rx_queue_left);
-		vfres->num_queue_pairs = min_t(u16, max_allowed_vf_queues,
-					       ICE_MAX_QS_PER_VF_VCV1);
+	} else if (req_queues > max_allowed_vf_queues) {
+		dev_warn(dev, "VF %d requested %u queues, but only %u are free in one range.\n",
+			 vf->vf_id, req_queues, max_allowed_vf_queues);
+		vfres->num_queue_pairs = max_allowed_vf_queues;
 	} else {
 		/* request is successful, then reset VF */
 		vf->num_req_qs = req_queues;
diff --git a/drivers/net/ethernet/intel/ice/virt/rss.c b/drivers/net/ethernet/intel/ice/virt/rss.c
index 960012ca91b5..99d9295af79c 100644
--- a/drivers/net/ethernet/intel/ice/virt/rss.c
+++ b/drivers/net/ethernet/intel/ice/virt/rss.c
@@ -3,6 +3,7 @@
 
 #include "rss.h"
 #include "ice_vf_lib_private.h"
+#include "ice_lib.h"
 #include "ice.h"
 
 #define FIELD_SELECTOR(proto_hdr_field) \
@@ -1734,7 +1735,9 @@ int ice_vc_config_rss_lut(struct ice_vf *vf, u8 *msg)
 {
 	struct virtchnl_rss_lut *vrl = (struct virtchnl_rss_lut *)msg;
 	enum virtchnl_status_code v_ret = VIRTCHNL_STATUS_SUCCESS;
+	int lut_size = ICE_LUT_VSI_SIZE;
 	struct ice_vsi *vsi;
+	u8 *lut;
 
 	if (!test_bit(ICE_VF_STATE_ACTIVE, vf->vf_states)) {
 		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
@@ -1746,24 +1749,38 @@ int ice_vc_config_rss_lut(struct ice_vf *vf, u8 *msg)
 		goto error_param;
 	}
 
-	if (vrl->lut_entries != ICE_LUT_VSI_SIZE) {
+	vsi = ice_get_vf_vsi(vf);
+	if (!vsi) {
 		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
 		goto error_param;
 	}
 
-	if (!test_bit(ICE_FLAG_RSS_ENA, vf->pf->flags)) {
+	/* the LUT size reported in the GET_VF_RESOURCES reply */
+	if (vf->driver_caps & VIRTCHNL_VF_LARGE_NUM_QPAIRS)
+		lut_size = vsi->rss_table_size;
+	if (vrl->lut_entries != lut_size) {
 		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
 		goto error_param;
 	}
 
-	vsi = ice_get_vf_vsi(vf);
-	if (!vsi) {
+	if (!test_bit(ICE_FLAG_RSS_ENA, vf->pf->flags)) {
 		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
 		goto error_param;
 	}
 
-	if (ice_set_rss_lut(vsi, vrl->lut, ICE_LUT_VSI_SIZE))
+	lut = kmalloc(vsi->rss_table_size, GFP_KERNEL);
+	if (!lut) {
+		v_ret = VIRTCHNL_STATUS_ERR_NO_MEMORY;
+		goto error_param;
+	}
+
+	/* repeat the LUT of the VF over the whole RSS LUT of its VSI */
+	for (int i = 0; i < vsi->rss_table_size; i++)
+		lut[i] = vrl->lut[i % lut_size];
+
+	if (ice_set_rss_lut(vsi, lut, vsi->rss_table_size))
 		v_ret = VIRTCHNL_STATUS_ERR_ADMIN_QUEUE_ERROR;
+	kfree(lut);
 error_param:
 	return ice_vc_send_msg_to_vf(vf, VIRTCHNL_OP_CONFIG_RSS_LUT, v_ret,
 				     NULL, 0);
@@ -1920,3 +1937,30 @@ int ice_vc_set_rss_hashcfg(struct ice_vf *vf, u8 *msg)
 				     NULL, 0);
 }
 
+int ice_vc_get_max_rss_qregion(struct ice_vf *vf)
+{
+	enum virtchnl_status_code v_ret = VIRTCHNL_STATUS_SUCCESS;
+	struct virtchnl_max_rss_qregion max_rss_qregion = {};
+	struct ice_vsi *vsi;
+	int err, len = 0;
+
+	if (!test_bit(ICE_VF_STATE_ACTIVE, vf->vf_states)) {
+		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
+		goto reply;
+	}
+
+	vsi = ice_get_vf_vsi(vf);
+	if (!vsi) {
+		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
+		goto reply;
+	}
+
+	len = sizeof(max_rss_qregion);
+	max_rss_qregion.vport_id = ICE_VF_VSI_ID;
+	max_rss_qregion.qregion_width =
+		ilog2(ice_lut_type_to_qs_num(vsi->rss_lut_type));
+reply:
+	err = ice_vc_send_msg_to_vf(vf, VIRTCHNL_OP_GET_MAX_RSS_QREGION, v_ret,
+				    (u8 *)&max_rss_qregion, len);
+	return err;
+}
diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
index ca8018e3dd42..8ea68c95f13c 100644
--- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
+++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
@@ -329,12 +329,19 @@ static int ice_vc_get_vf_res_msg(struct ice_vf *vf, u8 *msg)
 	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP)
 		vfres->vf_cap_flags |= VIRTCHNL_VF_CAP_PTP;
 
+	if (vf->driver_caps & VIRTCHNL_VF_LARGE_NUM_QPAIRS &&
+	    vsi->rss_lut_type != ICE_LUT_VSI)
+		vfres->vf_cap_flags |= VIRTCHNL_VF_LARGE_NUM_QPAIRS;
+
 	vfres->num_vsis = 1;
 	/* Tx and Rx queue are equal for VF */
 	vfres->num_queue_pairs = vsi->num_txq;
 	vfres->max_vectors = vf->num_msix;
 	vfres->rss_key_size = ICE_VSIQF_HKEY_ARRAY_SIZE;
 	vfres->rss_lut_size = ICE_LUT_VSI_SIZE;
+	/* older VF drivers allocate their RSS LUT only once, at init */
+	if (vfres->vf_cap_flags & VIRTCHNL_VF_LARGE_NUM_QPAIRS)
+		vfres->rss_lut_size = vsi->rss_table_size;
 	vfres->max_mtu = ice_vc_get_max_frame_size(vf);
 
 	vfres->vsi_res[0].vsi_id = ICE_VF_VSI_ID;
@@ -2533,6 +2540,10 @@ static const struct ice_virtchnl_ops ice_virtchnl_dflt_ops = {
 	.cfg_q_quanta = ice_vc_cfg_q_quanta,
 	.get_ptp_cap = ice_vc_get_ptp_cap,
 	.get_phc_time = ice_vc_get_phc_time,
+	.get_max_rss_qregion = ice_vc_get_max_rss_qregion,
+	.ena_qs_v2_msg = ice_vc_ena_qs_v2_msg,
+	.dis_qs_v2_msg = ice_vc_dis_qs_v2_msg,
+	.map_q_vector_msg = ice_vc_map_q_vector_msg,
 	/* If you add a new op here please make sure to add it to
 	 * ice_virtchnl_repr_ops as well.
 	 */
@@ -2670,6 +2681,10 @@ static const struct ice_virtchnl_ops ice_virtchnl_repr_ops = {
 	.cfg_q_quanta = ice_vc_cfg_q_quanta,
 	.get_ptp_cap = ice_vc_get_ptp_cap,
 	.get_phc_time = ice_vc_get_phc_time,
+	.get_max_rss_qregion = ice_vc_get_max_rss_qregion,
+	.ena_qs_v2_msg = ice_vc_ena_qs_v2_msg,
+	.dis_qs_v2_msg = ice_vc_dis_qs_v2_msg,
+	.map_q_vector_msg = ice_vc_map_q_vector_msg,
 };
 
 /**
@@ -2766,6 +2781,13 @@ void ice_vc_process_vf_msg(struct ice_pf *pf, struct ice_rq_event_info *event,
 		goto error_handler;
 	}
 
+	/* VF must not see a config change before the reset that applies it */
+	if (test_and_clear_bit(ICE_VF_STATE_NEEDS_RESET, vf->vf_states)) {
+		dev_info(dev, "doing deferred reset of VF %d\n", vf_id);
+		ice_reset_vf(vf, ICE_VF_RESET_NOTIFY);
+		goto finish;
+	}
+
 	ops = vf->virtchnl_ops;
 
 	/* Perform basic checks on the msg */
@@ -2901,6 +2923,20 @@ void ice_vc_process_vf_msg(struct ice_pf *pf, struct ice_rq_event_info *event,
 	case VIRTCHNL_OP_GET_QOS_CAPS:
 		err = ops->get_qos_caps(vf);
 		break;
+	case VIRTCHNL_OP_GET_MAX_RSS_QREGION:
+		err = ops->get_max_rss_qregion(vf);
+		break;
+	case VIRTCHNL_OP_ENABLE_QUEUES_V2:
+		err = ops->ena_qs_v2_msg(vf, msg, msglen);
+		if (!err)
+			ice_vc_notify_vf_link_state(vf);
+		break;
+	case VIRTCHNL_OP_DISABLE_QUEUES_V2:
+		err = ops->dis_qs_v2_msg(vf, msg, msglen);
+		break;
+	case VIRTCHNL_OP_MAP_QUEUE_VECTOR:
+		err = ops->map_q_vector_msg(vf, msg, msglen);
+		break;
 	case VIRTCHNL_OP_CONFIG_QUEUE_BW:
 		err = ops->cfg_q_bw(vf, msg);
 		break;
-- 
2.51.1

