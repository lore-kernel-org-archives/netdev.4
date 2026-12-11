Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025872;
	b=V5FPi3PTCAlRyz40HkgxNXgupIFmmvdV2b22zTzJQGwR49JM3pDWRc4Gp5RvLdhimp2d
	 Noh6sqKAKcR+8lQ8lcuJ2rNT9AsR6I5Qouf5DHUQnOPn1/QGw/f9G9rLhnvQ2Hwr0qSu8
	 C+NHPzE7PzcYG/LhlRGtxFH01ehu1v4tkiQVmQeuswDMdALi1htJavHMrs8yP2Nh0K2cx
	 b6eWX1jeW1Pi/tNEJlXeiQuGzafh3o9NKIN8PkLkH4vXtyzi65TXGXU8jkvxHMwwInS9I
	 t0WI0P1IFLiUwgh3dZUWjh+eURrM2k0H4bg4RtOba/WJoiTRRTjlZu5ziHdPG29ih+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DjRTz8Ghw4NHoMnmvAtdGBrPVUd6tILoztpgmipJcLE=;
	b=NURghqmKeGxuJS0N/INc7ZalX7i5i+AvmpxLfGue03fjjiQzgyZ4a5T5A+SnelCe6KlR
	 7dUkjJeFovIIvqt+7coEXZ78KdShlPUutF/6K16a2GBxHgXD6L3d/PyO8HsCxif43Npnm
	 TVKFBJ82uL1ovf7h9Msnvr2dSevfaTutYVnV81s6WX8aooDs5TUUnZnHITN0lK+N5Z9/1
	 PvIp3IsYPZLhkcutMsITr0DnrS4u0ePSn4qz4+1DN8scSqYhvr3B8Lc1XBSxCshVWs3ca
	 m/ClrjiG0o9fFP4celbrjKrxB3JM/UZuK6FLNlNLQ2x65LWtCF6/v8Wm4nu/Lh8c1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwXINPPS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4085606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4085606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwXINPPS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025872; x=1828561872;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DjRTz8Ghw4NHoMnmvAtdGBrPVUd6tILoztpgmipJcLE=;
  b=XwXINPPSw8jxjKW93h0xgux6fEdD1vSw3XrKnRQeVyswgopnZoKDmlEg
   5e8kn+9Y7EJx6tmQYhnEdDhGgBEFK3LNEdwGsHdnM0GBrVxT7ZSr2ntrn
   C/U74VQ0hI1GNoXLjVqFxGxaOUcsQ5Y9zcQzgXUDUmb8XWo8ZYKGggkXf
   Jy/4BaVFj2MyxG43d31cqbm0rqPKUZcbBIGWbMBDFC55iZZMvzCb3xWXT
   qkcnQ2/q7SoA2zDGsO/7T2cZMUOxHWG6bz+0MZ2Y4bXVyAgms305hrT/z
   k95sY/3WJg/gbRnZ5/Rwer4gPTmsdGgvU8+DaQkqVPnadYTIQUtGwBMBX
   Q==;
X-CSE-ConnectionGUID: eMY726LcQK+PZ0jl7tT8wQ==
X-CSE-MsgGUID: a3Ih56EtTX22QgGbJVmhow==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6004749"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6004749"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:51:11 -0800
X-CSE-ConnectionGUID: 2TtU0YKRQcOEiP/iSw8otQ==
X-CSE-MsgGUID: 9/8uSjdzTw+vy0gSV1lhwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16168642"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 13:51:06 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.142])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id EDDAC332B2;
	Fri, 11 Dec 2026 21:51:03 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jiri Pirko <jiri@resnulli.us>,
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
	cratiu@nvidia.com,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net-next v8 00/15] devlink, mlx5, iavf, ice: XLVF for iavf
Date: Fri, 11 Dec 2026 22:46:08 +0100
Message-ID: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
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

Also available here:
https://github.com/pkitszel/linux/tree/xlvf-v8
(no mlx changes, just kept series name)

The purpose of this series is to allow iavf to use more than 16 queue
pairs, in two modes: up to 64 and up to 256 queue pairs.

In order to support more queues for VF, we must give it a bigger RSS
table (GLOBAL LUT or PF LUT). There are 16 GLOBAL LUTs on E810, and one
PF LUT for every PF on given card. Both kinds could be (re)assigned to
a VF, while a PF must hold at least one of them at any given moment.
GLOBAL LUT allows VF to use up to 64 queues, PF LUT lets it use up to
256 queues.

