Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901277;
	b=C7jEpu0Mpd387LjFMXj3TIq9bvcWB8rOe1r3QHlswI1i5Oz2AoZ5x+XwNccnM1Z/hTtf
	 ToIpRtTZbWvOV48z3tMbbBOAjSJHEiE2m1+OKwOuiqg5qSrAgMIRstxp/KDvuD3hfWNA7
	 x+aaGvmiPFLN6lhr9mBPk/FvbNosWrXg9E6rmk5IdyfJWddu1c215m/G2PD9XmYqFRt3B
	 mZwkg7uWxilhmCscXggWtEVu+8z41dt0h5n8ZINPxn8riwzT9nSVSnmSw2/xFDrnVDCc7
	 A9OSyVa1iFCgzUaX+HFi5M0v0i4dH5S4CEN7uR/+pavWOnNrLfDCU3VaULg7N1aCn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901277;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LY9225/1XfUj9um8D6gKTeRLLyinpRVaXDiLVZhpv4U=;
	b=KXZdvZeFPNhmuPxhhr53LHNVchVQAv0KGxDiOXutMxcMw6FIUrR/HubpshIqzswmOsu6
	 bvkY/zxxmKG446osFObQ9lxOdWc77UYqbS7liFX2opiSio0QSlMQ28zDyyrfqLlzlH1hA
	 QJg9tXuIoV+kAGh3fZodMq9m9usoEIqR5fLwkcgANXjnAjgVXqPxdXlRrpSXfpO/OjyfO
	 nseXqAjZu1fcYUllMxhhpHHUkmQyfpSEc5zTb5GONh3bZoqRr41c8Jll5pmzxKJKxqye/
	 Az4a6u/9T625FmhoMQ27UA1JxhcU++oh6lm/IDGOGqV+012o92hCHRmvRgteQIthPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Od7msDRV;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02366606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02366606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Od7msDRV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901277; x=1828437277;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LY9225/1XfUj9um8D6gKTeRLLyinpRVaXDiLVZhpv4U=;
  b=Od7msDRVhQXX+3Q9cBP5F8u+QLig96Ufq7cqAGWPfCIuI5p4b2gztV32
   Bx2cPl0vPaHz2QU2ZZqRGOhU4AT23CpXIVjnLiMrLtWHBV149P9XDv3CA
   7gfPP5skjZ7HYB488DO/m7q5JfiIoFqeFzAC0H7cHIU7I6c003c7PKbP2
   IVLuHd0Fba7T2xqw4tEvTXkpUGVepNM1sdmc3SKu/d2vayRuPwfNhsNiE
   AnpQtECqdeuHKqJO/bv07WKxaPWP0d+VUEUhS4v+tA+VpqegrRL/YEO/E
   WZ2JZtqLUzVUemzWVrHwJovra9cYt1iADlLBZBFhlKkBjOUDo3GHDwUxs
   A==;
X-CSE-ConnectionGUID: JioO7qYpRw+DKmBVJ2jZjg==
X-CSE-MsgGUID: wJMJahPPTomfESmdCzlG9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795526"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795526"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:14:37 -0800
X-CSE-ConnectionGUID: OmVFixYPS+uxN3jiQxIzuw==
X-CSE-MsgGUID: jGrdhG+OTxGXhc//1oMFhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360514"
Received: from enterprise.igk.intel.com ([10.102.20.175])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:35 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-net 2/2] i40e: fix info leak of uninitialized stack memory to VFs
Date: Thu, 10 Dec 2026 12:14:10 +0100
Message-ID: <20261210111410.213138-3-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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

Several places build a struct virtchnl_pf_event on the stack and send the
whole structure to the VF(s) over the mailbox without fully initializing
it:

- i40e_vc_notify_reset() and i40e_vc_notify_vf_reset() only set the
  event and severity fields, leaving the 8-byte event_data union
  uninitialized.
- i40e_vc_notify_vf_link_state() and i40e_ndo_set_vf_link_state() fill
  only link_speed and link_status, leaving the trailing pad bytes of
  link_event/link_event_adv uninitialized.

As a result, uninitialized PF kernel stack memory is disclosed to the
(possibly untrusted) VFs.

Zero-initialize the structure in all these places so no stale stack data
reaches the VFs.

Fixes: 5c3c48ac6bf5 ("i40e: implement virtual device interface")
Fixes: 588aefa081cb ("i40e: support VF link state ndo")
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
---
 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index da1f1a9c4124..708933cde711 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -109,7 +109,7 @@ static void i40e_set_vf_link_state(struct i40e_vf *vf,
  **/
 static void i40e_vc_notify_vf_link_state(struct i40e_vf *vf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	struct i40e_pf *pf = vf->pf;
 	struct i40e_hw *hw = &pf->hw;
 	struct i40e_link_status *ls = &pf->hw.phy.link_info;
@@ -146,7 +146,7 @@ void i40e_vc_notify_link_state(struct i40e_pf *pf)
  **/
 void i40e_vc_notify_reset(struct i40e_pf *pf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	pfe.event = VIRTCHNL_EVENT_RESET_IMPENDING;
 	pfe.severity = PF_EVENT_SEVERITY_CERTAIN_DOOM;
@@ -188,7 +188,7 @@ void i40e_restore_all_vfs_msi_state(struct pci_dev *pdev)
  **/
 void i40e_vc_notify_vf_reset(struct i40e_vf *vf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	int abs_vf_id;
 
 	/* validate the request */
@@ -4800,7 +4800,7 @@ int i40e_ndo_set_vf_link_state(struct net_device *netdev, int vf_id, int link)
 	struct i40e_netdev_priv *np = netdev_priv(netdev);
 	struct i40e_pf *pf = np->vsi->back;
 	struct i40e_link_status *ls = &pf->hw.phy.link_info;
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	struct i40e_hw *hw = &pf->hw;
 	struct i40e_vsi *vsi;
 	unsigned long q_map;
-- 
2.47.0

