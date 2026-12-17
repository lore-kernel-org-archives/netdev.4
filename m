Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514869;
	b=EbgeegbR7MFwkx0Mbi2kkQer1FN4Xm0lh7xNzvg6qN4Yvau96buZSz+RsODmLUYYSbro
	 qSz2hTLCQDUhPwHOKpYiIiig0oeyhDNm4f0usQ9es+7L/1GnRzLAAqskPdBc5eRLYQYyq
	 nvDi9KjmvWr7wMG3WkMrqGufVB3ZqLjP4aAGzFQn/UtS1+sNo6jsgZlV61vkON1Mjeqn0
	 Gy4MCLx63IcHQQJcx9zMX97/1hC9BtHgpZhZrWQeV+UUBd+TQLdQ+b5eIHjn50sUTUUUD
	 ETE1d8OFbR74Jcvpw+0l+IH34xsIgrIxf1idChw/knEqeNeAvnfnQwhuoNTMdScFbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfO+oxcYe9WJZTkW66y74b+OrrKl/Ls/Bt2b6CMsTsU=;
	b=rirLAJExUQJIEZOXwF0dEwxLDevPiU0BwEw00Tmevkoe6TprAgBjCr/AFVWfR0iIBLdM
	 T2JsNj9Ztf26t2TxFWHSGF9DfTZdNHBtlqxJ9OC+lM7+T0me85kUHYhy9mzg4zVvU9SzJ
	 fVHVJlJkUMTCS+cOdfZ0u0k9GJHoQQgMeVU6ARnVhcfC/xkYAfMVxPU3TzNI1CwkQedc3
	 AQkohHYwjfJUFTRUfrv1CPNOBsPIRfvQjISCe0D+N9OPslZl7jpRVUOfyBMxY+EI5JBmG
	 A38pZ3L8yZCyOx50x00rasdfZeSyv5J9TR1G6hGMTyAzZRPzHT2RcR8FRa3wiMdUhQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=dFHwGTx+;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3B5606A681
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3B5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=dFHwGTx+
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec72108a00so362719f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514867; x=1798119667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfO+oxcYe9WJZTkW66y74b+OrrKl/Ls/Bt2b6CMsTsU=;
        b=dFHwGTx+nNkmTPynBOY73EsFSZuqtOZexwrQq9OzQCKqKwn5/1h1RFvA3qX3ojtWHZ
         UWQc6Xs/j6nYeimQ4getTJ+RfrNJdOGTB3YCyrx/C3SvWPdZ2xuKwV6czMKR6P4KmLkH
         JwLstXM3B3oORUmZbsh2iBtLmXipn64x15FOs6lE1GcdPKsLb2unlv1/MhQVBvN3EBdr
         b+DK6jL1lFuxpqAKV3fbTSvzU13EQ+Ywn9AfNxTPJ00VgVXnxV62aUzTzd4bSv5Z/ZxP
         pXn67s8STG5BRuWrmqd9Lb6Jilzstl8a6qi55GWw6jNB3SDxZoJOMhRYff1ar8FAg/C3
         YauQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514867; x=1798119667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfO+oxcYe9WJZTkW66y74b+OrrKl/Ls/Bt2b6CMsTsU=;
        b=YzLFjr5vbPJ432wftsSSVKEAZD17orbp0I4pUvgKoGhWRiTGa0eCOWbaSpomWnabB5
         8hmQEyfGLFa+argqmLqlh5saq38cT8hWSSIf89mq9UFKD11ThxCl6JUjftfgDzJ1b1qm
         tmCxSiTEie3v4GoQCUOiHPBJMpI1xCum7IqYDkHFEgx85XMCMa57PV2vz6FmFH32a0p5
         C6mWAlrUdbAzErZEh5nGZMse+84uTYDMlgXXgM3+oRJ0hpamGc+CapDmAcyLLADx+ZUi
         XrUq5gDDjYljaWQmGwGWXPaUD7y7pSjtOIjuiYEdOBiPa7aRBLp/umBeodAkama3hiE4
         wn6A==