RSS LUTs are exposed to the user for assignment via devlink resources
API, which I have extended to make it possible.

As Jakub asked, the series starts with two prep patches split out of
the bigger ones: "iavf: keep RSS config across resets" fixes old iavf
bugs that apply to every PF, and keeps the RSS config set by the user
across resets; "ice: prepare RSS LUT config for runtime LUT changes"
adds the locking and the queue caps needed to change an RSS LUT at
runtime.

Devlink changes:
1. Add a configuration mode (cmode) to resources, reusing the values
   of enum devlink_param_cmode. Every device resource reports its
   cmode, like each param value does; port resources can't be set and
   don't report it. Existing resources are "driverinit": a size
   set by the user is staged as size_new until the next reload.
   The driver applies the size of a "runtime" resource right away, via
   .size_set(), or fails it with nothing changed, and reports the size
   via .size_get(); occ is the current use, as before. ice RSS LUTs are
   exposed that way. The first take on it was an RFC in Feb 2025, link
   in the patch. The proposed iproute2 change for the resource cmode is
   here:
   https://github.com/pkitszel/iproute2/commit/4980d439872d09e7319dbe27ca9ef7ba89345337
   I will send it properly as soon as this series is merged.
2. (minor) Add devlink_alloc_drv(), to allocate a devlink instance for
   a device on behalf of another driver. ice uses it for the VF devlink
   instance, which has to be owned by ice regardless of the driver bound
   to the VF device.

There are also patches for Admin Queue extension, GLOBAL RSS LUT
alloc/free, and two rather big "new opcodes" patches, by Ahmed (iavf)
and Brett (ice).

Finally there is a patch that adds devlink instance for VF and
registers devlink resources on it, combined with all the glue code to
make actual use of the whole series and accept the larger number of
queues for VF. This (the last) patch contains usage examples.

Each PF and each VF has one "rss_lut" resource, the size of the RSS LUT
it uses, in entries: 64 (VSI LUT, VF only), 512 (GLOBAL LUT), or 2048
(PF LUT). The "whole device" instance reports how many LUTs of each
kind the device has (size), and how many of them are in use (occ),
read-only. On a card with 8 PFs:
$ devlink resource show devlink_index/11
devlink_index/11:
  name rss_lut_512 size 16 occ 0 unit entry dpipe_tables none
  name rss_lut_2048 size 8 occ 8 unit entry dpipe_tables none
$ sudo devlink resource set pci/0000:18:00.0 path rss_lut size 512
$ devlink resource show pci/0000:18:00.0
pci/0000:18:00.0:
  name rss_lut size 512 unit entry size_min 512 size_max 2048 size_gran 512 dpipe_tables none

The RSS indirection table set by the user is kept on a LUT change, and
on reset: ethtool_rxfh_indir_resize() repeats it to fill a bigger LUT,
and folds it into a smaller one. ice rejects a PF LUT change when the
table can't be folded into the new LUT, or uses queues that the new LUT
can't spread traffic to. iavf drops the table only when it can't be
folded, or uses queues the VF no longer has.

Fixes of pre-existing issues that this series would make worse, sent
separately:
 * "ice: fix devlink rate tree teardown from DCB/mqprio", a UAF and a
   lock inversion in ice_tear_down_devlink_rate_tree():
   https://lore.kernel.org/netdev/20261210104933.232032-1-przemyslaw.kitszel@intel.com
   Today the deadlock is reachable only in switchdev mode, with this
   series in legacy mode too, as the VF devlink instances take the PF
   devlink lock under the VF table lock. The branch above has these
   two patches below the series, but both series apply on net-next on
   their own, in any order, and can be merged independently.
 * "ice, devlink: fixes found while working on XLVF", the error paths
   of ice VSI queue allocation, easier to hit with up to 256 queues per
   VF, and a devlink doc update: the shared instance lock may be taken
   under RTNL, as this series does. Also independent of this series.

The fixes for the UAF and the EMSGSIZE that Petr reported on v7, and
for the LAG queue moves, are in net-next already.

