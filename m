Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901271;
	b=YHobV7YvX1xsJmXiCdse7VZtmmP/F4t4JbvlOeEOJ0pu97cFWMLPemujPCNboHKEe3w5
	 KnfYADnbYmLkGBcEXDDmjqscLzKd+iZxNa8GW3qYDlt6oxH/XH1oVvgvbZ8+XIQ+tvSP0
	 fzmHHw6T5Z0W7vY52n7x/oV93xF9AAgdeXsELLSD5ffYplgqd2QaEpG2H7wskvULkQDFA
	 eDeqmqvDPqHZq6YUu6NPQVW1mXxFOepSRm/Qx6nWgdzwbwwkpETEh1nVjz/ceknYSjpOB
	 frNBTOe02ICiIkj3X6A0n5LLRcgV1zXwMoLzLL+J7zVT4C1Y5CgJJ3QVuelnSzOEXpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901271;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0V6Hi25VoOm4wNW1l7iyEM3h3SPdAu/kHe3gBJQ1WTQ=;
	b=kJGkCdC16UXitRm+1xKEblrx7ToYGFBE2SmJ7xDmhXAOrHLbOfpL4/AY0FQtXp/jefBu
	 hVqMiAhB4gatcm8w3L39dDRfmFWegmgcPLKbrXMmcpMMm+oUJkx69ZHy7XhDPqwsfMLYA
	 pN54zgH+6sG5R7FQz9PwPvRbPbDM3e+Zw/JKbEuw71qTVzQvMo3h2N0H5QDrGflr9SKaW
	 FwaLMKzkTmZUn4ze5jphA0j/O5YMYJ58Lm/c+pEs68Zh5W0yNzXpjwRSyCQv1zZcSyYob
	 VtDmvD/YZ5Faf3AAOuToRtFazYbpnfxHl6H2Z2aq17gyCgjppls8DC5Ie+dWFvgKBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YoVK86TK;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2929E606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2929E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YoVK86TK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901272; x=1828437272;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0V6Hi25VoOm4wNW1l7iyEM3h3SPdAu/kHe3gBJQ1WTQ=;
  b=YoVK86TKXi5efU4VDEh8kzfybrAwK++8/pt/85kFEynJfMdsdalKdqXM
   7P5c72bh7fgDaroTaLr7SH/NVlyEDFhyNbLAxljHjZuDjJpAgnXAwV9Zy
   dUD8pHpvTnr+XGvHc5hofNqu5t+I0CXLB7OcsFj1FbybSm1as65dSO50B
   BZIZIIUj03+hY/bQwfWIMZGytR7JtyZmKVebiOQhDxQBo+wCzwPFBAaMl
   y7zVDTmoTtYQuyQXq5n/q+eG1y6MkzlHsbL4imTxLpBNIaYEFpqfC6AqT
   +gTPtH/cmJ9ytswKm03e0FVqKKkGyD4ADFSQZ9TpBGtZB0rgFiylULDtm
   Q==;
X-CSE-ConnectionGUID: 5vocbPYsTKOKRXza8yRIGw==
X-CSE-MsgGUID: v+qqE5kzQLW3oYWH1i0VqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795514"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795514"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:14:31 -0800
X-CSE-ConnectionGUID: yQWcVIKiRCS0t4UTJlZ+Ow==
X-CSE-MsgGUID: 7I0ZJ/f9SAWLaF1UuWWpgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360487"
Received: from enterprise.igk.intel.com ([10.102.20.175])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:29 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
Subject: [PATCH iwl-net 0/2] ice, i40e: fix info leaks of uninitialized stack memory to VFs
Date: Thu, 10 Dec 2026 12:14:08 +0100
Message-ID: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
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

Both ice and i40e build struct virtchnl_pf_event on the stack and send the
whole structure to VFs over the mailbox without fully initializing it,
disclosing uninitialized PF kernel stack memory to (possibly untrusted)
VFs:

- On reset notification (ice_notify_vf_reset(), ice_vc_notify_reset(),
  i40e_vc_notify_reset(), i40e_vc_notify_vf_reset()) only the event and
  severity fields are set, leaking the 8-byte event_data union.
- On link state notification in i40e (i40e_vc_notify_vf_link_state(),
  i40e_ndo_set_vf_link_state()) only link_speed and link_status are set,
  leaking the trailing pad bytes of link_event/link_event_adv.

Fix it by zero-initializing the structure in all affected places.
The ice link state path already zero-initializes the structure and is
not affected.

Martyna Szapar-Mudlaw (2):
  ice: fix info leak of uninitialized stack memory to VFs on reset
  i40e: fix info leak of uninitialized stack memory to VFs

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 8 ++++----
 drivers/net/ethernet/intel/ice/ice_vf_lib.c        | 2 +-
 drivers/net/ethernet/intel/ice/virt/virtchnl.c     | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

-- 
2.47.0

