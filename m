Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010083;
	b=yxzrr4JsLW8usnMx+uvRNzyW7ShWaTJh4iAH7tz2hFTjeTk4D/TNUiJIll3XI5LQZADZ
	 djPfbhLm4qq8RDykzQzchwtkFWpbfG4Vf03G72ICGr4hp7iuTP/1qN+tCnKYAQj2KHItk
	 5jAMHhu+b1XN85t3j1Hr7nnoBV1Wk5q6H1xWg20Yoekqlc1DkTd83UNPRBoOVWaPsUEmb
	 tRgd/IEupPYVWyhq7CXoIWd/xZtrXqUR99Pl8AhACz3K0NST68c4OlZOdImBBzPrvayXM
	 reHfqeZHr3lVQx68NXl4fsx0XflW2hn96SfZgsB7bh3yhKktpiLV3j/re/hFgrESA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010083;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=XlqA2FE88XBJAYNgEjHku7BRf7TOXwXBFP0OaM1XlGQ=;
	b=QIcKK7TfbS3bnyGl/t58judePThn6eNjvezYlb6koRgXlJY9XjKAbXy6Jj6BnY8/9474
	 Eipxpa2YJwhXb7xgtE07IZShETvynLNE2Q/B+Fw84jQmBuR6WUzVJWTC4T+ko5zjWPAVA
	 9FThhV7i6w/t+zViaNo28iwLHfzr/Au222pY7EoZ9fWS95tpgdMLvuHiFspQfFlLDLg2j
	 qvs2+P8YKB5CExNfYSS8WoXADIkJSUleo2rIVZkOUyN5S3gA6VjKpQQU2ttrVU9yaDqwJ
	 UUqV6YfqGZ1/CngA/7mAcxFir1TRDuFf2n0O1FnO6g1d9gssoPSqFgs5hqcHt4dFmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=dxxjyb9Z;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C014A606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C014A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=dxxjyb9Z
X-UUID: e5ab557eec6f11f1a7aecdb2598be72c-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=XlqA2FE88XBJAYNgEjHku7BRf7TOXwXBFP0OaM1XlGQ=;
	b=dxxjyb9ZvvoFMVg0XKAhEl9J9POn+JQItlabZuj5Xs1B9mX334+C7gzzag3jtNpO8n2tvHb9ptOOWArA/z6P2+uUdp4tKDFqFpc+Zg2KTXB2Vs2exrpvxsyWR9cWw1Y2jcJBYbkBUBkyGJmyaBgTL/RiZa9SFhU+WDQr4lThjq0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:ebe2da15-0f66-40c9-bba4-f400332ade37,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:afc18531-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,CO
	L:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e5ab557eec6f11f1a7aecdb2598be72c-20261130
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <faliang.wang@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1892235757; Mon, 30 Nov 2026 11:41:16 +0800
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:41:15 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs13n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 11:41:14 +0800
From: Faliang Wang <faliang.wang@airoha.com>
To: <netdev@vger.kernel.org>
CC: <lorenzo@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Faliang Wang <faliang.wang@airoha.com>
Subject: [PATCH net 1/2] net: airoha: fix NPU mailbox notification ordering
Date: Mon, 30 Nov 2026 11:41:05 +0800
Message-ID: <20261130034106.869059-2-faliang.wang@airoha.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130034106.869059-1-faliang.wang@airoha.com>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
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

The message counter in CTRL(2) notifies the NPU that a new message is
ready. Write the function information to CTRL(3) before updating that
counter, so the NPU receives the function information before the
notification.

Fixes: REAL_LINUX_SHA ("EXACT_ORIGINAL_COMMIT_SUBJECT")
Signed-off-by: Faliang Wang <faliang.wang@airoha.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b111895..7f7cdc2553ad 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -178,10 +178,10 @@ static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
 
 	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
 	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
-	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
-	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
 	val = FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
 	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(3) + offset, val);
+	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
+	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
 
 	ret = regmap_read_poll_timeout_atomic(npu->regmap,
 					      REG_CR_MBQ0_CTRL(3) + offset,
-- 
2.43.0

