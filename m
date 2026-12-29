Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528961;
	b=xQ03UdbNVHMWozRfCwCt6Cd0Z5esTSDEl+eAIf1rvnY9oQDqkp+ay0NLjiiHLscLNYvU
	 uMnWcUIYxp9RUdTJJl5HapAjsT2xsMQ+qUO1ivvMtgR1/k0QQay5jf898VVfOhSScKTGi
	 qZSLO1FQcpMDs5FLdtySWvXvL0MHimBScMB21S1CZt73GIOYuTdmzn3Ar5nChQWaqZN/N
	 yhzJGGQGSTc52ZfBAUnD3iMn4e2OqiRgjrHk8VTsAakcbmWE+qz+agDOPnKFYpD7fsJmc
	 UOVOZCl/ipz0vaLALQFnPOR9oaazj7646/f9IukrceHKD+QuGqZApa6sV1AXYdRFRBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528961;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wJfFQB9MwjXY2BDniUlgq2IH257+IH3dN9NxPAxdeXU=;
	b=IS/iWe+1oa3ZZENE6S2H6JjYUg2LUZIe6mw9HYlnkoRqxxnKpxIlPLXVTa800i3goeo1
	 9Bzva4AvxL3DswQe4TL8rM0CiywSeMo1vsxceBvVDuawXT1S8oww/IfwUGQ5hHFJmmqve
	 e36Jo+xVs74vmkxF5VrjM5q5mAgfvbP96XRARGlyxTZx7bvMqDN+XXyAWsfA1AEae9czz
	 T+PjoffVhy55/37bzck6zpZBDoux1P5g4NOGcMhPvebgf1undrymCY04SqgUWtHLuLB2u
	 eFrjWTC97rvBBEnjd0x3tgpoghQKXvKVyuJMNBcT/jpcRlV6WlucBeQapslcmplOVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ew4SHx0I;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0958B606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0958B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ew4SHx0I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wJ
	fFQB9MwjXY2BDniUlgq2IH257+IH3dN9NxPAxdeXU=; b=ew4SHx0IMU6L0T3LkH
	Oe8P/uQrCkbG5TdCje0rQc65+YLiosVIUEN4C34qm9HqaxTkaU9mbGnjF+rQZQMk
	jGETOKw9ekgXpBJmqT97kZN756xYBCyAayigxAwpIly5eIZ2PXDAS6uE6C+3G7aP
	ipAo8GXSGv3OHGcXqqaVa6wEw=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD399+ZXzNrGcUuTQ--.1729S2;
	Tue, 29 Dec 2026 15:22:01 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net v2] i40e: Take mac_filter_hash_lock in debugfs vsi dump
Date: Tue, 29 Dec 2026 15:21:59 +0800
Message-ID: <20261229072159.387078-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD399+ZXzNrGcUuTQ--.1729S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF4rGFW3WrykGF17JryxZrb_yoW5CFWxpa
	15Way5Zr4kXFn7W3yDJa17WF1rGwnYgFW7u3W3G34v9Fn8tF1093WrKry5CFykArWkJrsI
	qF1qgws8Cw4DArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pimsU_UUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC3xqliWszX5pEjQAA39

i40e_sync_vsi_filters() unlinks the MAC/VLAN filters to be removed from
vsi->mac_filter_hash under mac_filter_hash_lock, chains them on a private
list, and frees them after dropping the lock. i40e_dbg_dump_vsi_seid()
walks the same hash with a plain hash_for_each() and no lock, so a
"dump vsi <seid>" issued while filters are being removed can follow
->hlist.next into the private list and read filters that have already
been freed.

In addition, i40e_dbg_dump_vsi_seid() looks up and accesses the VSI
without holding pf->switch_mutex, which allows a concurrent
i40e_vsi_release() -> i40e_vsi_clear() to free the VSI while the dump
is running or acquiring vsi->mac_filter_hash_lock.

Hold pf->switch_mutex across i40e_dbg_dump_vsi_seid() to prevent the VSI
from being released concurrently, and take vsi->mac_filter_hash_lock
around the hash walk and vsi->active_filters readout.

Fixes: 216590355cb0 ("i40e: Lock for VSI's MAC filter list")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
v2:
- Hold pf->switch_mutex in i40e_dbg_dump_vsi_seid() to serialize against
  concurrent VSI release.
- Extend mac_filter_hash_lock to also cover reading vsi->active_filters.
- Fix Fixes tag to 216590355cb0 ("i40e: Lock for VSI's MAC filter list").
- Correct commit message wording ("dump vsi <seid>", filter free timing,
  and remove the inaccurate claim about all other readers).

 drivers/net/ethernet/intel/i40e/i40e_debugfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
index 0b52509cb14c..9a0467b89461 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
@@ -62,10 +62,12 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
 	struct i40e_vsi *vsi;
 	int i, bkt;
 
+	mutex_lock(&pf->switch_mutex);
 	vsi = i40e_dbg_find_vsi(pf, seid);
 	if (!vsi) {
 		dev_info(&pf->pdev->dev,
 			 "dump %d: seid not found\n", seid);
+		mutex_unlock(&pf->switch_mutex);
 		return;
 	}
 	dev_info(&pf->pdev->dev, "vsi seid %d\n", seid);
@@ -92,6 +94,8 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
 		dev_info(&pf->pdev->dev, "    MAC address: %pM Port MAC: %pM\n",
 			 pf->hw.mac.addr,
 			 pf->hw.mac.port_addr);
+
+	spin_lock_bh(&vsi->mac_filter_hash_lock);
 	hash_for_each(vsi->mac_filter_hash, bkt, f, hlist) {
 		dev_info(&pf->pdev->dev,
 			 "    mac_filter_hash: %pM vid=%d, state %s\n",
@@ -102,7 +106,9 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
 		 vsi->active_filters, vsi->promisc_threshold,
 		 (test_bit(__I40E_VSI_OVERFLOW_PROMISC, vsi->state) ?
 		  "ON" : "OFF"));
+	spin_unlock_bh(&vsi->mac_filter_hash_lock);
 	nstat = i40e_get_vsi_stats_struct(vsi);
+	mutex_unlock(&pf->switch_mutex);
 	dev_info(&pf->pdev->dev,
 		 "    net_stats: rx_packets = %lu, rx_bytes = %lu, rx_errors = %lu, rx_dropped = %lu\n",
 		 (unsigned long int)nstat->rx_packets,
-- 
2.43.0

