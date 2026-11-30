Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038622;
	b=Y/1TyQ7LD5wpUbaZkVBFNNwljyPtiHvIMoG0GZoLUxPHzagjT3ZiX4MGQLHHfTlTBCZf
	 vtKZf1y4e8o7DzIymvVRU9MJsp8rAnPCgy2xVWxQslYEdHCt/421OTRvaJY4JNPxaySgT
	 XEbmblVDafvIaIEMuLVUSYM+qYKOTql+ox+yLpBukHTz88PZWp1MqUW8g/BFVUDFEOET2
	 ZP71ERVpkslG6E7GggB2FoMaIp5cEz82+k8DtDqm440x5pvPgVMGUvhKivWXp7BXKL0fm
	 qzE42QrTmZHNtGZTU3uuw0GuZhRCeMbOJmIRrLvW9zlUsmWt9zk+hJCSceW2xk7NIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AD13hF3HerrPUEpbWDRfAeC9dX+oThE8AIlz9ACjnfM=;
	b=lsmjdR+GNNdO5hLZEZ/IhilFhCe+eWj16uHhYpMqUyLt6pR9z2celC0bDo/IxKc+ri3l
	 5UTsib6PkSGJ0UIwOExSxy7ryltld1ifjXo1x2Ah4IeCzs0AVCJJ5dkihU1wjhv5cMCgu
	 9bpwjAL0T8/cajPd3sbeSmemsYCn8DokyxHsn95CmStQUco9+VFt8ZUkcyVPtj24OOagr
	 cJhuNN8ljCxEnZ9asl5amVym7kDxvKk2zLiwfDMja+xMj0QOq1qu2xDdiZzbqsTeBrnAo
	 ntmA5keUjX+XSBu25Hwnz0VwU37miyGEPH5ubusQhfU8ovpWQ5CcLeCKjayU9FPXNYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="d9M/cJZt";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771D2606A334
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771D2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9M/cJZt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038622; x=1827574622;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AD13hF3HerrPUEpbWDRfAeC9dX+oThE8AIlz9ACjnfM=;
  b=d9M/cJZtzJDsqGcs/kO5/RmnkL/O8T+SzwnenMlFHs1jB5QrsWfXpsJj
   Wnc0gIDHVNeaEPwf2AZQTtYUKCu/l810HbG6PBzqnWGmoTl6yAHxJnMzt
   PV6tDBLM8wz80JmtcRLQtZYFgEqF5RcPaDvOp349YyQ2mlKxFztFvWxZX
   bN177W7FULnyy+mtjbBi7dBCiKPzMvDtOTpHlroccGgiAcMSAWtBJP1lw
   V9mC3TcJs9QkS55kZ+XkIinXZIVjj2LlyutTTKcz8//GC+KF8Znbh2rYb
   IT1QKn4c+81KudDAXa8O/RlB8o+hSzcqBNwAk4nprxgHLfpBn0GCJiX36
   w==;
X-CSE-ConnectionGUID: sp6VhkGrQQGeQWLwH5Q21g==
X-CSE-MsgGUID: 5gqSiXlVSm6h+5Vy0e3KWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4769610"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4769610"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:37:01 -0800
X-CSE-ConnectionGUID: A2XQ9upsR6+TmWzTrXUJsQ==
X-CSE-MsgGUID: uw7X0B1nRX63mIR1+b+Gyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14671903"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 03:36:58 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A7E03A1; Mon, 30 Nov 2026 12:36:57 +0100 (CET)
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v3 4/4] net: thunderbolt: Free partially completed skb when the link is torn down
Date: Mon, 30 Nov 2026 12:36:57 +0100
Message-ID: <20261130113657.3440005-5-mika.westerberg@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
References: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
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

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

If tbnet_tear_down() is called while there is a packet consisting of
multiple frames the net->skb may not be released in tbnet_poll() and it
will be leaked. Fix this by freeing it after NAPI has been disabled,
both in tbnet_tear_down() and in the tbnet_connected_work() error path.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index 0bf4c8137f21..0235016ebf16 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -420,6 +420,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 		tbnet_free_buffers(&net->rx_ring);
 		tbnet_free_buffers(&net->tx_ring);
 
+		dev_kfree_skb_any(net->skb);
+		net->skb = NULL;
+
 		tb_xdomain_release_in_hopid(net->xd, net->remote_transmit_path);
 		net->remote_transmit_path = 0;
 	}
@@ -726,6 +729,8 @@ static void tbnet_connected_work(struct work_struct *work)
 	tb_ring_stop(net->tx_ring.ring);
 	tbnet_free_buffers(&net->rx_ring);
 	tbnet_free_buffers(&net->tx_ring);
+	dev_kfree_skb_any(net->skb);
+	net->skb = NULL;
 	tb_xdomain_release_in_hopid(net->xd, net->remote_transmit_path);
 	tbnet_connect_failed(net);
 }
-- 
2.50.1

