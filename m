Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931543;
	b=XohWKuRvwUioutLyp+SjavyKHonsmjXXljMx0z5v4cNKRA3HFVunR1nTKrfGnsoUjNak
	 K+iWSYshUf0/Rs6M5Kxz2BdMTb5qqFBW5+xVtNDhZ3Y+64cqDvopY4RJ0wgk51rMn2f+N
	 7U2n7nxhZ54K3b0FhQfB3GrRYw9r5XG0s2b5tA453TypZPdz7LKCI5Eutz4IhhOcLgtOE
	 jGcZ3pj9ViLVtzfs8YdcQ80ikBL0568DMEkodjtejimyTwM32bssQcVcF/iit1eC9VaGO
	 D/lt64E09d2DX2M2ynOvy1K5T/3W8LIsY0VKpGGq1KIWuBCQ3/cW8A4isQsq2EiUUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=wAzblyKTb5KY7oS7dPRSHXSB0OPS7F/dewR1y4L3Jj8=;
	b=5Z/QAyQM9Ndu1qMfMIJmixof87eXCd1HN2qAEodhQh+c1ULu1/a2KmtzNjcLfmni2v7v
	 j8S8+3+oGp7jQd/tguP9IIxeE74C3iQyTK3PwWWsk3rBU3Oe+ITJnZvRJ/2LhJ9XWQW7U
	 pxhuL7OGshlpqQqY/D8ILOjzWMnOqGpV6dUNyLPkkjnCiOSfze5sJ4G3ZBPKb3YaPcSwb
	 zCWBdwHfLOrVxMuqdAfPozOJEtF3zARqGQphb/uSltO/cURxswDTTGi5Yt0Y950IUSwL4
	 voExcB886xWgQprybPYteWg8tRt1861AoZ7zEOU/MFzbAjP0kKd79vYIo1ofLa7g2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=iK+RQDGv;
	arc=none smtp.remote-ip=85.220.189.104
Received: from smtp9.goneo.de (smtp9.goneo.de [85.220.189.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370EC606A6AD;
	Thu, 10 Dec 2026 19:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370EC606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=iK+RQDGv
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp9.goneo.de (Postfix) with ESMTPS id 45BE32409AC;
	Thu, 10 Dec 2026 20:38:56 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 8C95B240264;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wAzblyKTb5KY7oS7dPRSHXSB0OPS7F/dewR1y4L3Jj8=;
	b=iK+RQDGvGAOqIeHI3m6HzGtoA6iiqmVoJ2EIgPXVyGI5CEx8VOGmnC4FOZZoZfveVKxTQ8
	4L4QUEYTRSmUWUzSdaMDJKwnAUJ8S8nPGDzpB+0In0cfPn0sIthqjImNkVZ88d0s+pqSuX
	yFxd1opTed0DpVHr1uSBtszt+U6mgM9VhkZbekdPEQD3FImVoekxKseDtQYX1H2WK/i9vq
	GBsK8oITMpZ6vtZDbHpQ3BxtaxYtX1c5Ey07vXyM4IljQZE19vAp4Y7T1AVzDWedD0srOx
	YYXJU2B3Wh5v4XghJWdotM/FzdeASr728evr5gnVumK/eQVqILKzMbgvW4Ba/w==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 0E148240124;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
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
Subject: [PATCH net-next v3 7/8] net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler configuration
Date: Thu, 10 Dec 2026 20:38:22 +0100
Message-ID: <20261210193823.1419650-8-mail@tk154.de>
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
Content-Transfer-Encoding: 8bit
X-Rspamd-UID: d7ff0c
X-Rspamd-UID: 37bc1a

IPQ5332 arbitrates BM and QM access among the CPU port and two Ethernet
ports. Add its 32-slot BM and 10-slot QM arbitration tables and select
them through the existing PPE type dispatch.

Include the invalid final BM slot in the scheduler depth. QM arbitration
uses the enqueue port directly, with no enqueue bitmap or backup dequeue
port.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 .../net/ethernet/qualcomm/ppe/ppe_config.c    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
index 4fe129e51a47..98ce37ab0456 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
@@ -777,6 +777,58 @@ static const struct ppe_scheduler_qm_config ipq5424_ppe_sch_qm_config[] = {
 	{0x0, 3, 0, false, 0},
 };
 
+/* IPQ5332 BM arbitration, including the invalid final scheduler slot. */
+static const struct ppe_scheduler_bm_config ipq5332_ppe_sch_bm_config[] = {
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  0, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{true,  PPE_SCH_EGRESS,  1, false, 0},
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  2, false, 0},
+	{true,  PPE_SCH_INGRESS, 0, false, 0},
+	{true,  PPE_SCH_EGRESS,  0, false, 0},
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  1, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{true,  PPE_SCH_EGRESS,  2, false, 0},
+	{true,  PPE_SCH_INGRESS, 0, false, 0},
+	{true,  PPE_SCH_EGRESS,  0, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{true,  PPE_SCH_EGRESS,  1, false, 0},
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  2, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{true,  PPE_SCH_EGRESS,  0, false, 0},
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  1, false, 0},
+	{true,  PPE_SCH_INGRESS, 0, false, 0},
+	{true,  PPE_SCH_EGRESS,  2, false, 0},
+	{true,  PPE_SCH_INGRESS, 2, false, 0},
+	{true,  PPE_SCH_EGRESS,  0, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{true,  PPE_SCH_EGRESS,  1, false, 0},
+	{true,  PPE_SCH_INGRESS, 0, false, 0},
+	{true,  PPE_SCH_EGRESS,  2, false, 0},
+	{true,  PPE_SCH_INGRESS, 1, false, 0},
+	{false, PPE_SCH_INGRESS, 0, false, 0},
+};
+
+/* IPQ5332 QM arbitration uses the enqueue port with no enqueue bitmap
+ * or backup dequeue port.
+ */
+static const struct ppe_scheduler_qm_config ipq5332_ppe_sch_qm_config[] = {
+	{0x0, 2, 0, false, 0},
+	{0x0, 1, 2, false, 0},
+	{0x0, 0, 1, false, 0},
+	{0x0, 0, 2, false, 0},
+	{0x0, 1, 0, false, 0},
+	{0x0, 2, 1, false, 0},
+	{0x0, 0, 2, false, 0},
+	{0x0, 0, 1, false, 0},
+	{0x0, 0, 2, false, 0},
+	{0x0, 0, 1, false, 0},
+};
+
 static const struct ppe_scheduler_port_config ppe_port_sch_config[] = {
 	{
 		.port		= 0,
@@ -2158,6 +2210,12 @@ static int ppe_config_scheduler(struct ppe_device *ppe_dev)
 		qm_cfg = ipq5424_ppe_sch_qm_config;
 		qm_count = ARRAY_SIZE(ipq5424_ppe_sch_qm_config);
 		break;
+	case IPQ5332_PPE:
+		bm_cfg = ipq5332_ppe_sch_bm_config;
+		bm_count = ARRAY_SIZE(ipq5332_ppe_sch_bm_config);
+		qm_cfg = ipq5332_ppe_sch_qm_config;
+		qm_count = ARRAY_SIZE(ipq5332_ppe_sch_qm_config);
+		break;
 	default:
 		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
 		return -EINVAL;
-- 
2.56.1