Things AI reports but I don't want to change:
 * hardening against a malicious or buggy FW: we have to trust the FW
 * hardening of the VF against a malicious or buggy PF: likewise, VF has
   to trust its PF
 * iavf: ethtool -L max is the PF RSS region in LARGE mode, so iavf
   asks only for queues that RSS can spread traffic to; ice never
   grants a VF request for more queues than its RSS region, only the
   admin can give a VF more, via sriov_vf_msix_count
 * iavf: fixes of older bugs that apply to every PF are in the first
   patch, for net-next, not net: they are rarely hit without the rest
   of this series, which makes them common
 * non-atomic updates of iavf adapter->flags: pre-existing pattern in
   the whole driver, out of scope of this series


v8:
 * rebase on net-next with "ice: lock VF config while changing its
   MSI-X vector count": release vf->cfg_lock on the -ENOSPC path of
   sriov_vf_msix_count
 * devlink: DEVLINK_CMD_RESOURCE_SET doesn't take the cmode anymore,
   a resource has only one; port resources don't report the cmode
 * ice: fail the scattered queue allocation only for a VF that doesn't
   fit in it, the PF cuts its queue count to 16 again; PF ethtool -L
   with no free contiguous range oopsed in v7 (Petr)
 * ice: survive a failed VF VSI rebuild, which a VF with too many
   queues for one free range now gets; a VF whose granted queue count
   doesn't fit at the reset keeps its previous count
 * ice: LAG: move the last of 256 VF Tx queues first, with its own
   command, and move it back when the command for the other 255 fails,
   instead of commands of up to U8_MAX queues
 * ice: sriov_vf_msix_count: reject counts above the VF queue limit,
   fail with -EBUSY while a reset is in progress or the VF is not
   ready, and cap the queue count at what the VF RSS LUT can address;
   drop the check against all free PF queues, which didn't count the
   VF's own queues as free, the one free range check covers it
 * ice: skip the vectors of a VF whose MSI-X allocation failed, instead
   of writing the registers of PF vectors
 * ice: handle a bitmap allocation failure in ice_vf_max_contig_qs();
   warn when the VF devlink instance can't be created
 * ice: mark VFs disabled before a PF reset under their cfg_lock, and
   take it also when ice_rebuild_rss_luts() switches a VF back to its
   VSI LUT
 * ice: reject RSS LUT changes after a failed devlink reload; take a
   GLOBAL LUT handed out by FW also when the table still has an owner
   for it, CORER frees the LUTs of all PFs
 * iavf: send the Tx chunk first in ENABLE/DISABLE_QUEUES_V2; clamp the
   queue count of each VSI resource on its own
 * iavf: at init, check the length of the PF reply to a queue request,
   and after a denial ask only for fewer queues than before
 * iavf: ethtool -l reports max_combined at least as large as the VF
   allocation; return the error from sending GET_MAX_RSS_QREGION
 * iavf: clear the pending queue enable when the PF rejects the queue
   config
 * iavf: count only consecutive failures in the init retries; defer
   the RSS LUT lost notification until the LUT is initialized; queue
   the RSS reconfiguration while another virtchnl operation runs;
   reject ethtool RSS changes before the PF gives the VF its resources
 * commit messages of patches 1, 2, 4 (subject too), 9, 10 and 13
   clarified (partly Sashiko), others updated to match the code

Previous versions (the v7 cover letter has the v7 changelog, the v6 one
has the v2..v6 changelogs):
v7: https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com
v6: https://lore.kernel.org/netdev/20261117094913.100756-1-przemyslaw.kitszel@intel.com
v5: https://lore.kernel.org/netdev/20261110141534.95614-1-przemyslaw.kitszel@intel.com
v4: https://lore.kernel.org/netdev/20261103141646.303620-1-przemyslaw.kitszel@intel.com
v3: https://lore.kernel.org/netdev/20261015185454.6332-1-przemyslaw.kitszel@intel.com
v2: https://lore.kernel.org/netdev/20261009121433.30347-1-przemyslaw.kitszel@intel.com
v1: https://lore.kernel.org/netdev/20260508124208.11622-1-przemyslaw.kitszel@intel.com


Ahmed Zaki (1):
  iavf: use new opcodes to request more than 16 queues

Brett Creeley (2):
  ice: add VF queue ena/dis helper functions
  ice: introduce handling of virtchnl LARGE VF opcodes

