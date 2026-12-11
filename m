Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992503;
	b=gpgK64H3IzHP2LPoCwpmpNkJKgzxYgD0QOHs+LGZfZH+Hxc5kidVCbDL5pGuJmNy12q2
	 HWK1cewkm3PhEsf3czDMOjkZeV96CE9SorLb4Ygzl4QcDFHOMj6tujWQHrl/pH1Nw84Mo
	 UQSCf1TxDlL4Md59z/AmcY1F/Xly32akgq2QdfAnlrqdfmCFGOyfN1s8UIU80u1CdfFSv
	 ZD/i0GqWJ27i/Ng7mwAHdS8d2n6nFd1KOVz9QbPvg2sCRkepqrOG+KFIFkAD83l6f9rx6
	 fiG7IK2ZkUcDag2xxi7Bm/S5SmRqafm21GBuwYKFeocNP7UWm7emAWCbiNSFYnYJbEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
	b=GPGfoigAeALt8/WjGY56PSe94/TnqrL4KqxaR/NRQBbIUtHP8bC4wZgZ7ivmaQlsj2iG
	 07GU+E/lUVZ+lPa0zX18WAhRsN9PGSxsKKcZ3pH9DMgqMnEZjX4C6yxH7RPD2Qd4tcFjV
	 lIFxi1LvkLQBkAESCNzooCDEQQ+fY/SCNQWuzF2EtO5vc066Fm4+93rcS1USb8AqTyxvj
	 ZbJWH2QBEm5wDpcDnFEDj2JCqfSlfNpCPm1KcUQ0rwXKih2x4pPj/5iKCgttLvLm+u9l9
	 rHrJ+qDfvBLqBixZKSQ4DTuuvHJizrX3vp8DN19756qXXa/j4aCcva/h/0/Diy5iglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mbrKF67X;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB67606A687
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB67606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mbrKF67X
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso672295f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992501; x=1797597301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
        b=mbrKF67XyKGrTjMay7jTPt1isSXvLX9kV1rJSkIgYAmDkkhq4U+rpwJjvADuoEIpMW
         5dRTFJdaPkLTONQCRT/MeahZNCLqqU25v0Qx6LFIbglsw3Uyo9bXrEmA2M13VOdNPY6c
         MfvWnWnAn6uPiBnlFNmeIjxDLr7Xdk4T8XHcvCuc8ATQUWvbOIW1MzPSInhUCaF/7htv
         jcYVmSnesvUWJj2tzULBL67/cs0mEzlB0vQoSrq1b3eAD9z+wDP+wYL/brCPFPgNvrmN
         a9E7TOuSgDw/2kJ0z4W86GKzHvH4ft6EyoK4QS238NmarYxlSNf3xr+pTYdnLWXlc2iH
         ToAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992501; x=1797597301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
        b=TabaWT//qSnAV6pWeLbURfq46emA7vNS4BZs0KiTLLN0AcXVzykJuquyi2t7pHTnVv
         oZSMR+WVKJaXD8GhXqPDBPimk7POqGi8xPrJw0+oTqsXeqWp4g1nav0bHcye+gdJeK8O
         aUCxqHaS+g7TqU3jCCBX8u4Dfi4/hh05LqmpIWW/p9S4+x9Y7maEapANHnOeecin+F3S
         Uw6W37J99bSGU6rzXuLGdyBsCCyG6pH6oytHAFQEpAT8iJ9toipTDSB4/OVPz+mbpyQv
         x1bMA+04XIwEcQ6XVABIAZxg7xQzaleWWdEvXmRTXhA3eqVx7o9dT2O9cUxfRpFzhnmx
         3YeA==
X-Forwarded-Encrypted: i=1; AL+hErG8UcLXEh+WDSUTfgNTA4DNdDjnq7Dob4JQWVXtHxEPfibu3jbjSU8sdO1K2v+crtLGhLa5vww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbLdmxcZgPJ3jLJ65bOxB3itt/csb1/z3ls4xHYbLDWTpj6iLr
	NaASPrbbBPAjufCrOCtAma8W2ZK6nmJyGC7vM/tmMCctFu4C5c4hEBvMuOE8Zpv/+pg=
X-Gm-Gg: AZFdTZdEMOHdweCF6Dx0GaY0ydHM3gzqWWxi6sRWR3mGNXXPKmWJYu+oIOs6bGG02gd
	e1ODkpM6HOpy7HfkGj7gllm0WGJxc9Ulc7NvcvZfDJrUXqisHV3P4ogJVexd4CQOfYY5dB6LFV6
	OUMXxNkheFczcvRgifHvtZx74D6ECZTJfMvLq+P0g9RzsRmq4dcAhajANzEZMY1GCyMngWIZebI
	FH/quw3kYHP9rUjmpjBx1jHfO7E/kbnVY1LV4io7iR1cyJrY47W6SPgscxTF1Mjg54saSL/33Aq
	1eaTPxxELMp1ExHOBkvHjaJV0AEp5Q5AokmgkntEt3eKo7klak2+Nrl0cC9RnRQO1F0reaO86Jo
	LGNP16Mb6K+ZriaRoqHmJurg+e47CuU8pNR2Sa2V3ISQSHUj8Txj+rFbUeUijYsXndKpagt16QD
	bpTab4TDbD65eXmAyutuUIt8IKnPu1swnZUbsSNSBYQayDmQD5ITQgwDjyFj2iFiGoA++xeJwod
	yBg7cAaRNSp6cV3JS2ntjp6eQG+9AoKLQKxk6TLS54KVZ02mDST5Ru4rBvKDG7h7Vuk8bJIcg88
	rVUGMHOFV2cIltQtS3I/ZRVZtYGSMT9FL+Pj7wPBQfhxFgViGHA=
