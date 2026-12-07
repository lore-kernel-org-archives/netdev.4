Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645432;
	b=hMJg3ph5RPAhiNz/8/gRw/7S0L4NeOc81jj7/86i6PHuJszL7/qCKtFim8/dE9RRwpBC
	 JE75lMivSn2LAP5uMXHP1sp7yRdQXjpWMRW/Lv5TrwzgIX6CDuhxEit7M1ObCqGlowGij
	 wYba6Yr6XjKoZOPCLw5V9kT2WeEabqmyhx9Kj+2bew4uUm0/5yUK2hLug4h7zq3LETRHc
	 EhxIPamLJrTRDvdDi3JcXsM5lbcEE7TRBWpiPJQpKYyYnLQBV2cru/5WhMVYsqxcNUJe3
	 muRumcgqKoY3XsLbGLvvj0+8/Owr09Ad3dRi7Nn/qI/bpcEyLtN/YnyE0avdUdEQkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
	b=4mN7rBLrHUimCWfgcEcZsXc3cBVKmLM/SNJcqds6qF5fbC6FwQQAqQ3wJxOCunpksn0e
	 f0D+sKaNwisTdfhm8luiHStKw4GMsum/3ZOfqQgQpyRAc2b50bxer5+ozPN98RuvrumfW
	 ppfiDlyMSyIZLjuPfgq6caUc6T6mGB8rF3E1Q6ti/SFYIzpPZRGsQlKk7HKytPj7Bb3V0
	 t+J7FB1cpm22VCRDBPpTgJDzxzx50l5jps+KmoqfGRz7iccw9diT1AsU3Amfy+CL5knxm
	 oMDC0YCSzlehhoNNSkSSKoNWbBxTCUm/B9HF+RvDV5Rf17Kvf0rFaqwX/LbAkBYSLgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBbPnrSR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1E6606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBbPnrSR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso4151732eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645431; x=1797250231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=jBbPnrSRT6T4WBGtECo5FaGUYQh6dbFCV9D4hnZov5MtucIQEZtWAVzAu+Tk7fsFqP
         rbJBJMDuT9Tz2F+ZHF6Dqvow1yTzvpjgVszbpeC3+5pepExci4F5d2hGC62li6D/9iER
         yE78F1vYQmUHBNeM4ZVub6cVk9Yl6dfNjGB68torJ+TQSmuI7h8d3JLkGQ3dY+HKXYe+
         i5V74HuGOODH4IciTzPAfKx7sScXl1YrBvxDe5dbxo5O45LcP4i1Ij2ZpTC8jv13jwAC
         hs8nsH3uCxYE2sV9ss4oJxbBxmrb4yXfBMZ22C/CGSurXs1iJnI7IJVNVysbZsK43yvF
         X0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645431; x=1797250231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=cVt54r+SsTSuw92OKHyJ8Zvoipf99w1E8P/yrV2AEdIj8UZVCARe6oiOG+5fkX9R/E
         kJZVGHNYQILOK3X7swHlHBtLWQ/lksqnwdW8CbuUuPCwLb2lN63xnti+Tq7Kit/yFJ86
         Lvs/NsO5KydCjmcJ8ED93JzDJazxOgEwZfGhwxaDrnJeAEFj1eBuVJSu/AemRm+djI4c
         G4HR+VD7H4IP/ew5Uaq3QK2eya+LnAXDD5SDjsS+n5PBDEoTXrdoQ1asTjBvZ+timMPI
         2dOhnP/2YHdU8MHj1bJo8ByfZ1p2wI/EJL5eM4WwwiEL4kYEhr7AiafAqf9H/52R5Vev
         DHrg==
X-Gm-Message-State: AB4q+uFlGoUk7REHRXVHwOiGnBwXlr/lwwyBIEUACxhf0uz46Dv+Q5er
	Ml1JE5Ocv8X5jIXK0n94bQi22iqpBIoopOOT2tYJCgM4gotGrtHvv3OWqbdJE2D2
