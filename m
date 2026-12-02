Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193258;
	b=ZZCwmArBWqReF8EyCaEWy3rEn3QYcMWJrrH+TDnmj/Q9o10io2oQUadOa3veCXikYx8d
	 mXdsYNnn4eHXs30k9GKGmPnRmcVX2fG+5SvUaQR+G7zNrZhekfKPWFgAyzsHalgtLQLV7
	 f098DHu2g3+344kf6Vtiomuuulk6NPITgCdIEEMhkTgo7NASsNihgJpvx+2uVJRynBlaG
	 xmCDsU15vpJnsisaK65k8uRHWDMe75GCmEEnp9qLNj5wGGxMpcTYZMhAtVwTpuVKpnuxh
	 hGpTNudpODTEFqVqEiudc9qpJu98MB/HzKKPos1vk321clgsYFgm+OONqZ7D7kWNK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193258;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=W81H+TE49/3IgkadsaNJ+lmJwBEtLVh0c4H0G361Jws=;
	b=4EpHLRYIV3yv19FaK975wGUqitPz8oeT4zNsA604f1lQ4ujdjo/m2Mf2IegFX5u1lG69
	 Q9uaM9gO7gHZyQmQ5D1sY4WBVkrpXDlgmxbMBg+ukOILQXdX2jPZFrIwCshHns3x9Foz0
	 3AAUmV03R7X97hUwOkWdlgS8b7ZIMl0yImrO3RoFGjTkuDNp1Bqkm/UeOYoWBhRHoJUip
	 T311By0euqG60MBEntI6GUqX6uRXgQgPSiNJxkk8fEFlDJrcb5qibptPQ92cpNei38UkT
	 Odo9NkxTxCbtvUPMRhF3ZNkaDdR1hkMPnPOu7yOorMtoIFLftR6SWq6WpOVBtGNt96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="yW5vl/oT";
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346D4606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yW5vl/oT
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=W81H+TE49/3IgkadsaNJ+lmJwBEtLVh0c4H0G361Jws=;
	b=yW5vl/oTVhbdB2KKqlncFTAGw5qeV3RSnElOFCOCXZFrxLbWHI2/4MIjb7ihKV2elYJVDIPuU
	wV2JpJRxx6ms62GLtkeVPFR55E188TH/Hf38amLrkr6GvZNlm6C125dC3u36HoX4SuJLhUxzD1O
	FYYfcdamqVKDH7wD8DrzfDQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jfScy6hVFz12Ldh;
	Wed,  2 Dec 2026 14:33:22 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 1EB804056E;
	Wed,  2 Dec 2026 14:34:07 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 14:34:06 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <cai.huoqing@linux.dev>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<netdev@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH net-next] net: hinic: Zero-initialise the VLAN filter request
Date: Wed, 2 Dec 2026 14:34:08 +0800
Message-ID: <20261202063408.3593368-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

struct hinic_vlan_filter is filled in only in part: func_idx and enable
are set, while status, version and both reserved arrays keep whatever the
stack held.  The whole structure is passed to the device as buf_in, so
those bytes are sent to firmware.

Initialise it to zero.  Requesting a VLAN filter change is rare, so the
cost is irrelevant, and it keeps reserved fields from carrying garbage
across the management channel.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/net/ethernet/huawei/hinic/hinic_port.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index ad271d7aa52b..dda545aba1c7 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -452,7 +452,7 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 	struct hinic_hwdev *hwdev = nic_dev->hwdev;
 	struct hinic_hwif *hwif = hwdev->hwif;
 	struct pci_dev *pdev = hwif->pdev;
-	struct hinic_vlan_filter vlan_filter;
+	struct hinic_vlan_filter vlan_filter = {0};
 	u16 out_size = sizeof(vlan_filter);
 	int err;
 
-- 
2.34.1

