Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773960;
	b=yFOSs54F/ypf6CTNpge6azayWeQdP5u0SgNPhezprU5/adjvftIPFOdIVRkOZB1g1NeQ
	 qj/CTwo9qaPbLHz7YGCevjUCjX4lMGGJVfkF9uCq6ViwsjcCc9e2zLC8CuLsoDAxqOTSI
	 CjmssVF5cGGhgGoopSvUc22SVZZhfSqwY2FfuBWHDujUqcoVHKR6x/u3ZEPMFuaZw0gIx
	 Livv2ApMTyRWzJkGXwzvkfutHrGu93MUixIr2f7nW7zpgjA3zmK41S9tPsX10/b094NCA
	 57ojoMkseyJPJ8MBrRSNkerBL8hvNUmhgIeSmfUDuqIzWPDNd6OnOxE+PAxXud4RuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
	b=EnjESrW9m4R25kzzN39jdJTry/fxiZxT9SzxLyEyWCKdUHZfAR7u5n/gdpRUSKbfoGEN
	 bR3mw7UUqnFr3b92ID/ZmZMkEQrrldzcA96TxDKLSWbvViXtNpLQbCwKjtAe0OqPvj8EF
	 tIK6vLsP0j2uTpPkt+Ekgz2YYgrNkjXKUHc/WWaNdpfkH7Y8ZGdsOegwsDrz7Q1hZtssZ
	 yAx1y1ea34ySemEO9d0iOdcTTDo5mWkQvXtkVc+fEmLl5qhPmgQotYz3s8dBOXjLwAW/B
	 6zCsmZQRvQOaPUHs6A2/lSeTRBJuqaypxH2nSBwZMIi7cXpYzdm8JbHmkbOVXcM5pPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/iKEb37";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E846606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E846606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/iKEb37
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso14276310eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773959; x=1799378759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
        b=a/iKEb376FTva0iOxuXMtdxB3XDcAvyK3F/mCTAS7y7Svz2KgMavSLtvt2S78RgSOy
         OJjMcZOm5EReFW5tPSU6XK7zhEnIMewjzTea+xCBsL0DtB3KjUgfbLTSsfw0pGi+SLec
         AbBCTSzx+w1krUBiQHYE3QtivgJju+zfMjwYfldngxooYNHvueV1moq15uOmskj3v8N5
         xHQjmSnrNOz9vFXLsa6SGTyUPVgQUo2fu/tYB0Iz25/+ejGRSSHFl80aC+5amYSKcggX
         y5xv5c4/iBrxDseArqDR2DZ/cHoWgOe35BItVou0oD54IxOd2+ZXh+jL2+AvBhk50IeP
         DuGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773959; x=1799378759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
        b=Dej1S9VGb7AMJo9V0LPdZk64KPWye8CtTC7+k/KeyPLO/S8vfItUsSCGA/ftrznulH
         ZO18a9SNC8zBHaS+GnznOcmfdlsYpaZe7RO5MzlMz+o3DJ8WYlUd635zgrZRu5Vmpsts
         oKHllecxq6hHV6eaHsr1uy+Ku9X7WK9SJEzX2Rhl7TvXyb0W3O/PqDUcqYML/fQl2oeh
         7FbhAwMm72OGbQ+dpm1KF4hdxRprPkhYyKXIi6hiusn0V7UD6sFA2FxMYItiTWzGxwWB
         hQOd/mv10HiCoA7FiKBnhxA91gSzaHpFT66VMPeWFAsFGhurxedIdCJ42qH+BTSKsgOQ
         HxzA==
X-Gm-Message-State: AB4q+uFRSbrwhvUa+sE3behfPqKb0bHslSQhgQsdoRMvtzydLPNdMsL1
	NcsjACG7fBOzNbFWl96OfkSBtvvQHppZh3SDckqPBX0ISL1mjoE3PA0D
