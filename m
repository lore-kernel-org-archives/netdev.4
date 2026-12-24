Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117339;
	b=KdwexoqmmqvRJ3CFY+N6sJ4p0B4lgDEQ/fBeRXqXoIQ42xZN+h1NCUVlvDhN/Iqwwd2p
	 zCmNwOt7fgAWC/C+0foP26DMUNMP1t/zjWN1iqXTN4fly3aZmiZ/HUyNS6BBVvKrgDZCB
	 YDs7+6sis2E18OzOE81MeU05GYj5vnDYaJ9624KxCkvOYPFmcw9TD7l07un/QS3Kute0Y
	 g7BHrr6ha4TzdgmMwAzJaC0KHT8gpt1/rD+tomMusgcybZp3kZrMJUgJUuUS1GFCSxeF5
	 xXDHLOWvJ+YFzrSVXzEm90XUrBtQh+c42JAYnQZkuEAx79yCkbwg/Wdfx9aoRUGkNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117339;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kD0gL63DIO3wS337h1B5jpJYbx5fu/8Ha/pUMClXefI=;
	b=c0zUdXwNIr/Rysm8JbBpIYlUW/XNCbOlVLJkFjuWIQsMFqS/YKSWCO8eIAXDk6ih+OIc
	 1FeIOnuliRwjjoKGz2PWdx42IGCQzfsZ/fIYWaVlyX+XKIAjPeEAx5K12aTjLkbYg602D
	 YXZZimPdBT/Df59nQRUjJv8iL/3pf9Gf8lEvw0KUHx4f2Lm+S/+JkndEChQQc1INn0W6V
	 vbsw/FhcBn6C3tNXTmXvsBX6iuxIRmSCFggwe6p0KroTS1NVxYMLcZJpcQBivIiVx8/TZ
	 wKVcxhTolJxsDSjqhpolEtDGlXGi0fwDSi3qPUFMVwhfJoog/9LNASaMr/ktQCiMpig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AJLvAIPh;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9B9606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AJLvAIPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kD
	0gL63DIO3wS337h1B5jpJYbx5fu/8Ha/pUMClXefI=; b=AJLvAIPhAMMW0d1p2i
	5FIFcdmpOPXA/FlDRuh8nTDyE7yBmOxuiuLSp3mHK4w6TJQ/M+aCSCKFGRLEbCVO
	/NpaKJzJN3rrq/KI34NtTjbAIy99+UuqYeMsc4LdovXFGb6uFPvhbpHiH7bFy+Yj
	tn+05Cn2CJiAQyyqohOOmQpXw=
Received: from colol4bi5.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHC5WtFy1rkZ2hNg--.26293S2;
	Thu, 24 Dec 2026 21:01:35 +0800 (CST)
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
Subject: [PATCH net v1] i40e: Take mac_filter_hash_lock in debugfs vsi dump
Date: Thu, 24 Dec 2026 21:01:32 +0800
Message-ID: <20261224130132.1681505-1-18983559317@163.com>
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
X-CM-TRANSID:QCgvCgAHC5WtFy1rkZ2hNg--.26293S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF45uF15XF4UGF45Xw4kCrg_yoW8Cr4xpa
	n8Wa45Wr1DXF18W3yqqa1UWF95CwnYga4Uua4fG3s8CFn8tF1ruayrKrW5ua4kArWkJrsF
	qF4UAwn8Crs8Jw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pim9aDUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC-A8X+mstF69oXAAA3U

i40e_sync_vsi_filters() unlinks the MAC/VLAN filters to be removed from
vsi->mac_filter_hash under mac_filter_hash_lock, chains them on a private
list, and frees them after dropping the lock, once the AQ deletion has
been issued.  i40e_dbg_dump_vsi_seid() walks the same hash with a plain
hash_for_each() and no lock, so a "dump vsi" issued while filters are
being removed can follow ->hlist.next into the private list and read
filters that have already been freed.

Take mac_filter_hash_lock around the walk, as every other reader of the
hash does.

Fixes: 278e7d0b9d68 ("i40e: store MAC/VLAN filters in a hash with the MAC Address as key")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/ethernet/intel/i40e/i40e_debugfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
index 0b52509cb14c..e3970a04bcd4 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
@@ -92,12 +92,15 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
 		dev_info(&pf->pdev->dev, "    MAC address: %pM Port MAC: %pM\n",
 			 pf->hw.mac.addr,
 			 pf->hw.mac.port_addr);
+
+	spin_lock_bh(&vsi->mac_filter_hash_lock);
 	hash_for_each(vsi->mac_filter_hash, bkt, f, hlist) {
 		dev_info(&pf->pdev->dev,
 			 "    mac_filter_hash: %pM vid=%d, state %s\n",
 			 f->macaddr, f->vlan,
 			 i40e_filter_state_string[f->state]);
 	}
+	spin_unlock_bh(&vsi->mac_filter_hash_lock);
 	dev_info(&pf->pdev->dev, "    active_filters %u, promisc_threshold %u, overflow promisc %s\n",
 		 vsi->active_filters, vsi->promisc_threshold,
 		 (test_bit(__I40E_VSI_OVERFLOW_PROMISC, vsi->state) ?
-- 
2.43.0

