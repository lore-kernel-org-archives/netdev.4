Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992511;
	b=l3qAn0qHG3VHKZfxbaJmssFTno+I+yuHu4cVpygwfSVKhN/v3QR9eV0w3ZFEo+HzDYqc
	 CFK9JRKJ3VTnT0eg1DTuZJpp2l3fOjPUa+rL0i2XEb1EqJjmJzCNlrEYe9Ql9Na80lFpL
	 nL97WPwBFbX4HT3i3aPSqeT/pBzFLTXF4PciKNynNDpu32vfw631eZzoFCgF25xHpxR3j
	 1IzAhzmyPKDnP+FxywX+3U2vxid8AtVNoHLGE14ycebgMackjhjvtfDnepizf19niei2P
	 tupjYaiE9KQ7aiOieiwv120G+rB2bCguYAbhkOYVUOVyh99dQpBKbA3j8oHpL/4y0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3WmFdK6HrE6XSsd2wABiwwEzPS4pe5Pc6ESyB6nTESo=;
	b=JOFMO0ws7h2H0sWMsiL1etTkYC+fZr6UGjJUWF5Tzxe4xgWV20JgG6P92jhzYYzlvZWV
	 ny+tleWIyS02r2LVYN6Kpx6Mpw7SC0D5Nx2UcJ6LlBdZY+yI3PKKF/7HlgAtmH+iXh0F+
	 9RlfgUaVxH1Z5U17DLEZ+cX8+btgH9iUytGbHIhvap3Awv+yamZra/ouaC+3WKuevq34Z
	 rjs599sDvQQt6yoyw8Exyxtw15Rai1h0kOysgArNKqe+Tp9PEkg8gVCcKT/yURenbFWFT
	 bxfGCHX4E5jJmPw7XOGgBe7/VJWXCk9EXzlhHa3Ex3PaiFMuB3qgtSS7xIy+WUzNFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LjDEc6sc;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387E0606A69F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387E0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LjDEc6sc
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so607582f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992509; x=1797597309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WmFdK6HrE6XSsd2wABiwwEzPS4pe5Pc6ESyB6nTESo=;
        b=LjDEc6sc6Q1T6xzHR14pteMye3UIIJO492MU5RcGgUrHHjdkHZ1n9/PmCnCM/4T7uU
         IfHyOd3FeYwVtHsf8JLL7Vts93e/P/wf5/fbL/+rIL/OoTTWC4Cq8UzeHTTbwkEO9gMy
         iH/rZePsq0E7BWmvffh9lirScPV2wtOWEIdtvRH0fm6PjvW72SNVpeVusVXnUZ/8YRjA
         hBmS8/3WjA3bfDf/m8jDiymIcPq75BEeaw0dZRCeIF3tVk+MeKYiJfNwBF3bmdrjyMGa
         MxFarUoYOc2L2iS37Cuyrk6FMb5qnYMOTw1C4JCjiVu+qVfxprfhdaNpUev6v8V+eJ4K
         m/aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992509; x=1797597309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3WmFdK6HrE6XSsd2wABiwwEzPS4pe5Pc6ESyB6nTESo=;
        b=RfJjqU5o0JEaDLGiGs6OCNpjBxsviXV3PApvomMafPeQ6IR4yBFndvmNcs1WHAfXAn
         w0Inlb95FX3f4cvCCBDo/9WIvqAYR5JgX1liqD7lkefUHK/pT5wUUU3nHt3DS6DuQdEV
         WKZ/fHOHms0PjLT69UiSgnBxL3VoCUS653Qy71PAP2p3Rna8gYipPJFM5HmdIvuYrRvC
         RVSHoLSaJBxeVqMrvFEEb3kSBUQ2F9l8sQccAiXvdAXj6LFsa0kFJegNie/lKZ4K+0AE
         TScC/AdD04gVqYHAwkqCDfRlwCH+sd3blve3kzeIt+kMJsA4eY8zOFHO+k2+0Nqdk5dZ
         QulQ==