X-Forwarded-Encrypted: i=1; AL+hErEvZXIs8UZoJjWwA0Wt4WRn3+T6Q1mDO7ozCxpX8aADO7qePHEVL3qKzkbPK9Me8lJ2BgwYZkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM7RcuS42735ljeb7CaNA6Dj7zasdsvCSIb0Ioi+E5Bwg/p0W0
	p5H+an9rQtWiLBU336n6cQfTWWp9oTuhlqWrqUnwaQeIugLXTT8Od+T/JBk5mef2Zhu70389CHf
	dLk0k
X-Gm-Gg: AZFdTZc2N8QXILzkZFMuT10amnxZKtCcykT62+ko3NPVn9CoaLKcuY949syTEI02c3H
	SK8QZDkqHxfxgmRUOUIfegyPZdjfpfNQCSYIhiJoJTA44umW5mB4Rojhlc04K5S6ZTUiC4Fdub1
	yL/erNhTQqTw+bD7dyWQAwZMjflVhhwYKjSc9NrqZT3PYy0/ed9r4YNaLHu4sl44I9Nh3w9eu4s
	lhuuPzuK+E9TxmkAQjXeonmGPRsrm7N8KMXGSMcVuX23qGQrR6NL0AlQc972ApRKDO1xO7X7oTe
	2ULNH5zDbWFoLlfldkMKINdAtQfgN/XsHXRI1d4n4BnMlUPZk5ltpXs/YrLLwQIhXZ6WhnfnJFM
	ndwHVKkN+iN85uZqtPwC8y2drzkiSCa3sr7Ic5bZvYsBonbrTpm2YkCafgYlRreZbSeUlZeRku5
	biZfXi6SShJSOfSz9bSu0xzJ7D5tBuF+jSznY14sq2kPwlvT5j6ppRcjwKpFNjG0jO8un2uyUo3
	wpJuEodnYSKaLjFCy8QMd2bIrS3FbjMtcCkf8OqamZEDXLlC1iDav5dxt82BhcqozOWXW4TDLIV
	GarO39RXUIvavyGbOlyp5FWeBb3jOBGDMPvsqt/z5TkrmLoay5v8VNBpJzBz2iViDy3BQSy0v8V
	n98646T1c+y+pQ1Q1EwY=
X-Received: by 2002:a5d:5f0a:0:b0:4aa:6e52:23a9 with SMTP id ffacd0b85a97d-4ec1cb166cemr3659815f8f.15.1797514867064;
        Thu, 17 Dec 2026 05:41:07 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c8e7695sm13570393f8f.51.2026.12.17.05.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:06 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 02/12] net: track XDP activity through the installed program
Date: Thu, 17 Dec 2026 15:40:52 +0200
Message-ID: <20261217134102.1002987-3-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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
 - dev_xdp_is_active runs where dev_xdp_prog_count and dev_xdp_prog_id
   run: rtnetlink and bonding hold only RTNL, memory provider binding
   only the netdev instance lock, the XDP attach paths RTNL and
   netdev_lock_ops(). No kernel-doc, as for the other XDP helpers
   declared next to it in netdevice.h.
---
 include/linux/netdevice.h |  1 +
 net/core/dev.c            | 24 ++++++++++++++++++++----
 net/core/rtnetlink.c      | 35 ++++++++++++++---------------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 8f16c4bd2195..d91949372849 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4463,6 +4463,7 @@ int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 u8 dev_xdp_sb_prog_count(struct net_device *dev);
 u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 
 u32 dev_get_min_mp_channel_count(const struct net_device *dev);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9802aa831df1..9117352f3905 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10541,13 +10541,28 @@ static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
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
@@ -10560,7 +10575,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev)
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++) {
-		prog = dev_xdp_prog(dev, i);
+		prog = dev_xdp_installed(dev, i);
 		if (prog && !prog->aux->xdp_has_frags)
 			count++;
 	}
@@ -10614,6 +10629,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
 			   u32 flags, struct bpf_prog *prog)
 {
+	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
 	int err;
 
@@ -10624,7 +10640,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_is_active(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10686,7 +10702,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 	}
 
 	if (mode != XDP_MODE_HW)
-		bpf_prog_change_xdp(dev_xdp_prog(dev, mode), prog);
+		bpf_prog_change_xdp(old, prog);
 
 	return 0;
 }
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index bdb054211c3e..7a34656f9609 100644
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