X-Gm-Gg: AZFdTZfSwW0CNdh0N6vEYhoJhZ1iXZ96ikdALMuvKpqrr8of0Uh91RIcOJFNuJ6H0ND
	qD3fi8QSDATtByzywtDj0Sz7bcnrR8NGKrAQhDdKOQi8PzPZugdO8cYfhHbvup9UqkHlVQtitY1
	y+ZzvBbcgiTQQv0v+yrrinztRhr6ZVIojnp+VvpSOcpxtHw7xHtTe90xxHIJe8i6LV/A41j7CMt
	Cef7Unup7DPe2V4EwH1t8RbXvFuA70XuN82JScq7d07wRmkSSfK/X6i4IGFEflcl02AGyUUZ89K
	XZUYMlr2XRmnVGom6jkSpwHQ9OLCD/awtDlcyUSsp3yu/PWJ0s/43G10Bgf2RvK36H1EQpuWxUR
	NzIgLpXP9XSaMafUwlGdq0uvX8s3sZqB0p4MG79dKfQE4whs09aj5+nOiZc9vJTqTBv5XH5lLEp
	KA5l9o3g2yAtPGc8uxY1nN9r4MS+HKLhpK4vNIdMVr9xZC/jfVWJ8LozZP5a8aulOF38Kdk/zPg
	O3NX6UIZb0PfsNsLMBq8Em7pLgaB1gJTX7Jgh5j6PsiKqQjGxwJjBgGqQiLHETxoUP0Mqi/BXDL
	teL4k0fnvU5cTTz11Zk4uNsnnSw9UlyEByIpnaAX3auSfZHvHQvNUZJFs4bbwl3+JCXj2PKcUjD
	EPonyBrQBkvW4AEtzAW/yDM9Kn2YEfb820jE/VuI7ggriBNSQmdnL0wjTQSDfM9rxv6LcAomtdt
	kho5JOT0ziSp0TcjnYlqc=
X-Received: by 2002:a05:7022:283:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1c9b383220cmr30499412c88.3.1798773959404;
        Thu, 31 Dec 2026 19:25:59 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 19:25:59 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	dima.ruinskiy@intel.com,
	kuniyu@google.com,
	richardcochran@gmail.com,
	gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 4/4] net: clear netdev_data and ndo_get_tstamp()
Date: Fri,  1 Jan 2027 11:24:31 +0800
Message-ID: <20270101032431.31469-5-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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

With both igc and tsnep converting RX hardware timestamps eagerly in
NAPI and storing cycle timestamps by value in hwcycles, three places
(netdev_data, ndo_get_tstamp(), and get_timestamp()) have no remaining
users.

