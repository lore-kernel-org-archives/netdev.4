Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010082;
	b=WR2AeBFGfphsZ+T0lpcTmhd4CTrst9uFqhlUVqEQAxmaQ8rnOYCANgINErGOQjkp1wF+
	 Xyu+FtRDQzE0opQYYAdjROa1uX0hCaOybyHYm+sl/mqLLUpz7agEJHNR1hKw50XbXC1wD
	 8o+Xv5vLv4hLfzRSOKnV6phi4T+K4sxfGvomG7eN8QZ38ll5+YuJj7gIYea1kZOAl+wuK
	 ZEw4Zsc0tPdibYNTGg0BGPIyp9aILVfXj1/On8veM7uBxSE/lsW7y/7jaoEaAge2DvS+a
	 +P/LadO84c0iV3R3OWSMxzvb6rO5t0oI0c5zNHk4OA8z8Iwguc2TrelDOS3Np3/GMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010082;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=u4BuZTp9PWmlUD3dO39CPQerUyHF/WVhBN0vIaV8Ilk=;
	b=aPRnv83+rCbAiTdPb9AIfgraQDtYfbuxcqZgYTV4OFL0nDupcNWwgJbWNrfx6dDR3HjX
	 ah8zKvnes49JXOruebyWfNDTqczrBfugf/VB+R1s/NXBGG7HZcevu+ebG29yUqab63q1H
	 1Eb6IkKxyn+NxMpReXTgHC34a3OG46NEn89SC4xipvVKM8KX3XQFrYejsGA/zSTBBDvYc
	 Pd1AHJeAxes1IPP3F9OAxbor3uoHeIa5oN5y6f0P9iZRUByIh9OWBBZyg2PNUXI/SydEc
	 irm1MPZsWfOOtljUtesgpZDCobx3EaKbZNcRpwGXta59D8dH6LGpWxrxdSOP56zHfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=puFU+uSj;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DE5606A33E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DE5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=puFU+uSj
X-UUID: e43dab1aec6f11f1a7aecdb2598be72c-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=u4BuZTp9PWmlUD3dO39CPQerUyHF/WVhBN0vIaV8Ilk=;
	b=puFU+uSjGNQi+yj/3i3n2oB5Fg+RASHCWdaqo3d5BwpOzmQBfk0C0xSa0z90oKS6d7ML/vcdNAUVzhyZhis8zGFVPkreyeAzHR6vanSBQFfsHmSBx/Sne+LwOb++9BRr/g6DXf8uMGUYSc8vsuP+3+HXUwXmsYt0kxRcgo0hlBE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:81b1f7e1-8540-499f-ad7f-7b0844d311ab,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:6442a922-c03a-4fba-9390-ce36e671f80b,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e43dab1aec6f11f1a7aecdb2598be72c-20261130
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <faliang.wang@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1709909469; Mon, 30 Nov 2026 11:41:13 +0800
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:41:10 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs13n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 11:41:10 +0800
From: Faliang Wang <faliang.wang@airoha.com>
To: <netdev@vger.kernel.org>
CC: <lorenzo@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Faliang Wang <faliang.wang@airoha.com>
Subject: [PATCH net 0/2] net: airoha: fix NPU mailbox and WLAN initialization
Date: Mon, 30 Nov 2026 11:41:04 +0800
Message-ID: <20261130034106.869059-1-faliang.wang@airoha.com>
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
Content-Type: text/plain

During automated reboot testing, NPU mailbox communication can fail
intermittently and prevent Wi-Fi from coming up.

This series contains two changes:

Write the function information to CTRL(3) before updating the message
counter in CTRL(2). This ensures that the function information is
written before the NPU is notified of a new message.

Retry WLAN initialization commands up to three total attempts, with
a 10-11 ms sleep between failed attempts. Apply the same retry handling
to the optional BA memory-region initialization command.

Faliang Wang (2):
  net: airoha: fix NPU mailbox notification ordering
  net: airoha: retry WLAN initialization commands

 drivers/net/ethernet/airoha/airoha_npu.c | 45 +++++++++++++++++-------
 1 file changed, 33 insertions(+), 12 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.43.0