X-Forwarded-Encrypted: i=1; AL+hErGn1XCpGRBLICszTUPeMzZPxT8RE4SInZA+wsM2eWc+CmAfPIZOWkuQbqsmBECq6YjgbF4UNZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt0AZ6arsWKbay8rTV3kPdzc4dKs8fKa+kLCXOztNv4t6EswRV
	ZVNvgYmCmIjzgCOxRhOkoO3aOalDDV7bpxWZDlF7ec+eN5CDjvn9GoN17f3QglbsflY=
X-Gm-Gg: AZFdTZeHP75DOzacaBpw0/eCvRyMaZDiNVsW8DUAzV9s5tCYCour+1w6kZeBUBn2Ldr
	Te4UY49B1g9baTsEkfIhX71ngqcBdbXtDZF6xnJYIV6U0wRORhau3Tu+gOQqT14mWljunv0U4CF
	hGMqsbNKBrBttOJCr6HYdCeJHYKUEsBZQk+SGo4Ah7uUJGIi7mUpcs98SfzwzIN4YphFp2norIw
	E2t7z1BA1GrJ3mfqC08iHEl078wToguGHlz/mnOLM7/AvWtOH9ezCzKDseJCLHaQR+P+R8cx4Z4
	V5AePsRvU/OxNpBjVKdTlmEJ3WrV+8R85KRDnpGn5siqfC3FkNIlpKymkPTdJVSeqO+SrYSlhh/
	XgQnG6IuBSiW3mBh/y0Cy5epD6xsJlBTdPR4Y5OVL9NEq/uqeGJfzH10zLfyFvbB6KAGROvLLSY
	HPMM4wIULoiOK01dFENQnc83m4QMyAoRLELMPMaaxf/yIGK0YLf25Ct4tXKG6AIqJuUI5eXxMKj
	uHUYuGyzSdenB0qL94NiQ/p4uiZWGaU9/4En71P2CkFgWMUwYQfUV5wb0Ma4I8/6PiEO6oKUXrt
	ZYyxmX6AxmgWz+x+WYJpnu0pB8atCq0XEOj+wc2hpInbbdM5J7U=
X-Received: by 2002:a05:6000:2482:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4e33e3b6b4dmr4654128f8f.31.1796992509431;
        Fri, 11 Dec 2026 04:35:09 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341f72807sm4891824f8f.30.2026.12.11.04.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:08 -0800 (PST)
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
Subject: [PATCH bpf-next 08/15] net: run the legacy XDP program after multi links
Date: Fri, 11 Dec 2026 14:30:37 +0200
Message-ID: <20261211123044.4037985-9-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

While a chain is installed, attaching, replacing or removing the legacy
program only rebuilds the snapshot and does not call the driver. The
first multi link attached next to a legacy program installs the wrapper
in its place, with the legacy program at the tail. The wrapper now
stays installed until the last link and the legacy program are gone.
Releasing the BPF_XDP link of the legacy program cannot fail either, so
a driver that refuses to remove the wrapper then leaves it running an
empty snapshot, as on release of the last multi link.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - XDP_FLAGS_UPDATE_IF_NOEXIST succeeds with multi links attached and
   no legacy program. By design: the flags only apply to the legacy
   program, which replaces nothing; documented in xdp-multi.rst.
 - A driver refusing to remove the wrapper on release of the legacy
   program's BPF_XDP link leaves an empty chain installed, as for the
   last multi link. Attaching and detaching again retries the removal.
 - A netlink XDP detach with only multi links attached succeeds and
   leaves the chain running. By design, see the previous patch;
   documented in xdp-multi.rst.
 - Updating the legacy program's BPF_XDP link while a chain exists
   does not run dev_xdp_check_upper(), as without a chain. Netlink
   attach checks it in dev_xdp_attach() before xdp_mprog_set_legacy().

 net/core/dev.c       | 21 ++++++-----
 net/core/xdp_mprog.c | 90 ++++++++++++++++++++++++++++++++++++--------
 net/core/xdp_mprog.h | 21 ++++++++++-
 3 files changed, 106 insertions(+), 26 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 6a11b4c85861..31d0fd57bec1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10699,14 +10699,15 @@ int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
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
@@ -10715,7 +10716,9 @@ static void dev_xdp_uninstall(struct net_device *dev)
 		if (!bpf_op)
 			continue;
 
