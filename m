Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413620;
	b=mgBI/2qAILh7yVrY+cEeBFwAaAHX5USxK4T5KLQQHw1fPXIIjAE7PXtCCZzxvDQ7q3tN
	 hO/7Y2+5TXAJYm/hMRH84KJbdyAMBvoC9RCN73xgzYXkBTmzvKjtik3fF9/U3mTQy02l/
	 kPPvyxV/Qu7qlXfw1x7/UE846bnod1A1AmcCiM2jv+at6tAwb0jIC10wmc07qYGBK631o
	 M+uBDI74lopltyqVWi4yGz+KhPqVbobaCdosYUborzu7uPZyD3gm/MEpPQK/AIhRq+fLc
	 qO6wOoHb8pg5aKttOLJ/MwMJnwuUGaU+RySPaZLTYDa44phsBDpY4+d/Q/gipCURrzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413620;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d2K7FkKO8vnqdznDesy8jOHJxWm+6sfNSxcbqGZSJ2g=;
	b=Xd4HW04Etqh9SFdg/vusy/Jef/3t4wurITDVDprLMsPisWFznFJE3xWzZ5fTdpPQm6uw
	 x8yVEPXJ8y6Nv4du1Jb/rUhIaBtxC757xkIYjRSqE2vtBFL8CrSQWldNlNEOWBUZmu77V
	 fXrfpsTUCxeG6ApdI0E9OwrSw6rif3+9CKuEwUrgKC9UOyr3cyZ3yU7Cb/hfYlBuv/NZk
	 w1stUMnqdb27WPtGolHW0twWwm2t9jZdXXMAzx+yMKduBfDrYaEFVtrXiF9kpzUbVXWwm
	 TUQZoNy76E0j+PJrJCoXHuS4evYqJhlGpQIqJo9dubmjhjCOAsf8hIdF6UrE0e5QBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UeBnOtXA;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D513E606A6AA
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D513E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UeBnOtXA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413619; x=1827949619;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d2K7FkKO8vnqdznDesy8jOHJxWm+6sfNSxcbqGZSJ2g=;
  b=UeBnOtXAtebXYXUSCoqvDctCnCvFGfKXUWBOiM6kqRsFJye2M7zb8zDI
   J+HCup9fu6Sc+0ysK8dAhS6SfO8UQr66Q/t8w3qydaOUmj4VMfwsC6srW
   D/Dwb6MFnfPRGTpf/4nkX7I5BxOSwZqH9R0v0GE6WS83dJtNso/JgVN2o
   zHUqA8GUAD+a3fjThwjljwp5EMM52+FgjvaExIwC4BMo+D3MDhcL2u/8d
   Mw9y3rHMJUwlv1pQZuLdJ/vVblbHHEx2irDWyS5mV8SlguxGWAVj97a8d
   vQ74kApOU8BXtZZb3jpT5Q4BPC6x6m//wfeDRzJ4LAcouchaw/2Qj4Fa1
   w==;
X-CSE-ConnectionGUID: 20kKnpubQRytuXQUOiglEg==
X-CSE-MsgGUID: lxz5KBxBT6SVoviJHwoVWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5267160"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5267160"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:46:55 -0800
X-CSE-ConnectionGUID: p8dF+h+OTw6ad/dXN/Ik6A==
X-CSE-MsgGUID: 7chpzhulR1aW+/DtObBQog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5635529"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa010.jf.intel.com with ESMTP; 04 Dec 2026 11:46:54 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Emil Tantilov <emil.s.tantilov@intel.com>,
	anthony.l.nguyen@intel.com,
	oss.patchbox@gmail.com,
	tianxun.ng@bytedance.com,
	luckilystar08@gmail.com,
	richardcochran@gmail.com,
	milena.olech@intel.com,
	konstantin.ilichev@intel.com,
	Madhu Chittim <madhu.chittim@intel.com>,
	Naman Gulati <namangulati@google.com>,
	Samuel Salin <Samuel.salin@intel.com>
Subject: [PATCH net v2 6/6] idpf: release PTP before freeing vports on the init task error path
Date: Fri,  4 Dec 2026 11:46:41 -0800
Message-ID: <20261204194642.3048406-7-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
References: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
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

From: Emil Tantilov <emil.s.tantilov@intel.com>

Release PTP, which cancels the aux worker, before the unwind frees the
vports, matching the idpf_vc_core_deinit() order. Previously it was
possible for idpf_ptp_update_cached_phctime() which runs via the PTP
auxiliary worker to read a non-NULL but already freed slot, pass its NULL
check, and dereference the freed vport. This can happen on driver load,
where any vport past the first fails to initialize:

  BUG: KASAN: slab-use-after-free in idpf_ptp_update_cached_phctime+0x4ad/0x4d0 [idpf]
  Read of size 8 at addr ff11002129215050 by task ptp3/10120
  ...
  idpf_ptp_update_cached_phctime+0x4ad/0x4d0 [idpf]
  idpf_ptp_do_aux_work+0x37/0x50 [idpf]
  ptp_aux_kworker+0x64/0xd0
  kthread_worker_fn+0x289/0xa20
  ...
  Allocated by task 8820 on cpu 32 at 2113.761375s:
  idpf_init_task+0x321/0x21c0 [idpf]a
  process_one_work+0x917/0x1940
  worker_thread+0x5a5/0xfe0
  ...
  Freed by task 8820 on cpu 32 at 2113.809014s:
  idpf_vport_dealloc+0x8cf/0x16b0 [idpf]
  idpf_init_task+0x245/0x21c0 [idpf]
  process_one_work+0x917/0x1940
  worker_thread+0x5a5/0xfe0

The aux worker is armed in idpf_vc_core_init() before idpf_init_task() is
queued, so it is live throughout a failing init, leading to the scenario
above.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
Signed-off-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reported-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
Reviewed-by: Naman Gulati <namangulati@google.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index 38cb91beacd0..bf59d63bb7ec 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1769,6 +1769,8 @@ void idpf_init_task(struct work_struct *work)
 	return;
 
 unwind_vports:
+	idpf_ptp_release(adapter);
+
 	if (default_vport) {
 		for (index = 0; index < adapter->max_vports; index++) {
 			if (adapter->vports[index])
@@ -1782,7 +1784,6 @@ void idpf_init_task(struct work_struct *work)
 		cancel_delayed_work_sync(&adapter->serv_task);
 		cancel_delayed_work_sync(&adapter->mbx_task);
 	}
-	idpf_ptp_release(adapter);
 
 	clear_bit(IDPF_HR_RESET_IN_PROG, adapter->flags);
 }
-- 
2.47.1

