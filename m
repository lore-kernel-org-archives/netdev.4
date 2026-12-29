Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587156;
	b=ClX4EPJl8tGSXODVZONs79gfv6QA87VWJ4HRVVQbTzdcK8GXB3VClzwbczT3J3EBrPTP
	 fxQVdnouXXAvY/X1IO3P9CeYmZmQlrb2xARwKsuX2pKbI9Fe/ZnbfZGLQwDYapBWG5X2h
	 6jsBpdgA+eVA5h4tsMt04hs0H0DaKNWN7Mc5B5rCNmgdilMjH9IirAW5Yd5NsmDhceEX6
	 KoEnRGAvZU/lhLMhnmr69NUtooLoJvaLwim3bVG3SDpeA6qNFAowIEGow2czlq0GS6+nE
	 dOezNu0FcjTlQVq403f7P8r0D11tqul66IVRmARI286oW93qKsNn8QLCSWRKWsJWhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
	b=o/IYDrPxTe+xt1ey6U2ft0gKDJQeEIUStERcmjoX3/8tNfQeeD6gR7DdvtmmGOf/sCSQ
	 tH9D9HS67HxUWCJ+3roE5ckHmDwGnNNDWy3YAlwnGytGNpGjBu08ytFqWANuLYGNrUa6J
	 0u/ct7Dy5gzQ/oIVCqgjTvptKwDF+YuAk1sL/xlnP2ADB59byNW5cuMYEXeba7eK8KyQk
	 CloXe/bWZn+dZha4ys8tgMuzoD5BSNdXrydcBuccejNvXrXPffM2V44Zn5xEScjDdd9Kf
	 q8H3M+cVSWrFYzUq5Kc52+LiDEyu63l0QTfFqRrJm65IbSxRd1166D/uCp3j9H7RbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0813606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0813606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56b64846dbso1209593966b.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587154; x=1799191954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=L76lDewgPnqknlhTAnLZkquJY/2cN8svuNEn/030Wsp0cgjeTTOrHv8Y1Bw4pR7G9g
         GeALILQKNPcYX7zirJRA++ZrrsfwOL+SB4thIAavYvAyHOD9VfOkrIM7cvROhbqeX2JD
         17DU3WNIlnDWX2yGDtGO9m6O8NNScSDXd2VHxI7xApfnBcY4CmQJr6FFaKwed1tcwj9D
         tQxJX7g8SwyfNIA0sFhsug1vME0hDRNc71i6jvU5l2Rws19FRT/KmDbrBwnN6RKK0Hqe
         BIfAsKsQuNRH/HdinIEr36UdZqw1iIO1bYY4E5HjOrClRqI4UyyigBqXgi3RCIpszi2G
         QuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587154; x=1799191954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=PN8h0dhhiukMk7zXdoD3zSX/Regmm1LBIpHH35p+97SP3zJfuxntJGO2HauQhx9iGU
         CT5T24d/48JuaqFtHdoiDCkw1oZ+ZROL81gyAAipkpcKm1mFRReP3PR6pKJ7Brc67osN
         wvNhpeQwGbdqEkDetW3Q3Xf16YVPl9+3IUeAn6yJCbmWfyL6CKIfdPVdhLTyPwym52sg
         9H8lH1/7zEx4dLSz9mVtpOUU4auibciORXmOa2g5IFz9MOJ3081zSiaXT/jc2d7DUmOC
         YaDqlT0OHqNEHRvb25iL2wa8GkQrdKClHixodlDy0DenD0YJr9MuryhtWJ1U70SVZQCm
         fpOQ==
X-Forwarded-Encrypted: i=1; AL+hErE4VlEDZLQq0y7cd4JcUBac8VK3Z0KXKyhs+6Y3jIuCQ/AcIz3BAgEiJiQlf+alyuiHCAy2y7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0W+YqYVgWAmzyZvNOKGl6WYW/DFZSB/a7JVR8DEMLJozGB9EE
	TfZ0VKPbrf8BTwDW/np3bdG0lpX2peAm8NXFMHMthKVecStE0OELHpuh
X-Gm-Gg: AZFdTZc5WbMZUJga1g2wiyJs87XxxhYJra5koHGnDbeAktLo9Ss9+I8XlP1TZjrM9SN
	4mnPTNbUihF38s4+LWaZVPdQ7YZb2bAZy6zzgYgZ5aFl8fsxhDKdEpOEq0pDrjete2qhdWI//BY
	PDJ6IX+nGb+/guN7nXfs4TtCliqvdSz2u9ErgMLNQye2VmpzMYFtRngQbyvTvfz+NhpoxYlS8lZ
	bSyUjtkenDu7PeDG05CNp43mlXXjZ69G7lB9rczcnH2oJokol7x3TM6xkIiUvvVacpELsuTYe8W
	4HKhlVEjo48LvlipreCNgP9UB2wuLx4+bPaEJu2Y2eFmez7HYBpE0ApcjXDS6dbfDCc6MFKSfiy
	gKASoQ6qr3k6/8NiwoBEF9V8SSnb67OPQzZC5mhobQEwLaGDIRdeBGB8eMBCUuxJKPHXFHMXvVR
	Qse1jua9GkdnlGQ558PaklzPEn7edK2zTgfaZJ7rVmosJh6YMKH4iZ6eDsRealeRDhppE+Ii0wh
	2R+LbKmeaBCz6/NXP+4dV/tUDFX9f/mcWgoXndFUvdE1eHDKqx9vrV+yeLqNK5LXcRLrPH8XRqK
	OYlHoNh2JffF1+HGlZHETOs/aKd8XhOeCjpQLpMXKLZqKAXAQZzeH7eenW9MBI1RcIq84N6rWM5
	eFb2JsWWZpJ4KJEuuPjf7tfPDAimSuoCviVK6g6s2mJY2JiJKJJwkYAxnCQJ2V/6WpL79OfIPgd
	zG1guPwkMYspBfCXsnzW611X6Mm8vrdY+yzNcIJQSk
