Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196434;
	b=Qz0UT3yFaPRkqw1E+lVnEesuZO8ktolFxCRmeQTPGMFCGn4sqfFZe795KVh3EFIc2DQq
	 vZX1kAJ2udcnfhpqncYf6hwSK24IPVUNv9/S3hyCI7irim2ttNi65CZocPIOqsc0DzrRT
	 yCPZmnQO1IvgGJw73L9m42b6pzknU6WbIQOxdYE9Ueb9XORvcTEqWABN7x1CXmn1Jmgh3
	 jZMU1j5Ylql6pXKRaYUH0GHnChGztTiba08yPG2hGHyeKDW5PzcuMCpspa07qRRU0GLJH
	 EXgVJ2MD64XQoRnd2wwV8TtTYDnaT6f2JfE/aBF4knGrTYa8Q+jx0eIlWJwbXzb5ZsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKrzWFamYsjCncwNqwaL1NRoNfHihd+sa+UeYvXapeU=;
	b=IOuW8Yq9QVo3iNoC7qB1Br0RWWEKzgIFu+afw3BYl9RoKtTP1+eiAxBlSbLm/mzDZxLR
	 TcipUF2u3XmEaBHbfTCVblNU+RR1xT7PO/ra4Z8kRIV7pIKCvlnArcsr4iO2H9KQA7ic+
	 Ddzn0S+gYG+3EwvGECKOlTnFLkvZ1fbSWy6riXe5K8TUK5c4fCbd4rmmL9I9ruebEvfFQ
	 jkBJo2D8eSgEqfALKL+070EWv8xqAt0z3qXFo+++WOSV2Qh047vUYbXVRoFO0ICzsdnf5
	 IMyrcyLmhS/8b5EWFI/8ITwy010GcNiwy/lMOhpV2mY14pPNOiLRih8OAbx4hN+6Z9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=N6uINJ6y;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F5F606A695
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F5F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=N6uINJ6y
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1586438f8f.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196432; x=1797801232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKrzWFamYsjCncwNqwaL1NRoNfHihd+sa+UeYvXapeU=;
        b=N6uINJ6yNcHyFC5oGoWS2ombpGe3LILBMun7GnxT3qJhq3dvVwILHX+6iLnXoXcsja
         MYyaWoxhCFGpmfItfFxcKGirz+xNdGp2GcIB+QhS9sJwgluT5Atl6HT31WL+JpMZGHpI
         apNyHCnbw0RDgpE2WdD7mfDqBP/KzYIBqju1xIjEmGYmKXT/WJbxRJcrZ1KUmVq0VVPe
         go5G1Uapg5MsU/WGzvl83ZDOLTcQl/YH9XnTwHuK0NT5kQs43UP4dp5poHWLKnDjIqrA
         v2UezvYPtL/v/7dTrOUfL/kC1IikXByCNuaS/iaaWcqTtHckO7VPDNRNrQiT+eHcvmAd
         ohWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196432; x=1797801232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKrzWFamYsjCncwNqwaL1NRoNfHihd+sa+UeYvXapeU=;
        b=qM4LSK4jPnGro0jlKLuxDkV6BBRnHC11ShVpgEg60WA1Ii8Ybdfb31L1iDMZYQPLDB
         tztl0VnETzJn9ppU7qsKxrF//FMMmzpdGax4U2S/ZXXvRuNc7D6/TItGhlHtXdNQG02n
         oUmpWo0gyhBuaeSxi2f2ZAVs3080PB9RgxiKbEQhVioqckUgJNG18ZrDAxi9fgOx81wf
         tYu6tMtVIgWbgubeS42uKoUEtsR46wb0TpSJs7i7lIeaaxvh5+8SbuI+RsZ7MnMI/a9b
         MhfeBsxR3Py95RCR5Q/j62rj6eUM4LjQ2en2jAdDrC7AhUAriyHQvucWRRnWh62n70Oh
         QWOw==
