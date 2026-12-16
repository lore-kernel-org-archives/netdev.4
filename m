Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416637;
	b=JP1tXFA8t0Ad6/YpyVNGdlIJgg/qo/AYEx3rE8A6w14bEPECpX2LEfuxO41CAHCV9dhB
	 AimGt1AUWa5NAfRuSwbSUp/hAd924W2mO/99uwUnpcJH6ylNCupmnxgniUYbeysmn6Ijk
	 Lk0nGhan9QtyP/QFVz2rad82gZDpsspIa0VRzDVJbMkWUB3LJs0B4BkAP98D7SksUo4QE
	 YBe3x9Lx1+nBvV0/Ive/EZMDLHNgRykkXhthL6B6GDD2gJyWrWUR/TmAN2jumenjqpdJn
	 lgamP3raR7M17NguWw0rp83Fpk/u6LhkZOz2spregxLtfbPWcdbHOm1IhcXcv135DvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gwO+jnshJi+jJOx7J2VzTwTu9qxnRXPj0ftFtsHnLc=;
	b=Afbbe6edoETl1RLJLo0qL8cGHN1NMrB7y4ojhMzn8ILYe1wKZZ8UTviWeNLsNT9nJ6aq
	 7PY0YfvjHI3qh93JGAkCBNCne0VsA0FONvu2ifBWuPgdFsDtIohAdj1RdPq+nrH29d5ZW
	 yGiiQKsKMoLk2p+pcd80cnMhBGahIYnIbLk2vdP6GkYicYe0vM5FboZtWWU0hZ4notFUs
	 1ZTRcUxn8Bi0Ih54S/ZoKRGlkM/MW8w0stXIlsXir7Khz8zSWr+lAKpf+SvuHYBHCizN0
	 6zcYRDfb6tUo5ijbbhScKL+qOfGCoG9HyGwQuEi2Ua9hAH/Elgjr7Y1jc5aeV5/7t9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhzovO7r;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC01606CB23
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC01606CB23
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhzovO7r
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so511049a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416636; x=1798021436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gwO+jnshJi+jJOx7J2VzTwTu9qxnRXPj0ftFtsHnLc=;
        b=PhzovO7rnBW/Gb2SAOycnfK5XiTZ/QD70Hk+dqvJwqiiRm9st/QD+QQ4YB1RTi1LyJ
         23hy2CIQLLvObUw4wqG0s6lBOoMLa1md9yxXUX+ZuE9QTGxqhxqK/rLQzjE/CILzCwy+
         VmLg38XizIT3sGB46198IxpproplE6OUBry9zJfY/AahvDiZhuhXEBpqMGKyogJNvA00
         2CXOhvzmYRGhTXP01b0t9FbPB5RxeuO5WdfCQdzsGU+yFW86aYDXn+4BfHW2lz/EOVwm
         3dPkwq6uaOQLwABs++vlXSx1OGUQuUQJn7cidApN2lq85pc8tJmsIlQ1/NlRLR74vBHf
         5sPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416636; x=1798021436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gwO+jnshJi+jJOx7J2VzTwTu9qxnRXPj0ftFtsHnLc=;
        b=YROJLYyNtbVJeJQ2W0odABu6AhVbM4ULk9VBSInpoR3RairTz8w3cfHRRyCaWSWgzl
         NQvAeey6VZWgUNj13+cSJ8HBtA5gRHUP41n1FlyLXmzu3RQDvoHQ6EUK/6hekr0UdyNj
         GuFXyq6qECyOHb9kpEov071ffmUH2SqX+XTVU4+Nrqvh7T9ZrapdfeQD3FCRoLl1v72y
         zOFA6Wk3wH8IOKRKKWF5kEpkfAQQww+3Vf6hayLZywgpYiPyI7+Acu7o8MvsMoXmpCZI
         6AuvhrmNZEm1EzQ3INkrBo19sSVF3eOLCkhIuZAnCBFzoV6bqIqQBojBVbQH8r6yALSr
         7wDw==
X-Forwarded-Encrypted: i=1; AL+hErEf90WWz8x+OVfq2dQxGmwV5saxJkWT0ATLpc3uAJ7eBLZrVI1xsoJ9cjWGkcsgJ0cxzWAcDU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXy1Au61a225DR2GYytxJXTEYCM7Ezq0cjkFsbs4g5fEoymMsg
	UFO0gxgyxh3e059kAmsJiCwJ3jNxzEm8745MG63NuLJ4CfhlSliOscQ=
