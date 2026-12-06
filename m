Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551511;
	b=JFD8beB4f6l4qHy9WZPhIwPVGDnOX82VkjtFpMFncN2dzbJCKiplHeVwgSiCC2cFHW2p
	 NtLKyZiRfdamkhuX1+y+JADdPL8RkBeyiT1vfsyUoML9TAzrq30fxuxBoEY/JG1TgTySz
	 RJZrW8/92qOFEjdtf6iePkI2dGYb4Mz4HXgMghLTdPz9LUE6Feu525zm5vIOXnmIT04xP
	 IhfXN5D+OmLLCWTFcSMls3oHSKEyI1taLQGwfyPkBF882wTStKCT6WCoRW7j2/IMBzXfw
	 Ds13tvhQoiZ0gZc7eeVPQRiy9LTKggeEkVQuFYAWGYay2yIieB4kaRXaUkjoOHZeA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
	b=VhtJm09Pe7hJbkEvxBwzxsvg9lVUasFgkSy+znZW1rqxw6XzdKLbW6PuQj2GH6p+qUgz
	 ymONOZr83VjzOnqznA7IeQRLSZJOomsktlGKS8JxX76zUlz3HikKyNq1XpKuLgpLSVoun
	 2Ccfaou29txO42nrQ4OcNDbYJdY2wd33sV+77gHP25PzQHCdcsuq/TokAgGQ+KH13cDnP
	 /Xz/SCXi79uyFukMwD3ZWqW6NMO27TAC4R8Z3cwCMl+FBBJ/iZmX/LDj5WVyRMFcmS6oc
	 1f3QEoiwFclA1RRTJuvASTf+86879OWmlMc7Ja9ZZmmniiYdJtbkMyI5eWF8Rk+OQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbDSDcih;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B9B606A33D
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B9B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbDSDcih
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50aaad19fbso287403566b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551509; x=1797156309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
        b=hbDSDcih4i7SLa2+KgMLk57lEWn6cR4egruamNLBKtSKdfZt8Vcu2VSe1IjmweNWn8
         2gnYWTmWj6NwuhnwL8gad1Ptqr2MFHxoztJHR2+MQ202obCsIjQy6Ktrned4TpTXleXv
         zsMAZUY2z6bXxxrE3j8eBZVBX0r4T6pgkoc9+tZFECT9PCAKgJZ2gFIMJEMv0xyVe6g2
         Xs9tiPN4I106NNV+m4/I0DJW68ru6elFlJeRpDY1DcnJryMhb7QQ/EXM9AuKFhp1N933
         gHYZ4hjm4pc6wuOmI/F81rvigUx2fY6/s8o7vrIecyXJs5d0UlbJ9YlmSjZXopge2wvr
         4NpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551509; x=1797156309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
        b=cjGoybs0xXLLvgMPjHg5iuEmIrJWvsq36qS8dltqFrYHp3H1sqq7H/JnUI5IacEsRG
         PwfBOAKtLMjXxANyadfGT+YLPhj3zv1Y2E8rAwlPUN4zlA86QD+5IWgvCb1UesDSs9SH
         UdgYVQ+rfubEMPJs9WyPHnAn3CZSI4nAp6nzBcCi6L4l57qCW8Ndy7VpyMoD9SrYMojA
         aTNTNK5QbEmPzfh0thuCfWNmdMMNoR1Zj28tVMZ41XFY5k5bgLKMMRiP8GQBrRh2J6io
         I6dzOK1v278T1q1kyGYiwfePdR4yLU61tyfVlxBcIqge8+HwWk6GHBqGSPGKZiZ/BeU2
         a0sQ==
X-Forwarded-Encrypted: i=1; AL+hErE+Ki1A+OSbbmfWzuHW9G82kXg8WC88rfsWOc37ftmT6kJ46DY8fexPIHwyBJUaXXs5cIazGvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z85+Z1hQWNipiDhyzIOaLpB6AkBcJ3rkqx8SJfuWirLfpiTFbmB
	uq5t996Da+RelQbRmHnNpiuA6NY8atyLc2iw92Hb3cbBs99blGKGGzCd89mDfdGnOA==
