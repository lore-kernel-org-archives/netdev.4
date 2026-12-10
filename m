Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931543;
	b=ueDjci+Z/aoeX6DCG46vTBQV5+f5LcMLwRuH+CbzjxEol+Hkc39qC+0AVf4Y3bahqFM9
	 n1Dyv86ZM7kuO81uBQiMXY781OG25BymyigBJMLL0ZtK536a9dj66gUVTKkc0yHdLaYjZ
	 LHLUjB92dFZoy5mLOMYP8lVVROqotkhiK1rkRH0l5EeUd6RuC5t9i3IORftwHUtyVQkeh
	 RRUAKjgoX/i8b8Fv3310XNXTdAOyLJNGBWyEkNlsS13VvpcYN8gCWw81InZVMXEzcsFuo
	 EfT++vkNHGmvdirK8qGy6HYvMFxKQZIcSofen//2t1VgyojsNKYn4b7Q1PEZHKRW62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=6jfjnNO81VzthzPFXEbOiFRSDE6FQGc+7k9R69jocJ4=;
	b=ZXWh7wEbxlF5Jr0uEDrjNaq2LEwxsaXpG4Zft2GbluM02tQi2zGhwmJYzziAUxRPy7cT
	 xID9QFrhhF36cqKDaUD6MJ11Rc/ItICS2IlQWzVGwoafaWrFHFEeyrPUV1JvrSfh20JXR
	 9FfdA/I5bX4AlFLAW8Ys82/zWbZfS4mMElgSuGTWZ2gl1Gji/hElIG6Os0XJtY3LknNym
	 W9R2i+O/a1Mh3Dz6Hi3UtKQuFr9igL3co9TLIgN5xCFSawurd80JzKaW6VYGKe4rt8u5b
	 EE9UFcaSMb6SatpyC7hHIzbrKt6n625zRt8n0m2qA/iQCZk6QH8OLiNln7TeXPZsSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=MiY8F0rI;
	arc=none smtp.remote-ip=85.220.189.106
Received: from smtp10.goneo.de (smtp10.goneo.de [85.220.189.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54459606A6B4;
	Thu, 10 Dec 2026 19:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54459606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=MiY8F0rI
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp10.goneo.de (Postfix) with ESMTPS id E18952404B5;
	Thu, 10 Dec 2026 20:38:55 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 12E4F2401EA;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6jfjnNO81VzthzPFXEbOiFRSDE6FQGc+7k9R69jocJ4=;
	b=MiY8F0rIQaFTvrtgNB8hDSGhJ5zndRopslkq3jApBjPHZkd8C7T1tMbJ6aT5NRhYaIzboB
	DCvVdvByfa54l4LG0zjvWeA85R/CBChXwR70IepeUrdj81sPVYm5+ybhyVyLZn69urOXV7
	kGMS4AxHydiFjIzUbyB4s7Ck+8pXCqKvWTTpap5U4avyorfqxDFcOr7q+tN9ttQT02Clfj
	rAlQ15Plfke4SD+UKd6sD6dIbe4jIzP1wHEadkBT+Yro8fjzNZRngR+PrG6Avc5tm02BOC
	rwDoAbwhKI9CCEiDSXIPelVPXGW3MXuU6XCGEf4bzOQQxpmHpWsNjXyBTkI0ig==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 860E1240065;
	Thu, 10 Dec 2026 20:38:53 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Til Kaiser <mail@tk154.de>
Subject: [PATCH net-next v3 6/8] net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler resource configuration
Date: Thu, 10 Dec 2026 20:38:21 +0100
Message-ID: <20261210193823.1419650-7-mail@tk154.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193823.1419650-1-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-UID: dd159f
X-Rspamd-UID: d7c35f

The PPE scheduler resources are assigned per port, with the reserved
pool stored at the end of the table. IPQ5332 needs entries for the CPU
port and two Ethernet ports, followed by the reserved pool at index 3.

Add an IPQ5332 resource table and select it through the PPE type dispatch.
Retain the driver’s CPU and reserved queue partition: CPU unicast queues
0–63 and multicast queues 256–271. Use the IPQ5332 queue, flow, and DRR
ranges for ports 1 and 2.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 .../net/ethernet/qualcomm/ppe/ppe_config.c    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
index 4bc6eab376fd..4fe129e51a47 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
@@ -1231,6 +1231,53 @@ static const struct ppe_port_schedule_resource ipq5424_ppe_scheduler_res[] = {
 	},
 };
 
+static const struct ppe_port_schedule_resource ipq5332_ppe_scheduler_res[] = {
+	{	.ucastq_start	= 0,
+		.ucastq_end	= 63,
+		.mcastq_start	= 256,
+		.mcastq_end	= 271,
+		.flow_id_start	= 0,
+		.flow_id_end	= 0,
+		.l0node_start	= 0,
+		.l0node_end	= 7,
+		.l1node_start	= 0,
+		.l1node_end	= 0,
+	},
+	{	.ucastq_start	= 144,
+		.ucastq_end	= 159,
+		.mcastq_start	= 272,
+		.mcastq_end	= 275,
+		.flow_id_start	= 36,
+		.flow_id_end	= 39,
+		.l0node_start	= 48,
+		.l0node_end	= 63,
+		.l1node_start	= 8,
+		.l1node_end	= 11,
+	},
+	{	.ucastq_start	= 160,
+		.ucastq_end	= 175,
+		.mcastq_start	= 276,
+		.mcastq_end	= 279,
+		.flow_id_start	= 40,
+		.flow_id_end	= 43,
+		.l0node_start	= 64,
+		.l0node_end	= 79,
+		.l1node_start	= 12,
+		.l1node_end	= 15,
+	},
+	{	.ucastq_start	= 64,
+		.ucastq_end	= 143,
+		.mcastq_start	= 0,
+		.mcastq_end	= 0,
+		.flow_id_start	= 1,
+		.flow_id_end	= 35,
+		.l0node_start	= 8,
+		.l0node_end	= 47,
+		.l1node_start	= 1,
+		.l1node_end	= 7,
+	},
+};
+
 /* Set the PPE queue level scheduler configuration. */
 static int ppe_scheduler_l0_queue_map_set(struct ppe_device *ppe_dev,
 					  int node_id, int port,
@@ -1481,6 +1528,10 @@ int ppe_port_resource_get(struct ppe_device *ppe_dev, int port,
 		scheduler_res = ipq5424_ppe_scheduler_res;
 		scheduler_res_len = ARRAY_SIZE(ipq5424_ppe_scheduler_res);
 		break;
+	case IPQ5332_PPE:
+		scheduler_res = ipq5332_ppe_scheduler_res;
+		scheduler_res_len = ARRAY_SIZE(ipq5332_ppe_scheduler_res);
+		break;
 	default:
 		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
 		return -EINVAL;
-- 
2.56.1

