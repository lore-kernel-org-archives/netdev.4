Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704136;
	b=cpAGuccyQiDLHhe+Vj7LGaTjW7VSowSC1GJANSjgfAkbbfthS9JlwFRe3uo774FdTfG0
	 uT8wtVjgqHWZSzS/A99HEyCyImdcHt6QUtF88SvOHbT5G2RObm9bgO3tT8cAqKQIdoUrx
	 D4H1ME9yALf7LOBCm1Adyc2Bem7jvXLmqtdz5ocBFJHcO+9FWrmnFrv0/zp3s0JCC+9u4
	 +KGpaTIPrlAuyg3BKcX/ZJtUprGcuSqjKIvoRWyxYqVCjiERNvtwDe2OP99zV6lOj3tSQ
	 1IGVHYq6YSZuL8Meb7vzSa+lotj8zUL0ueb53CU+YoDLcY5zxTqdU5uxTBQu7wSB3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6QPp5s9v4z5GNpG6cCa/oMQhqmWJJIxnlrFTf2Nd1A=;
	b=k4PvwXoRuxqIHKU0LVTvrxJJ/xG8hEQ7Aofa/4SZcbl4zuXe5pP8FIPJkr5h4wdoIPUY
	 iNHg6x27O3lU2vB98O5iJqfB+Yz611/JOXcoANW3Znu2LpyP4zbECau6D33nJy1NVGDC9
	 T1NCOutXtgANEAzBWxRiDw4bTyArcGTYyoSP/1KFNvgJiO93/Vtf0+YqnB12wGaVqHNIj
	 43IjIIi3nbJvEpH4gQExdNEcKQwKamxuiBB/dQPZnxc7su/8rDkZ4qf6jtjd731EulyrS
	 Ox718FBvW+wPCLErBvrXDWDjN31547dkOmIVoCqTNB/D7hnc/OIxMCfCNZq7xqNfrGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noJ49RqL;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC355606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC355606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noJ49RqL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4788325c88.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704135; x=1798308935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j6QPp5s9v4z5GNpG6cCa/oMQhqmWJJIxnlrFTf2Nd1A=;
        b=noJ49RqLXlZKf9xK8zoHhvnTd/ZxrIVauuAdM807LXnWF86jl5pdp9NUGicPU8oGMP
         9pvRg6Onob2olsz2rK6LgpZ2dRb9hiZevZDpc9TnjqMEL7uWqOKoAqFsADJlcnokgigh
         aF8avSpMO24y6Jg9wihXGSUeiPVaITyfY0k13wO3jEAO9fsYVcTHKV4XkVz3MZ8gQ+8l
         g97fOj7YGTl06/FzlKa8Ozehg0xwpWBbarmqQmxqHljBeDqXGCQ4i59z3pkSW50hdtrr
         C9kBao81NXFIUZeeDvHaH4Xx+tCmRsr/pOiBTaiG1IEnB42Q12gmq5RYkBfLE1r4xhN9
         /HZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704135; x=1798308935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j6QPp5s9v4z5GNpG6cCa/oMQhqmWJJIxnlrFTf2Nd1A=;
        b=LdRYy2lZu+Pp1YyFTvRhT6NAyVfurZaOnT5QZg3OFSxS49VWj2zdmQQ8pafKXvBql8
         zVkoKD9F38kekx8YzK8asnktig7efWeb+Cs6fOwOBCc/YlVJDpbDH2lKu6MOyv1ddjBE
         U558roIIm4m7FwX3Liigw79ha5RsiPOF2cKSUXg9hl8olxV1a6sRXRlRb13/WLkEsfpt
         YSoYB9KAwvtpmHEl1EPjXCTqb7nlC+l8+JaLz3rC9RMh/KVwxSqcLzwPYKKfGQcnqn/a
         SVgzd9LrpvkXae8DDtABIdadPlqwjFFxOUiaxc1CWrTDLihZIOA08YiqU+0XkiGqU4os
         t3kw==
X-Gm-Message-State: AB4q+uGbn8Zjcz9w9DjaU596Hpev7a5gXkM25LRtl4Wxpqr86f1BDI/r
	YgZ0qQVOx/+4AfIDe7/8JuaK0hk2zmrB9lyMf3nDmNg9fJRXSpS0Zp0BUf39jPHBNao=