X-Forwarded-Encrypted: i=1; AL+hErGHyFe2J9ER/vUVdoDcwQ4119+bU28K9+cBRyk34CPpOEGZqAS7TfxO+Zw5zVXSJC/fDC1hxPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkGhFaCOlx4jaL/97a1SQEwjuH0y6dRJaRWdN9WEKKpKt+tRzb
	ag3Y1+HOjkUkEul89ScGbna0q1qYkXJ8TwdKsWoV4Zcv8UXTP7Ffou3vBQDLS1U+scs=
X-Gm-Gg: AZFdTZc/2b5vk5mRpRJmIZ1jiqWghOsqq/pirMe9Cb39uAyy0yAUtTPZVqtrHqI2/My
	2iZh7z4BNMqw1jH8keaRVPQz+P0v7U8nxQ9efoTDx+Ul1noF/7h5QXvi2sKn7Ld1ACbzzjyzoP3
	4lSBwh/n7Td2EjQ6CsLp8igTU2YcU2kmMCuihFeZsrZNM3zNxLWdy1Mus1rn5V+QMQO4yjRiG0b
	IZ9Sh681CM4lW1dAdwEiEIMWv96Wjunt7rfsfnKo4c5GDTCTGoWlpUtFcPRHO3rop837o+Ee2lE
	64/BVdotOI3gWd9ZA0s1+LKtHyrrSm47cEGL0bnyG2lQEStmR+iH5x/Jdy+XAq58j7qRx3obwcX
	oZRBQajvFxQ7nR6AQ2oBJ+ALxslGf1lbIPVbqSZ68mZLrA6fYiMUSo4bLPd4M2wCvJTOJGdOFMS
	y07ikdWA9u607BaVDKXVyjWLtIbHrXbUU2S7muvkgrkt97XYnLMI8PRex/0LuryujunUw5LyOKj
	K2b+oHT6dHgMlADqtXnR4dTrrtqDFCO1tyNS+qhpPl7j5ticjLYJt80LEWcm32uX/bul3UWLxVD
	Dcgzi8D7figCuwrYyi1vKKixXFIaMOVz2pFr6s289IfVnHEDiiM=
X-Received: by 2002:a5d:6f01:0:b0:4e5:3ff8:841c with SMTP id ffacd0b85a97d-4e53ff886fcmr8727286f8f.31.1797196432322;
        Sun, 13 Dec 2026 13:13:52 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64d2612easm5911811f8f.49.2026.12.13.13.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:50 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 06/12] net: run the legacy XDP program after multi links
Date: Sun, 13 Dec 2026 23:13:28 +0200
Message-ID: <20261213211334.3483437-7-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Let the legacy program, attached through netlink or a BPF_XDP link,
share a device and mode with multi links instead of failing with
EBUSY. It runs after the links and keeps its verdict semantics:
whatever it returns is the final verdict, including a return value
equal to XDP_NEXT, which drivers treat as an invalid action. A program
cannot be both a multi link and the legacy program of the same mode,
and its native fragment support must match the chain.

While multi links are attached, attaching, replacing or removing the
legacy program only changes the program the wrapper runs at the tail,
which is registered in the XDP dispatcher like the members, and does
not call the driver. The first multi link attached next to a legacy
program installs the wrapper in its place, with the legacy program at
the tail. When the last multi link goes, the legacy program is
installed in place of the wrapper again; if the driver refuses, the
wrapper keeps running the legacy program alone until the next change
of the legacy program installs it directly. Releasing the BPF_XDP link
of the legacy program cannot fail either, so a driver that refuses to
remove the wrapper then leaves it running an empty chain, as on
release of the last multi link.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Run the legacy program from an RCU tail pointer that the wrapper
   calls after the members, registered in the XDP dispatcher like
   them, as the member snapshots are gone (patch 5)
 - Reinstall the legacy program when the last multi link goes, and keep
   the wrapper, with a warning, only if the driver refuses it; the next
   change of the legacy program then installs it directly. A device
   that once had multi links kept the wrapper, paying an extra hop per
   packet and a dispatcher slot, and in generic mode the legacy program
   lost its fragment support. Packets still in the old wrapper run the
   legacy program as well (sashiko)

