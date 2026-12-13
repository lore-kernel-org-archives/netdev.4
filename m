Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196429;
	b=cfFmIHtTtbOhZneF4JbOSvk0O75v2NI1Vq05QrlPWdGTm19eHZ4Wwfew+HvXiWs9JMBv
	 dchZg3AcclPMWr0HUwrSXNnKi0tyGm5HAuDCFmg2z1xsBPHme8RUs2/WmP6YxXTesi3f2
	 wrG8MbAe938WSuAOGbvZTIEVxkruIt8PsZShUSj+xSlJSBIPXrgqykS1zAu/KawJWrkLU
	 vBii0Ij7eVZnQa/HoBQXF1DjtxjmFhpqmtLEnMMsXHC9KbnBr7xl9cZzFHJ0UCI5DCiCJ
	 +ORAXxT8ntEUz3f78XVpFYbx2GGkoWN8ptdRsqhKC5fSMOXoFpbF8fpzwyySI/m1O2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
	b=bOxoXgB67pBfb1+0fU7N/jNP+DZMnQzcTtu3v0y2Z1cdmyIyenHDN43SEOIF+totZFVC
	 dbHap/Dh/P5RILXkLcvNxGcrPCgcJDzo0EWrWJpcqtKIC8Y8c5J4oUxyJxmwD1r+YNhm/
	 9xx0t6dABpOxGoWfpPI5lER0qjMH9Tjpb+EsRhzwj6/g9c85MbuIsGjfbyw4WxZGaNlHx
	 oN8mq/n/JRb+mOUsA5hdqsfhlwZ3mWcVRf6+RNsOlCjPvnwZT1g52ZOFSwuiyRBM5htlm
	 Zh+3klI/c+Oq5Rsu4XYEIhfQatU47GnwepJ+hZAAtugj+tbofeGOkJh+n3PucqRILLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=H+cIcD6M;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D256F606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D256F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=H+cIcD6M
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1832841f8f.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196427; x=1797801227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
        b=H+cIcD6MJC6BccuMYW5HGTuRcUR2Q/ThrW3C54hvkmHbEXD74scpz8pkt9zxGbQ/OE
         upcBLxXU/DPDFaS7V/Ypbiv+BlwXSrac7FPm7DaNFFes98B6gYDY9MkyAuS/35fDKbsl
         OQO9/ZeNjr27wqEYexgMFazaspsuS/+K/afut2iRBLV3HB63W483bofeDu2GaF6hnc89
         vDVZIMsi7QkSQ1WroyguU9AeyQ/TkYUJoRrsBXtQea89W3nbAi/b51ixtKgCl21cMJO6
         3lU3W7j0BHwuyB3HmgFOXQmBKILtzaD6lSYqqHKg83qskdWqrTYJBB++lG1Sxa0QWnru
         Rznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196427; x=1797801227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
        b=bVn9I8hDWI7Xc1eBtsnAKHYh8zMdgdBQWlDirtMEvKWwbFjBcal/4M7mCnCgFRE/DG
         ciifT2mA73SY0lqznNnH9T9HnF3NQBPC4AXy25pWfjdTbtPaq2WLykhfQ0nYS/bgmDn4
         M0ulsR0RSJ0UXqWDp5dnsfCop5K3faaO4ofjC3P7oINmZ1PIkiuDVlFVQ09aBmwpp9hg
         GEw7tPZZuW4Sz44UoknPGHPHOVoJktpA/ZaNW8wP0JiATHJQfP86qvlev5PZn2MRlXVS
         HBBsY+b215I1KVCLxUNRD/hJZ6qIlD09x7PaYmp2Q5kHEKWz0dQW1xhci7KFpukBppF3
         NzVQ==