X-Gm-Gg: AZFdTZfX9z5AG6UCKqLo1kEs4jDrXhelYCzDfZKVDZYHhR1TGm71jPEa7RpPugSwQZ9
	PzZSDWe3bnTT1A1ZZd5WwK3rC07ibl7GiuTu5DWNydcRiS6/5vQSOyd2Y0fs92E8UBn1AsZIOLk
	sVgfOVrsj1/Hw/246amqfSo59VTMbKth4jt3Qgs2xv9Q/Iu6+lDi/k6arT6jj1950gA2auHmngF
	R++cRIQ1/SmyKfUqMhzpISlX3FZrSJ1K9G384lKDdcOQRrlzSgWbc/wzculaGpkd2usasQQjGi0
	OtgiIPsM44neuuU0SAV+TCQD609QYTR5N4RckwZTT0v1jWg1DOwXnXFrlFUuFKFqTd5lm6IMaiz
	uHexuqDjqChIkXPyK8bum7WMiJRGO2U/OPPGlajjg8Xw6/6nNV4tvXG5fpiiuycgRJV7yUFjg9w
	pjR5rKF2/OZFgS+aEYeAfDmL1zG3taxu0abgBU6ICJmIqNVv/oc18O9sKfr7ptS4KDE9yoBuqMm
	8k9Xs2TmlJViMj428jgoNEvYPAY7AUt6//jsJGS1X44qYX/WQgCEZ6Qpx0q6V6jEa/zjxgx2Fti
	TWJj9X6sazWDgFzUJXY48xvTcUZOkavMM2lodrecSsNms1WUzqLJZ7xxXfIGVZ8TIzSa1i/qcdl
	qZ2B9WAUuzoYiCMOd7kZzSGK8+S1i3g3kJhUYMAgiVyz8WnPzCrFEXg==
X-Received: by 2002:a05:7300:3b2b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38a9a33f0a2mr3573811eec.8.1797704134927;
        Sat, 19 Dec 2026 10:15:34 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:34 -0800 (PST)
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
Subject: [RFC net-next v2 6/7] Bluetooth: RFCOMM: couple frame and control reads to their types
Date: Sat, 19 Dec 2026 10:14:22 -0800
Message-ID: <20261219181423.3038-7-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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
index 66c88390c..a8a236c9d 100644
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
+	pn = skb_pull_obj(skb, struct rfcomm_pn);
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
+		const u8 *addr = skb_pull_obj(skb, u8);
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
+	rpn = skb_pull_obj(skb, struct rfcomm_rpn);
 	if (!rpn)
 		return -EILSEQ;
 
@@ -1724,10 +1726,10 @@ rpn_out:
 
 static int rfcomm_recv_rls(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 {
-	struct rfcomm_rls *rls;
+	const struct rfcomm_rls *rls;
 	u8 dlci;
 
-	rls = skb_pull_data(skb, sizeof(*rls));
+	rls = skb_pull_obj(skb, struct rfcomm_rls);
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
+	msc = skb_pull_obj(skb, struct rfcomm_msc);
 	if (!msc)
 		return -EILSEQ;
 
@@ -1787,10 +1789,10 @@ static int rfcomm_recv_msc(struct rfcomm_session *s, int cr, struct sk_buff *skb
 
 static int rfcomm_recv_mcc(struct rfcomm_session *s, struct sk_buff *skb)
 {
-	struct rfcomm_mcc *mcc;
+	const struct rfcomm_mcc *mcc;
 	u8 type, cr, len;
 
-	mcc = skb_pull_data(skb, sizeof(*mcc));
+	mcc = skb_pull_obj(skb, struct rfcomm_mcc);
 	if (!mcc)
 		return -EILSEQ;
 
@@ -1860,7 +1862,7 @@ static int rfcomm_recv_data(struct rfcomm_session *s, u8 dlci, int pf, struct sk
 	}
 
 	if (pf && d->cfc) {
-		u8 *credits = skb_pull_data(skb, 1);
+		const u8 *credits = skb_pull_obj(skb, u8);
 
 		if (!credits)
 			goto drop;
@@ -1886,20 +1888,21 @@ drop:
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
+	hdr = skb_peek_obj(skb, struct rfcomm_hdr);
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
