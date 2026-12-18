Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617317;
	b=Higc/8VDrvRppPrHsOQL6QBrUtGwve4jait9L3DosR+TDQevnsVKUYCJ1AuQlDfAGnDx
	 riBblS/lzS9a00OSJ0yn7Be+lfirxaud9jMw8DBEBl1pTDg8q2gDKzpQbGnPBc7Boe7hY
	 UQDdiF/rTrVHUoRlsCljTtQDKRwerzI8qqvE/lCFqM2EYKfozKG/nRCc7KKsCpbMdGuQC
	 JkhkQZry8hMFUuu4EPA9IMNjL0BhRg3GL4BZPjIDAXRBLRbmKOAGclEy/cDxrfkStHKpa
	 PIzOpeIsj3buPcxXK8oDHhv9D9sqD3kD4EcPcWaiy4HSQZbn0zXIGEY18ChrBcJ+xhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PLwf/Sw1S7y7whmRMazK5BjG+EA4jGNU4jkfETWZzoo=;
	b=MeQWuj2ghAN1ZMZ+WOqBvuzfBphT8eVoilfsauVKBON2qVLk3IqsKgJAXypOcUx3eLfH
	 RgsfPYy9ZHJYdwZwQPXBBUqTYu+41jDTHFgpk2UzKrgCZf/pMiIiPMbZ0Hah+T2U3ScZB
	 Xe3H6aoMClvOOl6IqhsTbCBojvfB6gFrSXioQrrDILNdI+cGDtdVfSrtpxMxZlmDv3zPQ
	 Wc8PSCAOLGgMQD5hGn6EUMKfsizRnFzuGI8TROoKIpzjqRw7ydfb/VdOLPn3KDq/wGyxB
	 vPRzuVkPuUdANx06L4zceC4Q4j99dvR/sshflCwfRKmBtJR6Ub6jwe+UxfCJAchITdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzKiyqYT;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CB606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzKiyqYT
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso710847c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617316; x=1798222116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLwf/Sw1S7y7whmRMazK5BjG+EA4jGNU4jkfETWZzoo=;
        b=KzKiyqYTMWihwC4cK+9u/E6XNNag3sTN6l0fgiE33uJDdfMcqvPqJzjjS/ILA7Nk0S
         5Dj7orKcZnBal0geyAq9sFX6yfCU/qJbylfrTMM/iSy+asIATSHuaUXCAwUOmO24n0IO
         jNlwB6IO81NbOAsQfLu0NNgB1VUyFMKKth53fkVFpx0lbk8UyQj5jVpGWsPNdcAHmaDa
         tCta11VgLUN7w4SFD+NEPcmboVwV2EY0rpkFn7btVIah4VhVMrug+dZjmbLLEFMnb1NF
         +3+DlYg4NHdhd21qZn7VbziBFjondcVArVUCBsKkiN2OFnJryNylL8HbaCdo364/TlnA
         3vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617316; x=1798222116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLwf/Sw1S7y7whmRMazK5BjG+EA4jGNU4jkfETWZzoo=;
        b=C6vyKFIMNEDyoPgcSKifwx36shIs056cHqu21ph0q5BKQk/+OXZUYUgZr7ueedIFIV
         lGd1dwnyvRl5pTLbScrfzGfj3dqMgNpL3DrH1uZUpp/grc+XKkSlxZ2Qb/j2ZwE2pxM5
         9CjQIZMv4y0MTmvqEt87GIH/eQybLDMDh2oz/6KeCB6o5yQ1g+AL4Z7+mp7pbog1PxT1
         hElG6afJ5X3UsgxwgQGJjoSCaTnVih89RWjI2OKYoZ/uWuxcP4QbxFAUzbjNbeccxToF
         OGNnCJHcQ4KXfCmbHdZtB7JsXTmvZcMTh0k1GKeyZMmnt0bdagI1qsbj9rGVjqJOyIz1
         gZdw==
X-Gm-Message-State: AB4q+uGEut4W73Ledr/BBjLUbiAStvWmzWaxr9UOd8NUwwG8PQaw1eLw
	YG7JDVnaCdM2Yn+uOWrY5c4Juvq4XS5SL6Q9HGwtsxZ8XvynlNSfq1jXe3y5MWANAxo=