Przemek Kitszel (12):
  iavf: keep RSS config across resets
  ice: prepare RSS LUT config for runtime LUT changes
  ice: add Global RSS LUT alloc and free, set LUT type in VSI ctx
  ice: rename ICE_MAX_RSS_QS_PER_VF to ICE_MAX_QS_PER_VF_VCV1
  ice: bump to 256qs for VF
  iavf: extend iavf_configure_queues() to support more queues
  iavf: temporary rename of IAVF_MAX_REQ_QUEUES to
    IAVF_MAX_REQ_QUEUES_VCV1
  iavf: increase max number of queues to 256
  devlink: add cmode to resources
  ice: represent RSS LUTs as devlink resources
  devlink: add devlink_alloc_drv()
  ice: support up to 256 VF queues

 Documentation/netlink/specs/devlink.yaml      |  10 +
 .../networking/devlink/devlink-info.rst       |   2 +
 .../networking/devlink/devlink-resource.rst   |  18 +
 Documentation/networking/devlink/ice.rst      |  83 ++
 drivers/net/ethernet/intel/ice/Makefile       |   1 +
 drivers/net/ethernet/intel/iavf/iavf.h        |  36 +-
 .../net/ethernet/intel/iavf/iavf_register.h   |   2 +
 .../net/ethernet/intel/ice/devlink/resource.h |  28 +
 drivers/net/ethernet/intel/ice/ice.h          |  11 +-
 drivers/net/ethernet/intel/ice/ice_adapter.h  |  29 +
 .../net/ethernet/intel/ice/ice_adminq_cmd.h   |   1 +
 drivers/net/ethernet/intel/ice/ice_common.h   |   1 +
 drivers/net/ethernet/intel/ice/ice_irq.h      |   2 +-
 drivers/net/ethernet/intel/ice/ice_lag.h      |   2 +-
 drivers/net/ethernet/intel/ice/ice_lib.h      |   5 +
 drivers/net/ethernet/intel/ice/ice_switch.h   |   5 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.h   |  36 +-
 .../ethernet/intel/ice/ice_vf_lib_private.h   |   1 +
 drivers/net/ethernet/intel/ice/virt/queues.h  |   3 +
 drivers/net/ethernet/intel/ice/virt/rss.h     |   1 +
 .../net/ethernet/intel/ice/virt/virtchnl.h    |   4 +
 include/linux/net/intel/virtchnl.h            | 129 ++-
 include/net/devlink.h                         |  12 +
 include/uapi/linux/devlink.h                  |   2 +
 .../net/ethernet/intel/iavf/iavf_ethtool.c    |  72 +-
 drivers/net/ethernet/intel/iavf/iavf_main.c   | 365 ++++++++-
 .../net/ethernet/intel/iavf/iavf_virtchnl.c   | 311 +++++++-
 .../net/ethernet/intel/ice/devlink/devlink.c  |   2 +
 .../net/ethernet/intel/ice/devlink/resource.c | 736 ++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_adapter.c  |  19 +-
 drivers/net/ethernet/intel/ice/ice_base.c     |  19 +-
 drivers/net/ethernet/intel/ice/ice_common.c   |   5 +-
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |  90 ++-
 drivers/net/ethernet/intel/ice/ice_idc.c      |  24 +-
 drivers/net/ethernet/intel/ice/ice_irq.c      |   6 +-
 drivers/net/ethernet/intel/ice/ice_lag.c      |  59 +-
 drivers/net/ethernet/intel/ice/ice_lib.c      | 209 ++++-
 drivers/net/ethernet/intel/ice/ice_main.c     |  58 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c    |  67 +-
 drivers/net/ethernet/intel/ice/ice_switch.c   |  52 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.c   | 157 +++-
 .../net/ethernet/intel/ice/virt/allowlist.c   |   8 +
 drivers/net/ethernet/intel/ice/virt/queues.c  | 549 +++++++++++--
 drivers/net/ethernet/intel/ice/virt/rss.c     |  54 +-
 .../net/ethernet/intel/ice/virt/virtchnl.c    |  36 +
 net/devlink/core.c                            |  24 +
 net/devlink/resource.c                        |  91 ++-
 47 files changed, 3145 insertions(+), 292 deletions(-)
 create mode 100644 drivers/net/ethernet/intel/ice/devlink/resource.h
 create mode 100644 drivers/net/ethernet/intel/ice/devlink/resource.c

-- 
2.51.1