X-Gm-Gg: AZFdTZfJTovEh1UJkF3SEMfzlW8bRN0kQU7L7Z0rOu39OO2EmN9fgq+y7u6xKJ+ubjm
	zEkG8Ayky6MJVO1jmyM5OwZydORyrhp5dvWiX9C74UNx2K/67xEHndGBCJ3pu27T7M+sYB0L6Am
	O1Qq2ipBRG+fp0D9V8BQSkLEbY0+/TmZ8aUd/1Z0J3I/oeC94urKflRj8x1v+OMU37yEsgubn0N
	z486XL37dmnWyN5QXAwAEgx4ugp8YJE6qS7ZAI8mu23OFfGQbU0woM1ClpWIIdzjqYYZdpaJ65O
	at9Svmr6xXD4D6uG2AzO4AopoLoXpVIcWqES6netAaRjMJmvS+BE8F8ANATzt5YSAhC15bo1zmc
	xsNq3+NSGvCsLVl/uZfFDG9FRjB+q0S+Spm8+8GL7dgzOV0jO2gK5trb30cMd+KHLMbTElf4pX7
	B5QwA8IW3fQGXACts5GWzM6Tp3vS1dJ2DSvw2uMcTSWlh14cJbwFtMzvVOkULw2bLRnnjZ7F63i
	GQx9/FSocmIWtwp+6DRpTJSXP8oKAx8aUNTmSnzb9RJjzBxostmoqHHvuSUtBePNMDdngX3kjeK
	x3DR1oR5oJc=
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr10510934eec.11.1796645430661;
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 2/3] net: airoha: npu: attach a coherent pool in the NPU window
Date: Mon,  7 Dec 2026 22:09:54 +1000
Message-ID: <20261207120955.88611-3-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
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

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. The coherent buffers allocated
on the NPU device are all shared with the NPU: since mt76 uses the NPU
device as dma_dev, these are the NPU TX/RX descriptor rings, the HW-RRO
ba_bitmap/addr_elem/msdu_pg/session buffers and the NPU TXD buffers.
On a 2 GiB board nothing keeps them below 0xc0000000; they normally
land there only because of early-boot allocation order. With low DRAM
reserved away on W1700K the SoC hangs right after mt7996 firmware load.

If the NPU node has an optional "dma" reserved-memory region, attach it
as the device coherent pool so all of these come from the window. The
next patch moves the mailbox buffers to coherent memory as well.

Unlike a restricted-dma-pool this leaves streaming mappings alone.
Packet buffers are passed through to the WiFi DMA engine: on W1700K
with 96% of TX skbs and ~20% of RX page_pool buffers above 0xc0000000,
host-path traffic and sha256 file round-trips stay intact, at the same
throughput as without a pool, whereas a restricted-dma-pool (swiotlb
bouncing) costs ~22% of host-path TX.

A device coherent pool has no fallback once full; mt76 and the mailbox
use ~10.7 MiB with MT7996, so the DT region should be 16 MiB.

This patch was written with the help of Claude (Anthropic, claude-
opus-5-5).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Tested-by: Daniel Pawlik <pawlik.dan@gmail.com>
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 27 +++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b1118..00f4e30550 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -693,6 +693,31 @@ static const struct regmap_config regmap_config = {
 	.disable_locking	= true,
 };
 
+static void airoha_npu_rmem_release(void *data)
+{
+	of_reserved_mem_device_release(data);
+}
+
+static int airoha_npu_reserve_mem_region(struct device *dev,
+					 struct resource *res)
+{
+	int err;
+
+	err = of_reserved_mem_region_to_resource(dev->of_node, 0, res);
+	if (err)
+		return err;
+
+	if (of_property_match_string(dev->of_node, "memory-region-names",
+				     "dma") < 0)
+		return 0;
+
+	err = of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");
+	if (err)
+		return err;
+
+	return devm_add_action_or_reset(dev, airoha_npu_rmem_release, dev);
+}
+
 static int airoha_npu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -729,7 +754,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (IS_ERR(npu->regmap))
 		return PTR_ERR(npu->regmap);
 
-	err = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	err = airoha_npu_reserve_mem_region(dev, &res);
 	if (err)
 		return err;
 
-- 
2.53.0