X-Gm-Gg: AZFdTZf8+uIk2VlRd2LAUiUhHtaXJgYDfnP8iD4qCQHdxRwtQyx+B3Xmm5rhCY19d+m
	Kv87PYuaV0d18YE46kNn310eAi2OUFJjpncM4aBW11IRt0F1DpRUcKBkg4bt7G92gXr/jJYVElN
	5MRa+DH6ScXyO0rpwmJvcFxVQXgXnmL26xCPGUd80/bAlu7l+eEQH99B/r/SgJ2SHZ1iq52/3me
	JburNoXHqtLAZ3V0wWzVlMXO5vSDTa+4IFxFaCUZJB6gt0ZMJ730rTgyesEld8bnEtXkNUQbulZ
	FGfuWYUokckvM7Oeh/tfMfXqQ9wGcrKhb7SJGf+Veo2CsYCeWM1DdIv8XCia3Ek7kPdtutGLhsW
	Lb+zlkjtT7e/Sf7bK/xKQHmdB1FwF2F+kBW3QyZw/RMbUV+aGoUsM8fVdKUO7+0FVuKUPtHoeF1
	p47ZwbPCuFhQbrABcCXt4P3b8KJygUjwd108LX5M/ojzF3+EY+hRWU9xZaMqsufQYgDaAqry9k2
	zCslPtI0bNCajEvYDncHug9yE+hdDGKrfSHTPZIAdDCsAEvkAOe9DkEbDdygGFGpqCXGTls6G3m
	qnkWPwHyk18H5mF9sWvHSTu0c27uNZWjk4q+f2TXCRJunfT36II3AWvIxANNp2fscwSbNdgv44C
	zteakIM9aIqktVRz2HIJQ3r8PhU3I
X-Received: by 2002:a05:7022:2527:b0:1b2:459d:331f with SMTP id a92af1059eb24-1c074711873mr967634c88.16.1797617315971;
        Fri, 18 Dec 2026 10:08:35 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:35 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next 6/7] Bluetooth: RFCOMM: couple frame and control reads to their types
Date: Fri, 18 Dec 2026 10:06:08 -0800
Message-ID: <20261218180609.52-7-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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

Peek at the fixed header and use one computed header length for both
the trailing FCS check and the pull. Keep the existing linearization
in the receive loop and the checksum check before advancing the skb.

Use typed reads for the control records. For a one-byte remote port
negotiation query, read only the address byte. Use the full RPN type
for the longer form. Keep received records read-only.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 net/bluetooth/rfcomm/core.c | 65 +++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 32 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index 66c88390c..49af48eb8 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -1512,7 +1512,8 @@ static int rfcomm_recv_sabm(struct rfcomm_session *s, u8 dlci)
 	return 0;
 }
 
