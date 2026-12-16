Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416633;
	b=oItdd/yHE5PZ+Ios5pqdOCytt2QEz/gcfDojW/mrPAZn8vtcuifJmwuCh79dxqVnC8Fj
	 PElYOBW7azG6GziSD3LPv01o3kjWDOsadSr+0F3lcIg1if/Xqp0rRSy3Gz9Pt/3/toaWC
	 yS++NbhFWDcvQ/NhYTJ4MKfyS564NFxfBNaiErMx6DUPfLZivJU4VRfEAQSy1nc0xP3sn
	 UgV8sARwKgThR6+07xo/t/+fYsJChm+gIerS5Ca/1afZhIUE7zNMpZomwoF5cEcsy2fA/
	 NflmocYFI8X+IoT6Mnrqzrdo5hFORvT0LXOVzJ9m44nIdzJK7wunx27EYsSEoDNa79A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MDLxdun77wwn9/fxRruciTVIKvIml0apRpT7iRUMqE4=;
	b=nRW3wqyR5B7tyI2LwdfaS6IcfK1vapqWfaOrYb6j2lgcp0Gn1Ms/HZc6Y6nJG9KQ55mS
	 RkDvl4gZGH2PeBf+vNkrKfXuf0FXhVbpDe4AHq/7iDmcbTOBl2vldBVMOynAoM0xYUVOh
	 JLiq4XFESX9KFvN4HCocHS4nZ0FdCjoHJOltIhhHTVM2uHbKiYu8Eu/8SMnE+pugHUJbY
	 tg8cUWkY+bBhTV1V9otZm0dnLDRMr7vRg1DqLF3HwNbIqOSdZm8T5uR2ANO5YFsWf+z00
	 Gvz9nQLpij6xO+ggSdq7fnymdyBDQs/FanBoPDERlQYVsEXr37kRzVf87RPb54hZB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urGQpMtI;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E188606A683
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E188606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urGQpMtI
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so6727475ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416633; x=1798021433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDLxdun77wwn9/fxRruciTVIKvIml0apRpT7iRUMqE4=;
        b=urGQpMtIcAqcGYaSjo32oT4laJXH3eFTTufJ54QqcRYInL+0iyvakqmTHJ49IIJ5Va
         EYr0+IX3lnFIpmwePOQnS5Pg2p3PXRtgWiyWVVlM2U1Z7NBl5QulIL27BKpWYv/3Hzu2
         HSOFZ4Yka/+DQJqcB5VcTiuXq1NSSsGmaWgQIOMVRjeODMnP9iAqsJSVqfPPypLe1fQ/
         SkPAXsZEqxNFx2mAMTzdv4FRQje+jjKh/Juh5g5WYTJfUochsiwwz9CsPu1CARCdZkNR
         /+3wpPAvG8lRaNHC/Dkj98J565duZcjibGlH82C94CmFQTlhe9hPLEXYsFq+rpWGfQvs
         23ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416633; x=1798021433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDLxdun77wwn9/fxRruciTVIKvIml0apRpT7iRUMqE4=;
        b=y0oAiplyT0ILBb3SdQEk8jT7/1ANOvS3k1vNInYPWdu4imCfOjfw2+7q5ViPIN7x3Z
         aF5px0Q7XpqASbwg2jJRb87RLqHgo9sStiWTBoL+dMxUcJMWjtyoJ+gtQgqP1BpWOXvP
         koeOTaz9oFBVUdJuLqCTPwZZB+rq/ZcC2acVbFsyFlBQZWqF/y5P5SsCXdxCp5CedejD
         XjtQmdQx985gCCx9ZEOz794x5fYfN+eaOcFcD83R3JgUM2w3z8e7wKqDkEqSSR5jdclW
         7pz7BTEV3agp2hm0+4lEv0rsRFeJpEydhQVi7BT+5FvACEWbtvPaTqUegKDRRUVbvTAm
         M2iA==
X-Forwarded-Encrypted: i=1; AL+hErHuOMuu5My8mI+in2MDPuUt1cwPgEDGEvfOyrv4OAhYbU0NUDC5gXiEjs/1KRWAVs7T9LpSbvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwwogFZ0AdK+j2FMFcrhJlRkINXdWHKOc8DFbU1kFS/d6Y+7iC
	0L/6qWdX9sHkFLxhMyHHuSL5OB+sgeiZLA1Gjk86vPRdCDLDItplLwU=