Notes to Sashiko:
 - XDP_FLAGS_UPDATE_IF_NOEXIST succeeds with multi links attached and no
   legacy program. By design: the flags only apply to the legacy
   program, which replaces nothing; documented in xdp-multi.rst
   (patch 12).
 - A driver refusing to remove the wrapper on release of the legacy
   program's BPF_XDP link keeps running it with an empty chain while
   the chain state is freed, as for the last multi link.
 - A netlink XDP detach with only multi links attached succeeds and
   leaves the chain running. By design, see the previous patch;
   documented in xdp-multi.rst (patch 12).
 - Updating the legacy program's BPF_XDP link while a chain exists
   does not run dev_xdp_check_upper(), as without a chain. Netlink
   attach checks it in dev_xdp_attach() before xdp_mprog_set_legacy().
 - A generic chain runs on linear packets, so a fragment capable legacy
   program sees linear packets while multi links share its device. By
   design and documented in xdp-multi.rst (patch 12); the legacy program
   gets its fragment support back when it is reinstalled on the last
   detach.
 - If the driver refuses the legacy program on the last detach, the
   wrapper keeps running it as the only program until the next change
   of the legacy program installs that directly or a legacy detach
   removes the wrapper. A new multi link joins that chain.
---
 net/core/dev.c       |  21 ++++----
 net/core/xdp_mprog.c | 120 +++++++++++++++++++++++++++++++++++++++----
 net/core/xdp_mprog.h |  21 +++++++-
 3 files changed, 141 insertions(+), 21 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 13cb2aea80d2..8f6baad7424d 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10705,14 +10705,15 @@ int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
 static void dev_xdp_uninstall(struct net_device *dev)
 {
 	struct bpf_xdp_link *link;
-	struct bpf_prog *prog;
 	enum bpf_xdp_mode mode;
+	struct bpf_prog *prog;
 	bpf_op_t bpf_op;
+	bool multi;
 
 	ASSERT_RTNL();
 
 	for (mode = XDP_MODE_SKB; mode < __MAX_XDP_MODE; mode++) {
-		xdp_mprog_destroy(dev, mode);
+		multi = xdp_mprog_destroy(dev, mode);
 		prog = dev_xdp_prog(dev, mode);
 		if (!prog)
 			continue;
@@ -10721,7 +10722,9 @@ static void dev_xdp_uninstall(struct net_device *dev)
 		if (!bpf_op)
 			continue;
 
-		WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+		if (!multi)
+			WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0,
+						NULL));
 
 		/* auto-detach link from net device */
 		link = dev_xdp_link(dev, mode);
@@ -10756,11 +10759,8 @@ static int dev_xdp_replace_legacy(struct net_device *dev,
 {
 	bpf_op_t bpf_op;
 
-	if (dev_xdp_mprog(dev, mode)) {
-		NL_SET_ERR_MSG(extack,
-			       "Can't attach an XDP program while XDP multi links are attached");
-		return -EBUSY;
-	}
+	if (dev_xdp_mprog(dev, mode))
+		return xdp_mprog_set_legacy(dev, mode, prog, extack);
 
 	bpf_op = dev_xdp_bpf_op(dev, mode);
 	if (!bpf_op) {
@@ -10876,7 +10876,10 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
+	if (dev_xdp_mprog(dev, mode))
+		xdp_mprog_release_legacy(dev, mode);
+	else
+		WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index e29683196dce..99dc494b5e26 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -12,6 +12,7 @@
 
 struct xdp_mprog {
 	struct bpf_mprog_entry __rcu *entry;
+	struct bpf_prog __rcu *legacy;
 	struct bpf_mprog_bundle bundle;
 	struct bpf_prog *wrapper;
 };
@@ -46,6 +47,9 @@ static unsigned int xdp_mprog_run(const void *ctx, const struct bpf_insn *insns)
 		if (act != XDP_NEXT)
 			return act;
 	}
+	prog = rcu_dereference_check(chain->legacy, rcu_read_lock_bh_held());
+	if (prog)
+		return __bpf_prog_run(prog, ctx, BPF_DISPATCHER_FUNC(xdp));
 	return XDP_PASS;
 }
 
@@ -105,8 +109,17 @@ static void xdp_mprog_commit(struct xdp_mprog *chain,
 	bpf_mprog_commit(entry);
 }
 
+static void xdp_mprog_set_tail(struct xdp_mprog *chain, struct bpf_prog *legacy)
+{
+	struct bpf_prog *old;
+
+	old = rcu_replace_pointer_rtnl(chain->legacy, legacy);
+	bpf_prog_change_xdp(old, legacy);
+}
+
 static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			     struct xdp_mprog *chain, struct bpf_prog *prog,
+			     struct bpf_prog *legacy,
 			     struct netlink_ext_ack *extack)
 {
 	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
@@ -115,10 +128,12 @@ static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
 
 	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
 					    prog->aux->xdp_has_frags;
+	RCU_INIT_POINTER(chain->legacy, legacy);
 	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
 			    flags, chain->wrapper);
 	if (err)
 		return err;
