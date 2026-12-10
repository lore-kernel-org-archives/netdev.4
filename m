Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931542;
	b=5D03rCGIsrGCc8+KF8LWAJ05iuRstPdHMq67SmxhlveMGsDDh5WxdxZtzqOCxy8Ev95S
	 RNotzGPEVfVvhM+hUVBOXiNJpvxhgX+hmODS97CN0AAIddp5mJ2z27QH+E0fr+DsQtK4x
	 5mBN1HYw6kxI7zbDE63X6M7Ocid2IWOKWtzc6IIL2KIsU72xSVbt5G5XuFv7/HNkylFRm
	 hOhA0EaPI05SezY0Qj+R3Bbtyk3GZ3jgVC8z+i27/3iYFq0YeoBmuUloREsq2TFbP6OmV
	 L5+3jEqabNBASPqGwvx7I+Qnr0jEbImY9PU8gPxsJK9rr3flP580DSJJK8aHbUzpgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=t9yfV0c/mV3NlFKvJRvyIKSXhEaW4IkDYPDxDpMIoq0=;
	b=Fuy8FPi0keVInqHFKhYDW3QIvbjhHaSAqfmFAiDre/0WYT0IdqYstHG0stoaLSZL1dSn
	 asbN+CYqFuWO0bpDTIMVEHiVcssE4ypleuFjSr06d2RpQqDyCsxim2e8TH/R8eDXcAId8
	 AZ2d1Hv+r+as+c0mSLQ8CLxh4ImMyA8klds4n+736XItIzRmXax9VMTwWqRckk2RMT6zL
	 IeccqEzPh/lVnNuT+E8uKE7m2oG6cp3+5amrqwVccC/tRSjbx8NY/gMrsWgt6JtrRG92r
	 n6dCr0+D11l4WMOPWA3fxylzqtS3c/u57Mrwg0XNJyIcgxns1EKbHZlr/RehcR8oChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b="m/Kpb5Py";
	arc=none smtp.remote-ip=85.220.189.104
Received: from smtp9.goneo.de (smtp9.goneo.de [85.220.189.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339CE606A31D;
	Thu, 10 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=m/Kpb5Py
Received: from hub2.goneo.de (hub2.goneo.de [IPv6:2001:1640:5::8:53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp9.goneo.de (Postfix) with ESMTPS id 4E00724089B;
	Thu, 10 Dec 2026 20:38:55 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 89A882400ED;
	Thu, 10 Dec 2026 20:38:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t9yfV0c/mV3NlFKvJRvyIKSXhEaW4IkDYPDxDpMIoq0=;
	b=m/Kpb5PyJtCIGU85I9vcHrk74flEnGzCe3A6poNjUeLc4kDZ4eIbOgBRZMVvMngePN4hcF
	7KequzBKjByj5MzVwD983Y7OZnOAhRF0wiYVv575O9+UoCCtdY3R83tJu1BPfyHrVEwUIn
	iP4JRISl10H5w0OyQKXrWS8BaSfMSH7pKXMImIUy31SPK58qwP/tOd/ZKwQzhh2ilKxEUQ
	QFhhkVDavHimC56YtwYyy1gGZyLt9kNM+XMT1yXa/Kn1BTaGTpkmB/Ab2tyB3siy3lghqb
	1zRzXbL8580sq0G7+Qisr2QtlJc3qNUlBJ7FeTpjV/7d06D8Rp+ZNaE7P64dag==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 0B5CD240118;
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
Subject: [PATCH net-next v3 5/8] net: ethernet: qualcomm: ppe: Add IPQ5332 QM configuration
Date: Thu, 10 Dec 2026 20:38:20 +0100
Message-ID: <20261210193823.1419650-6-mail@tk154.de>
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
X-Rspamd-UID: 49c246
X-Rspamd-UID: 68ab8a

IPQ5332 uses a smaller QM buffer pool than IPQ9574. Assign 500 buffers
to group0 and configure unicast and multicast queue ceilings of 300 and
50 buffers, respectively, with a resume offset of 18.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 .../net/ethernet/qualcomm/ppe/ppe_config.c    | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
index 1b69c94e095e..4bc6eab376fd 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
@@ -376,6 +376,33 @@ static const struct ppe_qm_queue_config ipq5424_ppe_qm_queue_config[] = {
 	},
 };
 
+/* IPQ5332 QM group0 buffer limit. */
+static const int ipq5332_ppe_qm_group_config = 500;
+
+/* IPQ5332 unicast and multicast queue thresholds. */
+static const struct ppe_qm_queue_config ipq5332_ppe_qm_queue_config[] = {
+	{
+		/* QM settings for unicast queues 0 to 255. */
+		.queue_start	= 0,
+		.queue_end	= 255,
+		.prealloc_buf	= 0,
+		.ceil		= 300,
+		.weight		= 7,
+		.resume_offset	= 18,
+		.dynamic	= true,
+	},
+	{
+		/* QM settings for multicast queues 256 to 299. */
+		.queue_start	= 256,
+		.queue_end	= 299,
+		.prealloc_buf	= 0,
+		.ceil		= 50,
+		.weight		= 0,
+		.resume_offset	= 18,
+		.dynamic	= false,
+	},
+};
+
 /* PPE scheduler configuration for BM includes multiple entries. Each entry
  * indicates the primary port to be assigned the buffers for the ingress or
  * to release the buffers for the egress. Backup port ID will be used when
@@ -1899,6 +1926,11 @@ static int ppe_config_qm(struct ppe_device *ppe_dev)
 		queue_cfg = ipq5424_ppe_qm_queue_config;
 		queue_cfg_count = ARRAY_SIZE(ipq5424_ppe_qm_queue_config);
 		break;
+	case IPQ5332_PPE:
+		group_buffer_cfg = ipq5332_ppe_qm_group_config;
+		queue_cfg = ipq5332_ppe_qm_queue_config;
+		queue_cfg_count = ARRAY_SIZE(ipq5332_ppe_qm_queue_config);
+		break;
 	default:
 		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
 		return -EINVAL;
-- 
2.56.1