X-Received: by 2002:a17:907:3d52:b0:c55:1e95:d68 with SMTP id a640c23a62f3a-c59ea827582mr1510620266b.23.1798587154140;
        Tue, 29 Dec 2026 15:32:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddf3sm914069566b.72.2026.12.29.15.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:32:33 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in bpf_xdp_get_xfrm_state()
Date: Wed, 30 Dec 2026 02:32:25 +0300
Message-Id: <20261229233225.1738174-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The opts argument of bpf_xdp_get_xfrm_state() can point to a BPF map
value that another CPU or user space may modify concurrently.  The
kfunc reads opts->netns_id separately when acquiring the network
namespace reference (get_net_ns_by_id()) and when releasing it
(put_net()):

	if (opts->netns_id >= 0) {
		net = get_net_ns_by_id(net, opts->netns_id);
		...
	}
	x = xfrm_state_lookup(...);
	if (opts->netns_id >= 0)
		put_net(net);

A concurrent write that flips netns_id between the two reads unbalances
the get/put pair:

	CPU 0                                  CPU 1
	read opts->netns_id (-1)
	skip get_net_ns_by_id()
	                                       write opts->netns_id (id)
	read opts->netns_id (id)
	put_net(net)  /* no matching get */

The unmatched put_net() drops a reference the kfunc never took on
dev_net(xdp->rxq->dev); repeating it can destroy a live namespace and
crash later users.  The reverse transition leaks a reference.

This is the same bug class fixed for the conntrack kfuncs in commit
fdeba03fea78 ("bpf: Fix netns reference imbalance in conntrack kfuncs");
that fix did not cover xfrm.

Snapshot every input field of opts once (READ_ONCE(), and a single copy
of daddr) before validating or using it, so the netns_id used for the
get is identical to the one used for the put and the lookup inputs stay
stable for the invocation.

Found by my audit of the kfunc set with AI assistance; analysed and
fixed by me. I have not reproduced this on a live kernel; the report
rests on the source defect and the conntrack precedent above.

Fixes: 8f0ec8c68175 ("bpf: xfrm: Add bpf_xdp_get_xfrm_state() kfunc")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 net/xfrm/xfrm_state_bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_state_bpf.c b/net/xfrm/xfrm_state_bpf.c
index 4180c317f9bc..5cb9e6056d9d 100644
--- a/net/xfrm/xfrm_state_bpf.c
+++ b/net/xfrm/xfrm_state_bpf.c
@@ -67,6 +67,12 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 	struct xdp_buff *xdp = (struct xdp_buff *)ctx;
 	struct net *net = dev_net(xdp->rxq->dev);
 	struct xfrm_state *x;
+	s32 netns_id;
+	u32 mark;
+	xfrm_address_t daddr;
+	__be32 spi;
+	u8 proto;
+	u16 family;
 
 	if (opts__sz < sizeof(opts->error))
 		return NULL;
@@ -76,23 +82,38 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 		return NULL;
 	}
 
-	if (unlikely(opts->netns_id < BPF_F_CURRENT_NETNS)) {
+	/*
+	 * opts may live in a BPF map value that another CPU or user space can
+	 * modify concurrently. Snapshot every input field once so that the
+	 * netns_id used to acquire the namespace reference is the same value
+	 * used to release it; reading opts->netns_id separately for the get
+	 * and the put lets a concurrent writer unbalance the pair and underflow
+	 * the netns refcount. Same class as commit fdeba03fea78 ("bpf: Fix
+	 * netns reference imbalance in conntrack kfuncs").
+	 */
+	netns_id = READ_ONCE(opts->netns_id);
+	mark = READ_ONCE(opts->mark);
+	memcpy(&daddr, &opts->daddr, sizeof(daddr));
+	spi = READ_ONCE(opts->spi);
+	proto = READ_ONCE(opts->proto);
+	family = READ_ONCE(opts->family);
+
+	if (unlikely(netns_id < BPF_F_CURRENT_NETNS)) {
 		opts->error = -EINVAL;
 		return NULL;
 	}
 
-	if (opts->netns_id >= 0) {
-		net = get_net_ns_by_id(net, opts->netns_id);
+	if (netns_id >= 0) {
+		net = get_net_ns_by_id(net, netns_id);
 		if (unlikely(!net)) {
 			opts->error = -ENONET;
 			return NULL;
 		}
 	}
 
-	x = xfrm_state_lookup(net, opts->mark, &opts->daddr, opts->spi,
-			      opts->proto, opts->family);
+	x = xfrm_state_lookup(net, mark, &daddr, spi, proto, family);
 
-	if (opts->netns_id >= 0)
+	if (netns_id >= 0)
 		put_net(net);
 	if (!x)
 		opts->error = -ENOENT;