-		WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+		if (!multi)
+			WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0,
+						NULL));
 
 		/* auto-detach link from net device */
 		link = dev_xdp_link(dev, mode);
@@ -10750,11 +10753,8 @@ static int dev_xdp_replace_legacy(struct net_device *dev,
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
@@ -10870,7 +10870,10 @@ static int dev_xdp_detach_link(struct net_device *dev,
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
index bc59e6045b0b..b03f71574667 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -13,6 +13,7 @@ struct xdp_mprog_snapshot {
 	struct bpf_prog *progs[BPF_MPROG_MAX];
 	struct bpf_prog *image;
 	u32 count;
+	u32 end;
 };
 
 struct xdp_mprog {
@@ -23,7 +24,9 @@ struct xdp_mprog {
 	struct bpf_prog *wrapper;
 };
 
-static const struct xdp_mprog_snapshot xdp_mprog_empty;
+static const struct xdp_mprog_snapshot xdp_mprog_empty = {
+	.end = XDP_PASS,
+};
 
 static unsigned int xdp_mprog_offset(void)
 {
@@ -57,7 +60,7 @@ static unsigned int xdp_mprog_run(const void *ctx, const struct bpf_insn *insns)
 			return act;
 		xdp_clear_redirect();
 	}
-	return XDP_PASS;
+	return snapshot->end;
 }
 
 struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
@@ -90,13 +93,13 @@ static struct xdp_mprog *xdp_mprog_alloc(void)
 }
 
 static struct xdp_mprog_snapshot *
-xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry)
+xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry,
+			 struct bpf_prog *legacy)
 {
 	const struct xdp_mprog_snapshot *old = rtnl_dereference(chain->active);
 	struct bpf_mprog_jit_opts opts = {
 		.on_next = xdp_clear_redirect,
 		.next = XDP_NEXT,
-		.end = XDP_PASS,
 	};
 	struct xdp_mprog_snapshot *next;
 	const struct bpf_mprog_fp *fp;
@@ -106,6 +109,13 @@ xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry)
 	next->count = 0;
 	bpf_mprog_foreach_prog(entry, fp, prog)
 		next->progs[next->count++] = prog;
+	if (legacy)
+		next->progs[next->count++] = legacy;
+	/* Preserve legacy verdicts, including an invalid return value that
+	 * happens to equal XDP_NEXT
+	 */
+	next->end = legacy ? XDP_NEXT : XDP_PASS;
+	opts.end = next->end;
 	next->image = bpf_mprog_compile(next->progs, next->count, &opts);
 	return next;
 }
@@ -183,6 +193,7 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 			      struct netlink_ext_ack *extack)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_prog *peer;
 	int err;
 
 	err = dev_xdp_validate(dev, mode, extack, prog);
@@ -192,8 +203,9 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 	/* The installed wrapper fixes the driver's fragment capability even
 	 * when replacing the only member
 	 */