X-Gm-Gg: AZFdTZcQ5odgtPveicBAf6BzVirMF3iqAE1nwmAlyFaAFBlLBB7h2Kt+EPKeVLhG5zl
	hSbLXy92Ps88SWKt5ONFbCBwkx+SRPfdFJq+cSRRx9x6l7KDAE+p238e7jZBCdVkn5Q8uvl2iRX
	Cyr4x+dD9QZVoKZClraP551AyBZiVH04P7W1NhaDK5jbXuUnhWc2UWti7XrhVkZHQwZtGbR10M/
	BMeVnxdxOG5pryPs2APejycSOGAq2WdyHBEpc6p3Q4dZuDIHEkNakOXipg511Qr6LEYVa7lKWVQ
	9JhgOSKc4PYZPpRowee9B4vaIGSVWipIP6rrXRRCZR+PcKKKBtmdmaXLokD2pfN5vUZQLfdOqkM
	wDsFaZR+bfJNe8Ta18z1oCSNqceE7bCc0/rR+i7doGjkfcbgDKiNuBcROxQfMqEQmxnc9S8EKGa
	ivUEUlv7IWmTdT4DquUGGuhcQ6iR3Df8gnghbHUCmWMDafpUzW8Na21sNZ3zOUI4ADgAbUsmZTj
	jmDDt5NLqLhwDCJf/UqXVry4Nsh32Jeokhi2E2eJpRy6+rmzQ6Pan37VZM+wnQ3yeXtxgKYkVId
	FtWq1tj2i1U6wsn6/WxjazBg70o+6yAn7pgYVJO2qzlaSW7drZDURC4pvrAX/XhdEyvNchCQXLd
	DHxZSQlb7eWTFuHBNz2sfvGE1Ac88y83aZOW/yuFmCQRq4icI30BVj/AW0nbKejK4x8dMuc/iSq
	G5ZftI7iKHOWuTEiSfNLw+4eEs7R46A4g0OD1lTJQ8eKR/MWrZWJ49Q0tkuKGPAsSe1q9NtQzlM
	TUSucVg6gQjM4jM74DFyYWAbRYjADl9HdLIkNUJ/I76yVLgqMJAUpZ76MHK/4mRhMn73CQpXWdY
	cychikj3agEEpB+EGpkDlsxsjt6r74C20sZVCx6RGis=
X-Received: by 2002:a17:907:1ca3:b0:c55:5775:26fa with SMTP id a640c23a62f3a-c55577528f2mr27494666b.9.1796551508693;
        Sun, 06 Dec 2026 02:05:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/7] net: dsa: do not hand a switch a bridge number above its limit
Date: Sun,  6 Dec 2026 11:04:59 +0100
Message-ID: <20261206100504.1409651-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and each switch tells
dsa_bridge_num_get() the largest number it can use (max_num_bridges).
The limit is checked only when the bridge gets its number. A switch
that joins a bridge which another switch, with a larger limit, has
numbered already gets that number unchecked. With an mv88e6xxx tree
(limit up to 31) or an mxl862xx tree (48) beside a sja1105 or vsc73xx
tree (DSA_TAG_8021Q_MAX_NUM_BRIDGES, 7) and eight or more offloaded
bridges, the tag_8021q switch encodes number 9 in the three VBID bits of
its bridge VLAN (dsa_tag_8021q_bridge_vid()), so bridge 9 gets the VLAN
of bridge 1 and the two share a broadcast domain in the switch. An
mxl862xx tree beside an mv88e6xxx one with 32 or more bridges overflows
the device field of the DSA header in the same way.

Return 0 for a number beyond the limit in that case too. Refuse the
same in dsa_port_bridge_create() when the bridge is found in the tree,
where another switch of the tree may have numbered it beyond this
switch's limit, or not at all: an mv88e6xxx chip without a PVT has
max_num_bridges 0 and leaves the bridge at number 0, which a chip with
a PVT would take. The port is then bridged in software, with its own
extack message for the unnumbered case. Which ports are offloaded then
depends on the order in which they join. The bridge is not renumbered
for the later port: the ports that joined earlier were set up with
number 0, and a new number would have to reach all of them.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 4/6): own extack message for a bridge that another switch of the
tree offloads without a number, and a sentence on join order (Sashiko);
applies to net without v1 1/6.
 net/dsa/dsa.c  |  5 +++++
 net/dsa/port.c | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 3c11d22ca776..9c2cb9ed2966 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -163,6 +163,11 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
+	} else if (bridge_num > max) {
+		/* A switch with a larger limit, maybe in another tree, numbered
+		 * this bridge already, beyond what this switch can encode
+		 */
+		return 0;
 	}
 
 	return bridge_num;
diff --git a/net/dsa/port.c b/net/dsa/port.c
index 1f5536c0dffc..f71dfd78bf7c 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -426,6 +426,21 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 
 	bridge = dsa_tree_bridge_find(ds->dst, br);
 	if (bridge) {
+		/* Another switch of the tree offloads the bridge without a
+		 * number, or under one beyond this switch's limit
+		 */
+		if (ds->max_num_bridges && !bridge->num) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Bridge offloaded without a number by another switch of the tree");
+			return -EOPNOTSUPP;
+		}
+
+		if (ds->max_num_bridges && bridge->num > ds->max_num_bridges) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Range of offloadable bridges exceeded");
+			return -EOPNOTSUPP;
+		}
+
 		refcount_inc(&bridge->refcount);
 		dp->bridge = bridge;
 		return 0;
-- 
2.53.0