X-Gm-Gg: AZFdTZea9aroN/Lw1V9GvHVAFidMo9KyWZRgbrp7WHLtztVIzb2yxoZjT2+f54EtllR
	2Txi3wGLoUPtiEcaxVe2bCGSpjGnNCe62J7tcpZGNORxXzq2Be0q8fvOdESbBw9IBFD9PbEUkM9
	iEkX9Nl3XjRzQvmlK91wiXsLu0oed/LsvuJae9C1bSFWmJs4hk4QLf88fOKvnBFgRMvTaf92aXm
	FFhZ/8UKX/bwi9lKYsnE87zzzTkC0flqobhmg7RP5rpAucvTcurb4osPKumDVxEu0s8JZCU2d5R
	QutjptTY6A1GAZPEyZdKLfpgVA5I1tSea8J2dIriR2qnUnJo3xD5Jx7rmUu03LBe0O9vPjuzyD7
	NjYN+P1kM+DWTlYtJ6U5+A6J+Wu+6XQ/Qd9zsZOxpCKt1WrtexuGhx/b/ESm2A9fzKTWYgSkZSQ
	ihioeyYf4xvOgXwYGaKrSUZd8/B424Wn0F7aFK8kZCTVvR0ByYaa2bUfTJI5f6tTWR4iJXeLvoz
	Kmax2FKr0zQoCPLdRVrGjKmcWR5MqzGHjDe4Yqm5dQbmlMGlkzjr/JRcK1joEQUTy2C1R4Fotrt
	Fhx2WKiBKwb/T1esTlHa4/whStS1eBs6BzVwAzY13fIF
X-Received: by 2002:a17:90b:574d:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b9460225eamr2484679a91.20.1797416635959;
        Wed, 16 Dec 2026 02:23:55 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:55 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 4/5] net: ipa: ignore BYE before the modem's node is known
Date: Wed, 16 Dec 2026 15:50:30 +0530
Message-ID: <20261216102231.10232-5-muralikrishna2444b@gmail.com>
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

ipa_server_bye() now ignores a BYE for another node only once the
modem's QMI service has been seen. ipa_qmi_setup() adds the IPA QMI
server before it sets up the client handle, and nothing in the driver
orders the modem's INDICATION_REGISTER request after
ipa_client_new_server(), so the modem can register for the
INIT_COMPLETE indication first. A BYE for another node in that window
still clears indication_requested, so ipa_qmi_ready() never sends
INIT_COMPLETE or calls ipa_modem_start(), and the modem network device
is not created until the modem restarts.

Record the modem's node when it first shows up: always from its QMI
service in ipa_client_new_server(), and from the INDICATION_REGISTER
and DRIVER_INIT_COMPLETE handlers while no node is known yet. Any local
socket can send those requests, so a request from the local node never
sets it. Compare a BYE against the recorded node, ignore any BYE until
a node is known, and forget the node when the state is reset.

None of the state ipa_server_bye() resets is set for the modem before
its node is recorded: indication_requested is set in the same locked
section that records it, modem_sq together with it, and modem_ready only
by an INIT_DRIVER response with no BYE since it was sent to that
modem_sq. So a BYE that comes before then has nothing to reset. And once
the modem has sent a request, its own BYE is handled even if its QMI
service was never seen, so a modem that registers for the indication and
goes away early doesn't leave indication_requested set for its next
boot.

Alex Elder pointed this case out, and the Sashiko AI review suggested
recording the node from the requests. This is build-tested only (arm64
with W=1); I have no IPA hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 36 +++++++++++++++++++++++++++++++++---
 drivers/net/ipa/ipa_qmi.h |  8 +++++++-
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 53e8a5e7f1ec..413ba524d3cc 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -153,6 +153,26 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 		dev_err(ipa->dev, "error %d starting modem\n", ret);
 }
 