-	if (mode == XDP_MODE_DRV && chain &&
-	    chain->wrapper->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
+	peer = chain ? chain->wrapper : dev_xdp_prog(dev, mode);
+	if (mode == XDP_MODE_DRV && peer &&
+	    peer->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
 		NL_SET_ERR_MSG(extack,
 			       "Native XDP chain requires matching fragment support");
 		return -EINVAL;
@@ -210,6 +222,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	u32 flags = attr->link_create.flags;
 	struct xdp_mprog_snapshot *next;
 	struct bpf_mprog_entry *entry;
+	struct bpf_prog *legacy;
 	struct xdp_mprog *chain;
 	bool new_chain;
 	int err;
@@ -232,10 +245,11 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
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
@@ -258,7 +272,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	if (err)
 		goto out_free;
 
-	next = xdp_mprog_snapshot_build(chain, entry);
+	next = xdp_mprog_snapshot_build(chain, entry, legacy);
 	if (new_chain) {
 		err = xdp_mprog_install(dev, mode, chain, next, extack);
 		if (err)
@@ -282,6 +296,7 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct xdp_mprog_snapshot *next;
 	struct bpf_mprog_entry *entry;
+	struct bpf_prog *legacy;
 	bool empty;
 
 	if (WARN_ON_ONCE(!chain) ||
@@ -289,9 +304,10 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 					  &link->link, 0, 0, 0)))
 		return;
 
-	empty = !bpf_mprog_total(entry);
+	legacy = dev_xdp_prog(dev, mode);
+	empty = !bpf_mprog_total(entry) && !legacy;
 	if (!empty) {
-		next = xdp_mprog_snapshot_build(chain, entry);
+		next = xdp_mprog_snapshot_build(chain, entry, legacy);
 		xdp_mprog_publish(chain, next);
 	}
 	chain->entry = entry;
@@ -307,8 +323,12 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct xdp_mprog_snapshot *next;
 	struct bpf_mprog_entry *entry;
+	struct bpf_prog *legacy;
 	int err;
 
+	legacy = dev_xdp_prog(dev, mode);
+	if (prog == legacy)
+		return -EEXIST;
 	err = xdp_mprog_validate(dev, mode, prog, NULL);
 	if (err)
 		return err;
@@ -317,14 +337,53 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 			       link->link.prog, BPF_F_REPLACE, 0, 0);
 	if (err)
 		return err;
-	next = xdp_mprog_snapshot_build(chain, entry);
+	next = xdp_mprog_snapshot_build(chain, entry, legacy);
 	xdp_mprog_publish(chain, next);
 	chain->entry = entry;
 	bpf_mprog_commit(entry);
 	return 0;
 }
 
-void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
+int xdp_mprog_set_legacy(struct net_device *dev, enum bpf_xdp_mode mode,
+			 struct bpf_prog *prog, struct netlink_ext_ack *extack)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	int err;
+
+	if (prog) {
+		if (bpf_mprog_exists(chain->entry, prog)) {
+			NL_SET_ERR_MSG(extack,
+				       "Program is already attached as an XDP multi link");
+			return -EEXIST;
+		}
+		err = xdp_mprog_validate(dev, mode, prog, extack);
+		if (err)
+			return err;
+	} else if (!bpf_mprog_total(chain->entry)) {
+		err = xdp_mprog_uninstall(dev, mode, extack);
+		if (!err)
+			xdp_mprog_free(dev, mode, chain);
+		return err;
+	}
+	xdp_mprog_publish(chain,
+			  xdp_mprog_snapshot_build(chain, chain->entry, prog));
+	return 0;
+}
+
+void xdp_mprog_release_legacy(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct xdp_mprog_snapshot *next;
+
+	if (!bpf_mprog_total(chain->entry)) {
+		xdp_mprog_remove(dev, mode, chain);
+		return;
+	}
+	next = xdp_mprog_snapshot_build(chain, chain->entry, NULL);
+	xdp_mprog_publish(chain, next);
+}
+
+bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	const struct bpf_mprog_fp *fp;
@@ -333,7 +392,7 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	struct bpf_tuple tuple;
 
 	if (!chain)
-		return;
+		return false;
 
 	bpf_mprog_foreach_tuple(chain->entry, fp, cp, tuple) {
 		link = container_of(tuple.link, struct bpf_xdp_link, link);
@@ -342,4 +401,5 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	if (xdp_mprog_uninstall(dev, mode, NULL))
 		bpf_prog_change_xdp(chain->wrapper, NULL);
 	xdp_mprog_free(dev, mode, chain);
+	return true;
 }
diff --git a/net/core/xdp_mprog.h b/net/core/xdp_mprog.h
index f08e27bd1b8f..403b12043102 100644
--- a/net/core/xdp_mprog.h
+++ b/net/core/xdp_mprog.h
@@ -33,7 +33,10 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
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
@@ -60,9 +63,23 @@ static inline int xdp_mprog_update_link(struct net_device *dev,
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