+	bpf_prog_change_xdp(NULL, legacy);
 	dev->xdp_state[mode].mprog = chain;
 	return 0;
 }
@@ -155,6 +170,7 @@ static void xdp_mprog_remove(struct net_device *dev, enum bpf_xdp_mode mode,
 {
 	if (xdp_mprog_uninstall(dev, mode, NULL))
 		bpf_prog_change_xdp(chain->wrapper, NULL);
+	xdp_mprog_set_tail(chain, NULL);
 	xdp_mprog_free(dev, mode, chain);
 }
 
@@ -163,6 +179,7 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 			      struct netlink_ext_ack *extack)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_prog *peer;
 	int err;
 
 	err = dev_xdp_validate(dev, mode, extack, prog);
@@ -170,10 +187,13 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 		return err;
 
 	/* The installed wrapper fixes the driver's fragment capability even
-	 * when replacing the only member
+	 * when replacing the only member. Without a chain the first member
+	 * must match the legacy program, which is reinstalled in the
+	 * wrapper's place when the last member goes away
 	 */
-	if (mode == XDP_MODE_DRV && chain &&
-	    chain->wrapper->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
+	peer = chain ? chain->wrapper : dev_xdp_prog(dev, mode);
+	if (mode == XDP_MODE_DRV && peer &&
+	    peer->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
 		NL_SET_ERR_MSG(extack,
 			       "Native XDP chain requires matching fragment support");
 		return -EINVAL;
@@ -189,6 +209,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	struct bpf_mprog_entry *entry, *entry_new;
 	struct bpf_prog *prog = link->link.prog;
 	u32 flags = attr->link_create.flags;
+	struct bpf_prog *legacy;
 	struct xdp_mprog *chain;
 	bool new_chain;
 	int err;
@@ -215,10 +236,11 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 		return -EINVAL;
 	}
 
-	if (dev_xdp_prog(dev, mode)) {
+	legacy = dev_xdp_prog(dev, mode);
+	if (prog == legacy) {
 		NL_SET_ERR_MSG(extack,
-			       "Can't attach XDP multi link while an XDP program is attached");
-		return -EBUSY;
+			       "Program is already attached as the legacy XDP program");
+		return -EEXIST;
 	}
 	err = xdp_mprog_validate(dev, mode, prog, extack);
 	if (err)
@@ -243,7 +265,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 		goto out_free;
 	xdp_mprog_commit(chain, entry, entry_new);
 	if (new_chain) {
-		err = xdp_mprog_install(dev, mode, chain, prog, extack);
+		err = xdp_mprog_install(dev, mode, chain, prog, legacy, extack);
 		if (err)
 			goto out_free;
 	}
@@ -256,11 +278,30 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	return err;
 }
 
+static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode mode,
+			       struct xdp_mprog *chain, struct bpf_prog *prog,
+			       struct netlink_ext_ack *extack)
+{
+	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
+					   XDP_FLAGS_DRV_MODE;
+	int err;
+
+	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack, flags,
+			    prog);
+	if (err)
+		return err;
+	bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL);
+	xdp_mprog_free(dev, mode, chain);
+	return 0;
+}
+
 void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry, *entry_new;
+	struct bpf_prog *legacy;
+	int err;
 
 	if (WARN_ON_ONCE(!chain))
 		return;
@@ -271,8 +312,18 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 
 	xdp_mprog_commit(chain, entry, entry_new);
 	bpf_prog_change_xdp(link->link.prog, NULL);