X-Received: by 2002:a5d:4c49:0:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4e33e88012cmr3030422f8f.21.1796992501213;
        Fri, 11 Dec 2026 04:35:01 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e33f5f9596sm5179049f8f.7.2026.12.11.04.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:00 -0800 (PST)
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
Subject: [PATCH bpf-next 02/15] net: track XDP activity through the installed program
Date: Fri, 11 Dec 2026 14:30:31 +0200
Message-ID: <20261211123044.4037985-3-razor@blackwall.org>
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

A later patch installs a wrapper program in the driver or in
dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
the installed program for single-buffer accounting and dispatcher
updates, and add dev_xdp_is_active() for the generic/native exclusion
and program counting.

rtnetlink reports the program ID from the attachment state. In generic
mode it falls back to dev->xdp_prog, which is set first, so the
notification sent when the first attach disables LRO or GRO_HW still
carries the ID. The wrapper has no ID and is never reported; a mode
with only multi links will show as attached without one.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 include/linux/netdevice.h |  1 +
 net/core/dev.c            | 24 ++++++++++++++++++++----
 net/core/rtnetlink.c      | 35 ++++++++++++++---------------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 76fa36f1c52b..81c6deb33f5b 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4445,6 +4445,7 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
 u8 dev_xdp_prog_count(struct net_device *dev);
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 u8 dev_xdp_sb_prog_count(struct net_device *dev);
diff --git a/net/core/dev.c b/net/core/dev.c
index 0f9d7de90e1f..237c6c9fa477 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10523,13 +10523,28 @@ static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
 	return dev->xdp_state[mode].prog;
 }
 
+static struct bpf_prog *dev_xdp_installed(struct net_device *dev,
+					  enum bpf_xdp_mode mode)
+{
+	if (mode == XDP_MODE_SKB)
+		return netdev_ops_lock_dereference(dev->xdp_prog, dev);
+	return dev_xdp_prog(dev, mode);
+}
+
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	if (mode == XDP_MODE_SKB)
+		return rcu_access_pointer(dev->xdp_prog);
+	return dev->xdp_state[mode].prog || dev->xdp_state[mode].link;
+}
+
 u8 dev_xdp_prog_count(struct net_device *dev)
 {
 	u8 count = 0;
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++)
-		if (dev->xdp_state[i].prog || dev->xdp_state[i].link)
+		if (dev_xdp_is_active(dev, i))
 			count++;
 	return count;
 }
@@ -10542,7 +10557,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev)
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++) {
-		prog = dev_xdp_prog(dev, i);
+		prog = dev_xdp_installed(dev, i);
 		if (prog && !prog->aux->xdp_has_frags)
 			count++;
 	}
@@ -10603,7 +10618,7 @@ static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_is_active(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10647,6 +10662,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
 			   u32 flags, struct bpf_prog *prog)
 {
+	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
 	int err;
 
@@ -10676,7 +10692,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 	}
 
 	if (mode != XDP_MODE_HW)
-		bpf_prog_change_xdp(dev_xdp_prog(dev, mode), prog);
+		bpf_prog_change_xdp(old, prog);
 
 	return 0;
 }
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index e141340172ce..78356815f9e5 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -1792,31 +1792,24 @@ static u32 rtnl_xdp_prog_skb(struct net_device *dev)
 	return res;
 }
 
-static u32 rtnl_xdp_prog_drv(struct net_device *dev)
-{
-	return dev_xdp_prog_id(dev, XDP_MODE_DRV);
-}
-
-static u32 rtnl_xdp_prog_hw(struct net_device *dev)
-{
-	return dev_xdp_prog_id(dev, XDP_MODE_HW);
-}
-
 static int rtnl_xdp_report_one(struct sk_buff *skb, struct net_device *dev,
 			       u32 *prog_id, u8 *mode, u8 tgt_mode, u32 attr,
-			       u32 (*get_prog_id)(struct net_device *dev))
+			       enum bpf_xdp_mode xdp_mode)
 {
 	u32 curr_id;
 	int err;
 
-	curr_id = get_prog_id(dev);
-	if (!curr_id)
+	curr_id = dev_xdp_prog_id(dev, xdp_mode);
+	if (!curr_id && xdp_mode == XDP_MODE_SKB)
+		curr_id = rtnl_xdp_prog_skb(dev);
+	if (curr_id) {
+		*prog_id = curr_id;
+		err = nla_put_u32(skb, attr, curr_id);
+		if (err)
+			return err;
+	} else if (!dev_xdp_is_active(dev, xdp_mode)) {
 		return 0;
-
-	*prog_id = curr_id;
-	err = nla_put_u32(skb, attr, curr_id);
-	if (err)
-		return err;
+	}
 
 	if (*mode != XDP_ATTACHED_NONE)
 		*mode = XDP_ATTACHED_MULTI;
@@ -1840,15 +1833,15 @@ static int rtnl_xdp_fill(struct sk_buff *skb, struct net_device *dev)
 	prog_id = 0;
 	mode = XDP_ATTACHED_NONE;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_SKB,
-				  IFLA_XDP_SKB_PROG_ID, rtnl_xdp_prog_skb);
+				  IFLA_XDP_SKB_PROG_ID, XDP_MODE_SKB);
 	if (err)
 		goto err_cancel;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_DRV,
-				  IFLA_XDP_DRV_PROG_ID, rtnl_xdp_prog_drv);
+				  IFLA_XDP_DRV_PROG_ID, XDP_MODE_DRV);
 	if (err)
 		goto err_cancel;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_HW,
-				  IFLA_XDP_HW_PROG_ID, rtnl_xdp_prog_hw);
+				  IFLA_XDP_HW_PROG_ID, XDP_MODE_HW);
 	if (err)
 		goto err_cancel;
 
-- 
2.47.3

