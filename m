Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413615;
	b=ho0iCb02luRcps1lbcYUNa/x6jEnqw9k4IGCVqBZ9UoLPLS1tgFGZyegxAZlYuEhOjb7
	 oMP7aXjxbycTUX28fyWUh/ysKDkpNWcuibAFajxvzm6x+PZF/8tEYlGQJuvsJXfVSc0/Y
	 O6mwqA9BeYgEZLafF+XfcNZRZgrs3ZbAePQw+qBSzhOzwa8bdXqfaS87CuiJSoDI02g7D
	 +3paUgbRQLGQ21ceHOX/XX+2iuW4n+VVi02SNh4eZAmGmjRbk77GKa7Jrdkt6U0IW4z3/
	 mcVGxHWCxYHSG39D+NfvwoJ02YhWhzw2+HVuFrDvp/jbvbbeLvAARWtmGuD0XieFfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413615;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QAHcLA3ZamlEuLY5qeYNHPb/YVbjFpE8QoN3oZxH6M8=;
	b=QGcb6Umgzw81KFF3vMARhOooC72vcmTCd5VPUaIHUxuGEofjneXePQUanFuFCP9k440S
	 JywwwqWExZ6HZydnkIlRrqv3SbpyjDQpN75YxY1+i3z1svOqm9hHTwnKasYsvWCkxJiVI
	 HYwdk63qCaKiJuua7FBjp5I6CXqVSbP54lnxKvdo9IfWa7MAHZUmFbBU9TNxQN69GSXdy
	 Nhgt8ygR2O898+QKaO+qZ1pNh9IVhton6dFsFxI20aLCrLNRswVJwCSV2npSXqITCAunm
	 Aekjvwf8JqZBrrTKRMii+0anl2Cal2eFIa1wp1FFOe6W0+3LAhUQi9kJFFQUF2DHjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dZwJWsE9;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627CF606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dZwJWsE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413615; x=1827949615;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QAHcLA3ZamlEuLY5qeYNHPb/YVbjFpE8QoN3oZxH6M8=;
  b=dZwJWsE9TAq6zjchh1CECjOmK7Di7y2hbmk4nEaUsbS5TVG0wAmVIplC
   w3Wazrj6xnWfIg+pfVBo3coK6mkMggsPame7tWKUcSZE48GDnSuzhJFUa
   wR8z+SbjMlz/Sf2bhHHx+r5Hx07Gcosqtr6cxTWvSSYfjZkiLOlnSQwHX
   +p2XMWwkOK1bPHpl6lJjMJef3NrtEkNK+/fSzxE9rmBftHO2vclVbAhRF
   JbXLzSvgpY0CFb7sQDrFId9zv98QG1/KbPQtc7euOO3NDctyoW5kA5UcB
   oTD/jvHBqljerZEmLA1b9vj8pAS4c6HZnuzOXa2ghKiA4BQg0bcm77D0n
   Q==;
X-CSE-ConnectionGUID: ArUlRXUjTeam3esaMXCvxw==
X-CSE-MsgGUID: kBJs9XD1RdeLN1UVvNxHFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5267118"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5267118"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:46:54 -0800
X-CSE-ConnectionGUID: lpT+xaLoScmH/R7UFWC5iw==
X-CSE-MsgGUID: YJ5aRvstT82+y0isO4fZeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5635511"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa010.jf.intel.com with ESMTP; 04 Dec 2026 11:46:53 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Yuho Choi <oss.patchbox@gmail.com>,
	anthony.l.nguyen@intel.com,
	tianxun.ng@bytedance.com,
	luckilystar08@gmail.com,
	emil.s.tantilov@intel.com,
	richardcochran@gmail.com,
	milena.olech@intel.com,
	konstantin.ilichev@intel.com,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>
Subject: [PATCH net v2 1/6] idpf: Fix vport IRQ name leak on request failure
Date: Fri,  4 Dec 2026 11:46:36 -0800
Message-ID: <20261204194642.3048406-2-anthony.l.nguyen@intel.com>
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

From: Yuho Choi <oss.patchbox@gmail.com>

idpf_vport_intr_req_irq() allocates a name for each vector IRQ before
calling request_irq(). On success, the name is released later through
kfree(free_irq()), but when request_irq() fails, the error path only
unwinds the previous vectors and the name for the failed one is leaked.

Free the allocated name on the request_irq() failure path, as done for
the mailbox IRQ in commit 9bff30482c10 ("idpf: Fix mailbox IRQ name leak
on request failure"). While at it, fail with -ENOMEM when the name
cannot be allocated instead of requesting the IRQ without a name.

Fixes: d4d558718266 ("idpf: initialize interrupts and enable vport")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index b346187bbf30..281b96daa5c1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -4132,12 +4132,17 @@ static int idpf_vport_intr_req_irq(struct idpf_vport *vport,
 
 		name = kasprintf(GFP_KERNEL, "%s-%s-%s-%d", drv_name, if_name,
 				 vec_name, vector);
+		if (!name) {
+			err = -ENOMEM;
+			goto free_q_irqs;
+		}
 
 		err = request_irq(irq_num, idpf_vport_intr_clean_queues, 0,
 				  name, q_vector);
 		if (err) {
 			netdev_err(vport->netdev,
 				   "Request_irq failed, error: %d\n", err);
+			kfree(name);
 			goto free_q_irqs;
 		}
 
-- 
2.47.1

