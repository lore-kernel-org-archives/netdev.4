Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010086;
	b=lHi0y50XJGewABbNEEI0crlm8SL/MaicTJCex5TVZahvCtPL/Q4mKKHR9ljJajkJ4hS1
	 2RpYRa9nw1CDWG66ndpDJOiuiaNxW3z85sakAp057q5Y1tGHUufH7RQLHjFcFmOSK8R59
	 tKGEUnBjtyHhy1kByMBuzXVojSLlRkPBRfyzVaOs/dEv1PcMtV1r4Pmv6kV7L+1JkHcwr
	 FjauLnFdqHldQJgmRgVkCobia9OUUofWfOhsdO3sO5DF4xBrW6D4W6DZAtmUnEtp8z8pK
	 oMmJvzEJK3wna0X3a3jI0n74vkuGGWIdXLFNt6b1ENLVvhWwDICIzt1vSWo65ZOi5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010086;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=rUMqD5Z+kDSETOvZlz4tT22Yk2JcBHasCrV1eeU4l0c=;
	b=UQIrpzXoja8nXeoUGjlzmO+dlP44mdU+8IdekHH9gI2Eot5LzJkXBgVeUC8oWGlNAleJ
	 ocUE/7u+SLyOgI+kyMRvbxtC2Qcb8M9kwifDmANuYxFt0twtVDa6dq4xf2dNKGzPfGrwC
	 xWNREtFpX4khc0sW+fMzOhjOeYyhOsFXgwKoZXLBd1w7l8OX86mluCV4/xejwdqMm5icG
	 GvvZbc3Usg2TWAZYLef0YBGGfMOvkbrKL4S/UzVbrgQXflTA8GbOV0JXAXc1Z8Yj60BTx
	 vG80n6nj+WOq2oc2g2l9LkJDYBT1/qtG4hffmcp/gFL/oatzOVTyUqiFPtsFolxKOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IsllxThZ;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098DB606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098DB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IsllxThZ
X-UUID: e9291c22ec6f11f1a7aecdb2598be72c-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=rUMqD5Z+kDSETOvZlz4tT22Yk2JcBHasCrV1eeU4l0c=;
	b=IsllxThZlr3oUdYmHP+6sjIYpUAQD+OIvUmP9dsUkKlsq3kKuddonvUDGCm/XQobRQI9WBgmooWaYnw1v7E3wniOkR5gzmuU9J/d7Vku0zXWg1vIud0RBzBFHAU1Q36bsxCMxp5nuDIR+womMhebOP2Op7zY4z3uo7YD0wbd65w=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:96bb60d5-48c4-4da0-b832-63fe051f8f6b,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:e9c18531-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e9291c22ec6f11f1a7aecdb2598be72c-20261130
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <faliang.wang@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1029092054; Mon, 30 Nov 2026 11:41:22 +0800
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:41:21 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs13n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 11:41:21 +0800
From: Faliang Wang <faliang.wang@airoha.com>
To: <netdev@vger.kernel.org>
CC: <lorenzo@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Faliang Wang <faliang.wang@airoha.com>
Subject: [PATCH net 2/2] net: airoha: retry WLAN initialization commands
Date: Mon, 30 Nov 2026 11:41:06 +0800
Message-ID: <20261130034106.869059-3-faliang.wang@airoha.com>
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

DESCRIBE_THE_CONFIRMED_FAILURE_AND_WHY_RETRYING_IS_SAFE.

Allow up to three total attempts for WLAN initialization commands,Sleep for 10 ms between failed attempts before reporting the final error.

Fixes: REAL_LINUX_SHA ("EXACT_ORIGINAL_COMMIT_SUBJECT")
Signed-off-by: Faliang Wang <faliang.wang@airoha.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 41 ++++++++++++++++++------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 7f7cdc2553ad..6fb4eec20c20 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -527,44 +527,65 @@ airoha_npu_wlan_set_reserved_memory(struct airoha_npu *npu,
 	return airoha_npu_wlan_msg_send(npu, ifindex, func_id, &val,
 					sizeof(val), GFP_KERNEL);
 }
+static int airoha_npu_wlan_cmd_with_retry(struct airoha_npu *npu,
+					  int ifindex,
+					  enum airoha_npu_wlan_set_cmd cmd,
+					  const char *name, bool is_msg_send,
+					  u32 *val)
+{
+	int retry, err;
+
+	for (retry = 0; retry < 3; retry++) {
+		if (is_msg_send)
+			err = airoha_npu_wlan_msg_send(npu, ifindex, cmd, val,
+						       sizeof(*val),
+						       GFP_KERNEL);
+		else
+			err = airoha_npu_wlan_set_reserved_memory(npu, ifindex,
+								  name, cmd);
+		if (!err)
+			return 0;
+
+		if (retry < 2)
+			msleep(10);
+	}
 
+	return err;
+}
 static int airoha_npu_wlan_init_memory(struct airoha_npu *npu)
 {
 	enum airoha_npu_wlan_set_cmd cmd = WLAN_FUNC_SET_WAIT_NPU_BAND0_ONCPU;
 	u32 val = 0;
-	int err;
-
-	err = airoha_npu_wlan_msg_send(npu, 1, cmd, &val, sizeof(val),
-				       GFP_KERNEL);
+	int err = 0;
+	err = airoha_npu_wlan_cmd_with_retry(npu, 1, cmd, "band0_oncpu",1, &val);
 	if (err)
 		return err;
 
 	cmd = WLAN_FUNC_SET_WAIT_TX_BUF_CHECK_ADDR;
-	err = airoha_npu_wlan_set_reserved_memory(npu, 0, "tx-bufid", cmd);
+	err = airoha_npu_wlan_cmd_with_retry(npu, 0, cmd, "tx-bufid", 0, NULL);
 	if (err)
 		return err;
 
 	cmd = WLAN_FUNC_SET_WAIT_PKT_BUF_ADDR;
-	err = airoha_npu_wlan_set_reserved_memory(npu, 0, "pkt", cmd);
+	err = airoha_npu_wlan_cmd_with_retry(npu, 0, cmd, "pkt", 0, NULL);
 	if (err)
 		return err;
 
 	cmd = WLAN_FUNC_SET_WAIT_TX_PKT_BUF_ADDR;
-	err = airoha_npu_wlan_set_reserved_memory(npu, 0, "tx-pkt", cmd);
+	err = airoha_npu_wlan_cmd_with_retry(npu, 0, cmd, "tx-pkt", 0, NULL);
 	if (err)
 		return err;
 
 	if (of_property_match_string(npu->dev->of_node, "memory-region-names",
 				     "ba") >= 0) {
 		cmd = WLAN_FUNC_SET_WAIT_DRAM_BA_NODE_ADDR;
-		err = airoha_npu_wlan_set_reserved_memory(npu, 0, "ba", cmd);
+		err = airoha_npu_wlan_cmd_with_retry(npu, 0, cmd, "ba",false, NULL);
 		if (err)
 			return err;
 	}
 
 	cmd = WLAN_FUNC_SET_WAIT_IS_FORCE_TO_CPU;
-	return airoha_npu_wlan_msg_send(npu, 0, cmd, &val, sizeof(val),
-					GFP_KERNEL);
+	return airoha_npu_wlan_cmd_with_retry(npu, 0, cmd, "force_to_cpu", 1,&val);
 }
 
 static u32 airoha_npu_wlan_queue_addr_get(struct airoha_npu *npu, int qid,
-- 
2.43.0