Remove them to decouple from L2 net_device_ops callbacks and restore
struct skb_shared_hwtstamps to a pure ktime_t container.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/linux/netdevice.h |  9 -------
 include/linux/skbuff.h    |  7 +----
 net/socket.c              | 56 ++++++++-------------------------------
 3 files changed, 12 insertions(+), 60 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6e560cede2b2..b776a5f2339f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1462,12 +1462,6 @@ struct ndo_fdb_parms {
  *	The caller must be under RCU read context.
  * int (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx, struct net_device_path *path);
  *     Get the forwarding path to reach the real device from the HW destination address
- * ktime_t (*ndo_get_tstamp)(struct net_device *dev,
- *			     const struct skb_shared_hwtstamps *hwtstamps,
- *			     bool cycles);
- *	Get hardware timestamp based on normal/adjustable time or free running
- *	cycle counter. This function is required if physical clock supports a
- *	free running cycle counter.
  *
  * int (*ndo_hwtstamp_get)(struct net_device *dev,
  *			   struct kernel_hwtstamp_config *kernel_config);
@@ -1716,9 +1710,6 @@ struct net_device_ops {
 	struct net_device *	(*ndo_get_peer_dev)(struct net_device *dev);
 	int                     (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx,
                                                          struct net_device_path *path);
-	ktime_t			(*ndo_get_tstamp)(struct net_device *dev,
-						  const struct skb_shared_hwtstamps *hwtstamps,
-						  bool cycles);
 	int			(*ndo_hwtstamp_get)(struct net_device *dev,
 						    struct kernel_hwtstamp_config *kernel_config);
 	int			(*ndo_hwtstamp_set)(struct net_device *dev,
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 93c3759afdb5..b4a64d8c32ea 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -456,8 +456,6 @@ static inline bool skb_frag_must_loop(struct page *p)
  * struct skb_shared_hwtstamps - hardware time stamps
  * @hwtstamp:		hardware time stamp transformed into duration
  *			since arbitrary point in time
- * @netdev_data:	address/cookie of network device driver used as
- *			reference to actual hardware time stamp
  *
  * Software time stamps generated by ktime_get_real() are stored in
  * skb->tstamp.
@@ -469,10 +467,7 @@ static inline bool skb_frag_must_loop(struct page *p)
  * &skb_shared_info. Use skb_hwtstamps() to get a pointer.
  */
 struct skb_shared_hwtstamps {
-	union {
-		ktime_t	hwtstamp;
-		void *netdev_data;
-	};
+	ktime_t	hwtstamp;
 };
 
 /* Definitions for tx_flags in struct skb_shared_info */
diff --git a/net/socket.c b/net/socket.c
index 7c4856c1b029..8eb724b94c9f 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -899,30 +899,7 @@ static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cycles)
 	return shinfo->hwtstamps.hwtstamp;
 }
 
-static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index)
-{
-	bool cycles = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_PHC;
-	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
-	struct net_device *orig_dev;
-	ktime_t hwtstamp;
-
-	rcu_read_lock();
-	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-	if (orig_dev && orig_dev->netdev_ops->ndo_get_tstamp) {
-		*if_index = orig_dev->ifindex;
-		hwtstamp = orig_dev->netdev_ops->ndo_get_tstamp(orig_dev,
-								shhwtstamps,
-								cycles);
-	} else {
-		hwtstamp = skb_hwtstamp_cycles(skb, cycles);
-	}
-	rcu_read_unlock();
-
-	return hwtstamp;
-}
-
-static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
-			   int if_index)
+static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb)
 {
 	struct scm_ts_pktinfo ts_pktinfo;
 	struct net_device *orig_dev;
@@ -932,14 +909,11 @@ static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
 
 	memset(&ts_pktinfo, 0, sizeof(ts_pktinfo));
 
-	if (!if_index) {
-		rcu_read_lock();
-		orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-		if (orig_dev)
-			if_index = orig_dev->ifindex;
-		rcu_read_unlock();
-	}
-	ts_pktinfo.if_index = if_index;
+	rcu_read_lock();
+	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
+	if (orig_dev)
+		ts_pktinfo.if_index = orig_dev->ifindex;
+	rcu_read_unlock();
 
 	ts_pktinfo.pkt_length = skb->len - skb_mac_offset(skb);
 	put_cmsg(msg, SOL_SOCKET, SCM_TIMESTAMPING_PKTINFO,
@@ -968,7 +942,6 @@ int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 {
 	u32 tsflags = READ_ONCE(sk->sk_tsflags);
 	ktime_t hwtstamp;
-	int if_index = 0;
 
 	if ((tsflags & SOF_TIMESTAMPING_SOFTWARE) &&
 	    ktime_to_timespec64_cond(skb->tstamp, ts))
@@ -978,10 +951,7 @@ int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 	    skb_is_swtx_tstamp(skb, false))
 		return -ENOENT;
 
-	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-		hwtstamp = get_timestamp(sk, skb, &if_index);
-	else
-		hwtstamp = skb_hwtstamps(skb)->hwtstamp;
+	hwtstamp = skb_hwtstamps(skb)->hwtstamp;
 
 	if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 		hwtstamp = ptp_convert_timestamp(&hwtstamp,
@@ -1003,7 +973,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	struct skb_shared_hwtstamps *shhwtstamps =
 		skb_hwtstamps(skb);
 	struct scm_timestamping_internal tss;
-	int if_index, false_tstamp = 0;
+	int false_tstamp = 0;
 	ktime_t hwtstamp;
 	u32 tsflags;
 
@@ -1060,12 +1030,8 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	      skb_is_err_queue(skb) ||
 	      !(tsflags & SOF_TIMESTAMPING_OPT_RX_FILTER))) &&
 	    !skb_is_swtx_tstamp(skb, false_tstamp)) {
-		if_index = 0;
-		if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-			hwtstamp = get_timestamp(sk, skb, &if_index);
-		else
-			hwtstamp = shhwtstamps->hwtstamp;
-
+		hwtstamp = skb_hwtstamp_cycles(skb,
+					       tsflags & SOF_TIMESTAMPING_BIND_PHC);
 		if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 			hwtstamp = ptp_convert_timestamp(&hwtstamp,
 							 READ_ONCE(sk->sk_bind_phc));
@@ -1075,7 +1041,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 
 			if ((tsflags & SOF_TIMESTAMPING_OPT_PKTINFO) &&
 			    !skb_is_err_queue(skb))
-				put_ts_pktinfo(msg, skb, if_index);
+				put_ts_pktinfo(msg, skb);
 		}
 	}
 	if (tss.ts[0] | tss.ts[2]) {
-- 
2.43.7