X-Forwarded-Encrypted: i=1; AL+hErFTh4Rx7/abgIhp44ZkUkINbFoWoHYOdwI9rzCMjMYBEitMT7SEojBkQqrZJCQACPV48WIBDyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgVCpwgFBWDli+GsAA+mi1YQ0c7+k4FOzsPVJeiNC3GAMKr8Px
	PTKzDQ7vzsFtOEokGh3JyP55tSXjG/s34eznaP49EE0/6EjaSFOPTUsPHxeixHNrSgk=
X-Gm-Gg: AZFdTZf2DaxSzc/MNCFNH1N0d2YSAAKaCsIMT2pt1eKaHaulQXlq7v9Plow+1O6pE+V
	lEtZYJ6OBUeCH8mmh72NLXXDwve4aUI8v03YmLnmMKHWcqurMO41Lc4q7U4iPhH5o2BoxJiFgxY
	8w2UUpVhusokq7kmPV2ILZ3IW/pcSIW6mNY3yL4YIaSxlx9/TUbgfaPZcH/pMy/bAuu1EoH+UQV
	9d/bPFzOtOAEX+E8ZVx5airwmVM1LiEC/xgC1vagXsqXSai+RBUkZbOuzUJLdiEBStsvipt9YQt
	XTz7pxEAOXzpff/6bZn2an7lgtYTUAbWGcGyger+zKxOjlF+n/gNpAEe5irpRw6xYfJ7XEhYm5W
	95Bx8gMsC5XrRYzFGfZjCFLea8IHRAttkj5mMFMRzv/7qC8iKqpIh5TF92PLeBga+/iPkFRkZmq
	yJgoszVsQqD5PaZAR2dnJEcn6DVNSOnFGIFdhRKiL6kulHBu5g8zxpwo3i5EQfi1GPm01UDp+6m
	iBsl3DVODoq5V7XEZ8pULDc8mH4bNI31gBTcav0TgA8e9jK7xvXjnKZz65B7RFLAAIe0d7kTes1
	4IJFo3rB1D4nmWWn07fnb5iw3HoCcApaK+nxxkGBloZBVqzEEWE=
X-Received: by 2002:a05:6000:2901:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4e4e7add17amr8476670f8f.36.1797196426100;
        Sun, 13 Dec 2026 13:13:46 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64c209b4asm5729100f8f.16.2026.12.13.13.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:42 -0800 (PST)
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
Subject: [PATCH bpf-next v2 02/12] net: track XDP activity through the installed program
Date: Sun, 13 Dec 2026 23:13:24 +0200
Message-ID: <20261213211334.3483437-3-razor@blackwall.org>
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
v2:
 - Declare dev_xdp_is_active after dev_xdp_prog_id, away from the line
   that f564749b3b26 ("net: record XDP programs propagated to lower
   devices") in net-next adds after dev_xdp_prog_count, so the set
   merges with net-next without conflicts

Notes to Sashiko:
 - With a HW program and multi links without a legacy program on the
   same device, IFLA_XDP_ATTACHED reports XDP_ATTACHED_MULTI for
   either software mode. Netlink has no attribute for an attachment
   without a program ID; a later patch in this series reports the
   mode of each multi link in its link info and bpftool link show
   prints it.
 - dev_xdp_is_active callers hold RTNL and the netdev instance lock,
   as for dev_xdp_prog_id. No kernel-doc, as for the other XDP helpers
   declared next to it in netdevice.h.
---
 include/linux/netdevice.h |  1 +
 net/core/dev.c            | 24 ++++++++++++++++++++----
 net/core/rtnetlink.c      | 35 ++++++++++++++---------------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 76fa36f1c52b..31b911df20ee 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4449,6 +4449,7 @@ int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 u8 dev_xdp_sb_prog_count(struct net_device *dev);
 u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 
 u32 dev_get_min_mp_channel_count(const struct net_device *dev);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 6bbcb368fd83..b733838eaff0 100644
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
@@ -10596,6 +10611,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
 			   u32 flags, struct bpf_prog *prog)
 {
+	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
 	int err;
 
@@ -10606,7 +10622,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_is_active(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10668,7 +10684,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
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