X-Gm-Gg: AZFdTZfGmvxZjQ8SzA9/tUiob39pXI+nDDDEu1Actj9M80jXYwXIrVsFpnPqO6NCF7L
	nimJofUaSrjUjP0kJsA/z05sLyxHLW7oBDIpgKLNJ83mmLYHu8xx27gkrT9tL9o+EgZYWHfmU4+
	UAoHbcwV766ZasbT9TcMAHku6F+Flh/lX0RwScfap7f4nZvRHznjy4PtFDJRkF8jyQmixjprniv
	YuW5SAxuHcST0srRmVaVFyrBx7AbqRzHqzjZTIWhgyDSYzNb/gRBo5i+f2Lf/IHHrEjasZ0xsZw
	gJ4u7rUocRda8HUMQamoTFtbn4VVv144LzuYPNZSCd9a/BMJDewkfUKawn0AIbF54J7YNOaS12D
	Hr4ySmvFo0vGDkA/b8H517/PZx6LCCtyVwu/GW5zXRgvilKD7yKv8lPLqsixdHSxOfsA1Vz6IwC
	YomQY348eNaiQ7V0Y6a9viEr9M+zn0Sf4NlCuXyfxtJSZTAO07CTDH6UrXwrkfDa19FnznhAD/v
	dJZNsR5o22jMLRhRKMQ1FfiM/dqrVBjmgviWXwb62lU3QVf01S7E2EAmatVKZR5q8Rb8PLesKD5
	5yVAcb6GGJ2TexhDJ97azULByMFE9qsr/w/8nnKXBGY3
X-Received: by 2002:a05:6a21:ed12:b0:424:7416:6e19 with SMTP id adf61e73a8af0-4285fa952a6mr1843851637.37.1797416632631;
        Wed, 16 Dec 2026 02:23:52 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:52 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 3/5] net: ipa: ignore a stale INIT_DRIVER response
Date: Wed, 16 Dec 2026 15:50:29 +0530
Message-ID: <20261216102231.10232-4-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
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

ipa_client_init_driver_work() sends INIT_DRIVER to the modem and waits
up to a minute for the response without the mutex, then takes it again
to set modem_ready. If the modem goes away during that wait, its BYE
clears modem_ready, but a response the modem sent before it went away
can still complete the transaction, and the work then sets modem_ready
for a modem that has gone. A BYE doesn't clear uc_ready, so after the
first boot ipa_qmi_ready() can then start the modem at once, or when
the restarted modem's first request arrives, before that instance has
answered its own INIT_DRIVER.

Count the BYEs that reset the handshake state. The work notes the count
when it takes its copy of modem_sq, and sets modem_ready only if the
count hasn't changed. Comparing modem_sq instead isn't enough: a modem
that restarts during the wait can come back at the same node and port.

One ordering this doesn't handle: the old instance's BYE reaches the
server handle on its own socket and worker, so it can be handled after
the new instance's NEW_SERVER. It then discards the new instance's
INIT_DRIVER response, where without this patch that response would
still set modem_ready. Telling the two instances apart needs more than
the node the BYE carries.

The previous patch is needed first: without it, a BYE for an unrelated
node also resets the state, and the work would then drop a valid
response from a modem that is still up.

The Sashiko AI review found this while reviewing this series. It is
build-tested only (arm64 with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 12 ++++++++++--
 drivers/net/ipa/ipa_qmi.h |  2 ++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index ed13d9458fe1..53e8a5e7f1ec 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -176,6 +176,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->modem_ready = false;
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
+	ipa_qmi->modem_gen++;
 
 out_unlock:
 	mutex_unlock(&ipa_qmi->mutex);
@@ -429,6 +430,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	struct qmi_txn txn;
 	struct device *dev;
 	struct ipa *ipa;
+	u32 gen;
 	int ret;
 
 	ipa_qmi = container_of(work, struct ipa_qmi, init_driver_work);
@@ -442,6 +444,7 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 	 */
 	mutex_lock(&ipa_qmi->mutex);
 	sq = ipa_qmi->modem_sq;
+	gen = ipa_qmi->modem_gen;
 	mutex_unlock(&ipa_qmi->mutex);
 
 	ret = qmi_txn_init(qmi, &txn, NULL, NULL);
@@ -462,8 +465,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
-		ipa_qmi->modem_ready = true;
-		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
+		/* If the modem went away while we waited, the response came
+		 * from it and says nothing about the modem that is up now.
+		 */
+		if (ipa_qmi->modem_gen == gen) {
+			ipa_qmi->modem_ready = true;
+			ipa_qmi_ready(ipa_qmi);	/* We might be ready now */
+		}
 		mutex_unlock(&ipa_qmi->mutex);
 	} else {
 		/* If any error occurs we need to cancel the transaction */
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 41d1d144c232..8016d9344ac1 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -20,6 +20,7 @@ struct ipa;
  * @server_handle:	Used to handle QMI requests from the modem
  * @mutex:		Protects @modem_sq and the readiness flags
  * @modem_sq:		QMAP socket address for the modem QMI server
+ * @modem_gen:		Counts the modem's BYEs, so a stale INIT_DRIVER response is ignored
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
  * @uc_ready:		True once DRIVER_INIT_COMPLETE request received
@@ -36,6 +37,7 @@ struct ipa_qmi {
 
 	/* Information used for the client handle */
 	struct sockaddr_qrtr modem_sq;
+	u32 modem_gen;
 	struct work_struct init_driver_work;
 
 	/* Flags used in negotiating readiness */
-- 
2.43.0