-	if (!bpf_mprog_total(entry_new))
+	if (bpf_mprog_total(entry_new))
+		return;
+	legacy = dev_xdp_prog(dev, mode);
+	if (!legacy) {
 		xdp_mprog_remove(dev, mode, chain);
+		return;
+	}
+	err = xdp_mprog_reinstall(dev, mode, chain, legacy, NULL);
+	if (err)
+		netdev_warn(dev,
+			    "Failed to reinstall the legacy XDP program: %d\n",
+			    err);
 }
 
 int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
@@ -281,8 +332,12 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry, *entry_new;
+	struct bpf_prog *legacy;
 	int err;
 
+	legacy = dev_xdp_prog(dev, mode);
+	if (prog == legacy)
+		return -EEXIST;
 	err = xdp_mprog_validate(dev, mode, prog, NULL);
 	if (err)
 		return err;
@@ -297,7 +352,51 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 	return 0;
 }
 
-void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
+int xdp_mprog_set_legacy(struct net_device *dev, enum bpf_xdp_mode mode,
+			 struct bpf_prog *prog, struct netlink_ext_ack *extack)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_mprog_entry *entry;
+	int err;
+
+	entry = rtnl_dereference(chain->entry);
+	if (!bpf_mprog_total(entry)) {
+		if (prog)
+			return xdp_mprog_reinstall(dev, mode, chain, prog,
+						   extack);
+		err = xdp_mprog_uninstall(dev, mode, extack);
+		if (!err) {
+			xdp_mprog_set_tail(chain, NULL);
+			xdp_mprog_free(dev, mode, chain);
+		}
+		return err;
+	}
+	if (prog) {
+		if (bpf_mprog_exists(entry, prog)) {
+			NL_SET_ERR_MSG(extack,
+				       "Program is already attached as an XDP multi link");
+			return -EEXIST;
+		}
+		err = xdp_mprog_validate(dev, mode, prog, extack);
+		if (err)
+			return err;
+	}
+	xdp_mprog_set_tail(chain, prog);
+	return 0;
+}
+
+void xdp_mprog_release_legacy(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+
+	if (!bpf_mprog_total(rtnl_dereference(chain->entry))) {
+		xdp_mprog_remove(dev, mode, chain);
+		return;
+	}
+	xdp_mprog_set_tail(chain, NULL);
+}
+
+bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry;
@@ -307,7 +406,7 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	struct bpf_tuple tuple;
 
 	if (!chain)
-		return;
+		return false;
 
 	entry = rtnl_dereference(chain->entry);
 	bpf_mprog_foreach_tuple(entry, fp, cp, tuple) {
@@ -315,4 +414,5 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 		link->dev = NULL;
 	}
 	xdp_mprog_remove(dev, mode, chain);
+	return true;
 }
diff --git a/net/core/xdp_mprog.h b/net/core/xdp_mprog.h
index 74de28f7ac6b..0e6dd2be15f5 100644
--- a/net/core/xdp_mprog.h
+++ b/net/core/xdp_mprog.h
@@ -34,7 +34,10 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link);
 int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 			  struct bpf_prog *prog);
-void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode);
+int xdp_mprog_set_legacy(struct net_device *dev, enum bpf_xdp_mode mode,
+			 struct bpf_prog *prog, struct netlink_ext_ack *extack);
+void xdp_mprog_release_legacy(struct net_device *dev, enum bpf_xdp_mode mode);
+bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode);
 #else
 static inline struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
 {
@@ -66,9 +69,23 @@ static inline int xdp_mprog_update_link(struct net_device *dev,
 	return -EOPNOTSUPP;
 }
 
-static inline void xdp_mprog_destroy(struct net_device *dev,
+static inline int xdp_mprog_set_legacy(struct net_device *dev,
+				       enum bpf_xdp_mode mode,
+				       struct bpf_prog *prog,
+				       struct netlink_ext_ack *extack)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void xdp_mprog_release_legacy(struct net_device *dev,
+					    enum bpf_xdp_mode mode)
+{
+}
+
+static inline bool xdp_mprog_destroy(struct net_device *dev,
 				     enum bpf_xdp_mode mode)
 {
+	return false;
 }
 #endif
 
-- 
2.47.3