+/* Record the modem's QRTR node.  Called with ipa_qmi->mutex held. */
+static void ipa_qmi_modem_node_set(struct ipa_qmi *ipa_qmi, u32 node)
+{
+	ipa_qmi->modem_node = node;
+	ipa_qmi->modem_node_known = true;
+}
+
+/* A request from @sq may tell us the modem's node before its QMI service
+ * has been seen.  Any local socket can send us a request too, so take the
+ * node only from a remote sender, and only while no node is known; the
+ * modem's QMI service always sets it.  Called with ipa_qmi->mutex held.
+ */
+static void ipa_qmi_modem_node_from_request(struct ipa_qmi *ipa_qmi,
+					    struct qmi_handle *qmi,
+					    struct sockaddr_qrtr *sq)
+{
+	if (!ipa_qmi->modem_node_known && sq->sq_node != qmi->sq.sq_node)
+		ipa_qmi_modem_node_set(ipa_qmi, sq->sq_node);
+}
+
 /* A QRTR node has gone away; the modem's, if it shut down or crashed. */
 static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 {
@@ -162,10 +182,16 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 
 	mutex_lock(&ipa_qmi->mutex);
 
-	/* We get a BYE when any QRTR node goes away, not just the modem.
-	 * Once we know the modem's address, ignore the others.
+	/* The server handle is set up before the client handle, so a BYE
+	 * can arrive before the modem has sent us a request or its QMI
+	 * service has been seen.  None of the state below has been set for
+	 * the modem then, so there is nothing to reset.
 	 */
-	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
+	if (!ipa_qmi->modem_node_known)
+		goto out_unlock;
+
+	/* We get a BYE when any QRTR node goes away, not just the modem */
+	if (node != ipa_qmi->modem_node)
 		goto out_unlock;
 
 	/* The modem client and server go away at the same time */
@@ -177,6 +203,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
 	ipa_qmi->indication_requested = false;
 	ipa_qmi->indication_sent = false;
 	ipa_qmi->modem_gen++;
+	ipa_qmi->modem_node_known = false;
 
 out_unlock:
 	mutex_unlock(&ipa_qmi->mutex);
@@ -211,6 +238,7 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 				ipa_indication_register_rsp_ei, &rsp);
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
+		ipa_qmi_modem_node_from_request(ipa_qmi, qmi, sq);
 		ipa_qmi->indication_requested = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 		mutex_unlock(&ipa_qmi->mutex);
@@ -242,6 +270,7 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 				ipa_driver_init_complete_rsp_ei, &rsp);
 	if (!ret) {
 		mutex_lock(&ipa_qmi->mutex);
+		ipa_qmi_modem_node_from_request(ipa_qmi, qmi, sq);
 		ipa_qmi->uc_ready = true;
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 		mutex_unlock(&ipa_qmi->mutex);
@@ -491,6 +520,7 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
 	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
 
 	mutex_lock(&ipa_qmi->mutex);
+	ipa_qmi_modem_node_set(ipa_qmi, svc->node);
 	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
 	ipa_qmi->modem_sq.sq_node = svc->node;
 	ipa_qmi->modem_sq.sq_port = svc->port;
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 8016d9344ac1..6d0415953af2 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -18,9 +18,11 @@ struct ipa;
  * struct ipa_qmi - QMI state associated with an IPA
  * @client_handle:	Used to send an QMI requests to the modem
  * @server_handle:	Used to handle QMI requests from the modem
- * @mutex:		Protects @modem_sq and the readiness flags
+ * @mutex:		Protects the modem's node and address and the readiness flags
  * @modem_sq:		QMAP socket address for the modem QMI server
  * @modem_gen:		Counts the modem's BYEs, so a stale INIT_DRIVER response is ignored
+ * @modem_node:		QRTR node of the modem, once known
+ * @modem_node_known:	True once the modem's node has been recorded
  * @init_driver_work:	Work structure used for INIT_DRIVER message handling
  * @initial_boot:	True if first boot has not yet completed
  * @uc_ready:		True once DRIVER_INIT_COMPLETE request received
@@ -40,6 +42,10 @@ struct ipa_qmi {
 	u32 modem_gen;
 	struct work_struct init_driver_work;
 
+	/* The modem's node, from its QMI service or its requests */
+	u32 modem_node;
+	bool modem_node_known;
+
 	/* Flags used in negotiating readiness */
 	bool initial_boot;
 	bool uc_ready;
-- 
2.43.0