-static int rfcomm_apply_pn(struct rfcomm_dlc *d, int cr, struct rfcomm_pn *pn)
+static int rfcomm_apply_pn(struct rfcomm_dlc *d, int cr,
+			   const struct rfcomm_pn *pn)
 {
 	struct rfcomm_session *s = d->session;
 
@@ -1547,11 +1548,11 @@ static int rfcomm_apply_pn(struct rfcomm_dlc *d, int cr, struct rfcomm_pn *pn)
 
 static int rfcomm_recv_pn(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 {
-	struct rfcomm_pn *pn;
+	const struct rfcomm_pn *pn;
 	struct rfcomm_dlc *d;
 	u8 dlci;
 
-	pn = skb_pull_data(skb, sizeof(*pn));
+	pn = skb_pull_data_as(skb, struct rfcomm_pn);
 	if (!pn)
 		return -EILSEQ;
 
@@ -1604,7 +1605,7 @@ static int rfcomm_recv_pn(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 
 static int rfcomm_recv_rpn(struct rfcomm_session *s, int cr, int len, struct sk_buff *skb)
 {
-	struct rfcomm_rpn *rpn;
+	const struct rfcomm_rpn *rpn;
 	u8 dlci;
 
 	u8 bit_rate  = 0;
@@ -1617,11 +1618,12 @@ static int rfcomm_recv_rpn(struct rfcomm_session *s, int cr, int len, struct sk_
 	u16 rpn_mask = RFCOMM_RPN_PM_ALL;
 
 	if (len == 1) {
-		rpn = skb_pull_data(skb, 1);
-		if (!rpn)
+		const u8 *addr = skb_pull_data_as(skb, u8);
+
+		if (!addr)
 			return -EILSEQ;
 
-		dlci = __get_dlci(rpn->dlci);
+		dlci = __get_dlci(*addr);
 
 		if (!cr)
 			return 0;
@@ -1636,7 +1638,7 @@ static int rfcomm_recv_rpn(struct rfcomm_session *s, int cr, int len, struct sk_
 		goto rpn_out;
 	}
 
-	rpn = skb_pull_data(skb, sizeof(*rpn));
+	rpn = skb_pull_data_as(skb, struct rfcomm_rpn);
 	if (!rpn)
 		return -EILSEQ;
 
@@ -1724,10 +1726,10 @@ static int rfcomm_recv_rpn(struct rfcomm_session *s, int cr, int len, struct sk_
 
 static int rfcomm_recv_rls(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 {
-	struct rfcomm_rls *rls;
+	const struct rfcomm_rls *rls;
 	u8 dlci;
 
-	rls = skb_pull_data(skb, sizeof(*rls));
+	rls = skb_pull_data_as(skb, struct rfcomm_rls);
 	if (!rls)
 		return -EILSEQ;
 
@@ -1748,11 +1750,11 @@ static int rfcomm_recv_rls(struct rfcomm_session *s, int cr, struct sk_buff *skb
 
 static int rfcomm_recv_msc(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 {
-	struct rfcomm_msc *msc;
+	const struct rfcomm_msc *msc;
 	struct rfcomm_dlc *d;
 	u8 dlci;
 
-	msc = skb_pull_data(skb, sizeof(*msc));
+	msc = skb_pull_data_as(skb, struct rfcomm_msc);
 	if (!msc)
 		return -EILSEQ;
 
@@ -1787,10 +1789,10 @@ static int rfcomm_recv_msc(struct rfcomm_session *s, int cr, struct sk_buff *skb
 
 static int rfcomm_recv_mcc(struct rfcomm_session *s, struct sk_buff *skb)
 {
-	struct rfcomm_mcc *mcc;
+	const struct rfcomm_mcc *mcc;
 	u8 type, cr, len;
 
-	mcc = skb_pull_data(skb, sizeof(*mcc));
+	mcc = skb_pull_data_as(skb, struct rfcomm_mcc);
 	if (!mcc)
 		return -EILSEQ;
 
@@ -1860,7 +1862,7 @@ static int rfcomm_recv_data(struct rfcomm_session *s, u8 dlci, int pf, struct sk
 	}
 
 	if (pf && d->cfc) {
-		u8 *credits = skb_pull_data(skb, 1);
+		const u8 *credits = skb_pull_data_as(skb, u8);
 
 		if (!credits)
 			goto drop;
@@ -1886,20 +1888,21 @@ static int rfcomm_recv_data(struct rfcomm_session *s, u8 dlci, int pf, struct sk
 static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 						struct sk_buff *skb)
 {
-	struct rfcomm_hdr *hdr = (void *) skb->data;
+	const struct rfcomm_hdr *hdr;
+	unsigned int hdr_len;
 	u8 type, dlci, fcs;
 
-	if (!s) {
-		/* no session, so free socket data */
-		kfree_skb(skb);
-		return s;
-	}
+	if (!s)
+		goto drop;
 
-	if (skb->len < sizeof(*hdr) + 1 ||
-	    (!__test_ea(hdr->len) && skb->len < sizeof(*hdr) + 2)) {
-		kfree_skb(skb);
-		return s;
-	}
+	hdr = skb_peek_data_as(skb, struct rfcomm_hdr);
+	if (!hdr)
+		goto drop;
+
+	/* Allow for the optional second length octet and the trailing FCS. */
+	hdr_len = sizeof(*hdr) + !__test_ea(hdr->len);
+	if (skb->len <= hdr_len)
+		goto drop;
 
 	dlci = __get_dlci(hdr->addr);
 	type = __get_type(hdr->ctrl);
@@ -1910,14 +1913,10 @@ static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 
 	if (__check_fcs(skb->data, type, fcs)) {
 		BT_ERR("bad checksum in packet");
-		kfree_skb(skb);
-		return s;
+		goto drop;
 	}
 
-	if (__test_ea(hdr->len))
-		skb_pull(skb, 3);
-	else
-		skb_pull(skb, 4);
+	skb_pull(skb, hdr_len);
 
 	switch (type) {
 	case RFCOMM_SABM:
@@ -1951,6 +1950,8 @@ static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 		BT_ERR("Unknown packet type 0x%02x", type);
 		break;
 	}
+
+drop:
 	kfree_skb(skb);
 	return s;
 }
-- 
2.43.0

