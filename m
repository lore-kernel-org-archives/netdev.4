Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773948;
	b=COh2aCTN0Sd7V6uP9YTDDtjfcp1TUBCH8l6hLiC+WPfpMkOmOskRE6g68+Tj6LjVjJvl
	 SnDblSbG+IqD3OlW3d7vBQ60P6RhbBV0uelm+iykKI+ZODWXVq4FvZL9mSSpN18aGSsWH
	 3BGxzCJvlnWfVsF7AchDJIzKaehCEt1icAjfzUpw8P3MjgLdFEbz+hec0rO+ZhF8wYhPK
	 2SpKKQht2XrZ3i6a3RtpZ0ZU0r6xHDZpITEiyK6m3c6XvzMpw/U3d+O3TghjXiRV+Qv7I
	 k0NqY5Fo+kpzL7VKHnOJwfUYDllod+vmy84SklDdBsZA3kQA5bhZlFIWZ5/4Tbhziow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
	b=vWNARdnGUokKlC6CR2YaZDLBWCL3xLipvPTUsBN4TJIAeblApjLbXeeRN5rZ9CMObvEW
	 jQ721DdfaW8hGz/ipc7dz7ZX6XDrutgpFVnd4oevytBPZVZPPIamz5oHdkkMPJnWlV0VW
	 vnThZGJVfz4iApfh9mpAboVY/N37AGB3T8Lr8PbPsED+QQP3+4yup/ePv6kLhjp5ObPwZ
	 cMO0sncnEXbsBweNtuk8Yi73/KhGLp8mG+yBi648MESsrGpI4IwRCNKbPuEoOsWuhId0N
	 KRj8pqp1+d92RNC34AdU+errWM2FP+asAF+MACm3/cEOJ4ufjAFVl2e4/kS9ETPW1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiBkTCy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC78B606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC78B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiBkTCy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso8477368c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773947; x=1799378747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
        b=FpiBkTCy/2MvSzmS1qYVGAtR6UWPr4GvSkud37/w4gD1pUhEWUT1B82v8HA68d614i
         DKicamAtXNGadw1MYwvVa0LlkALyKwpBDpGY3jh1slEy2sKwuRco3JumEyMAfd94y/Wl
         4i5/FDDuvWg++H3mrRfXjq9JJHFjA3GGYBvrhPZRRqWVvuMcx8HxeV0JLCDlmXFEJ2PH
         y7KPF89tdn0DDrEPqrRLV9v0mmRWSsIZ8v7MLw+veQLYyM4bwf3MiXA/9dCOqDNnh59V
         dIBL8GGvQGPtDl6aFVRGQKA04HzdZRF6XFHN5qMwYd2QIBYK1sru93uChafr4g4pztS6
         9HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773947; x=1799378747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
        b=NfSYpukmg6jJy2nPf44YENagB6cdciOJh1A+dw9deufVgMy4qcrkr6XibkDCslFUa+
         3ojzpUJyn31vG3+9wXpMiITZxpowhKYtHj81BkTuB7uycGmtnaRJP2bcp1p7WLeIuwfW
         ay95O9pqhoLJMwutxOcdgqabx88VQOzBVTo+LwELLtmv4m/RbpCZYq1xSPmrrBhPeOnm
         psqrx+DCutGao0m9VhoUc32oVajLqGQrA3JVqqccaSMmnQI+lx2/V28de24MC0GK2MUV
         ieGitth5XTcK3Qh6Zz8CuGRGaNfcONEJB6bhXg4ayuPOf1fQNUwbL9hjbqlHtS+M3/tN
         eX3A==
X-Gm-Message-State: AB4q+uGeXqUbISvwmqc5WzME+YR4JFdMe8YGviGTnGfKQv+875qqque7
	+mbfD/dcWbB1HLzGiedoUrS1mIwj2h8Q5X8NVmcxYAhS8cpzNpz1Kt/E
X-Gm-Gg: AZFdTZepKmsGvnZuNEyqIdZekF3+uQ9x3hJplJM/3LG1XtZcgetT8x5mxtPkd8I2DZG
	tHSXHb8gmZlEa5vwptC2TWXaD7M827Ng16sP7swCmbALQb7KFtp6mA4T+gL22V31Qbp/uO80D18
	PeE+a+RX/wD6VXEXkILtS92ZEtdvMifHTjsOWi/daY7G9IFSiRJIl+VJb7NhkFDWpzN9TZsU/ML
	hCV8/dp9P3tmGGBIeTwMDGrabebTPdbgm+DVKv8OkFbn+WUWTFHrUztI+qP0j2ToVHTwpVtWk6e
	zbD1jQcw0aXwNb54OENiQ99n64qipOKoyOjSSX4Bos4ne2V8Ii9nMByP5/6g1Jzz66e2xDxAsV+
	JoaQ3j1AxF87s/KAZN+IPjU5DApPO5HC/JPJOvQpYpZuFfreqHWgDxEVM+YVfmxlKhieD/QaPZ2
	AKS4rpwVRYnCVt+sSoF3TPOhLBzYRAfWtPyUwmhwi/rRccQOV1ilNva2q4okxKwpvtztblGIpCf
	t2p3I4paiMpve9Z0wqulvng22SahNEdl/iVou1COBQvt6nml61hHing2T9P51Nhmj9HjTASTYYJ
	MMejw6gSsRkcczW5H1WG8+XrUC+UxinGyP4B3oWct6J+IK9YNIIbKPB3+v5HzmhiE9kAATXAXW5
	VvTSbUo0M8Mfl07lafzR2nE47g1cvkuR/VM4ePLYhePoobet5isof8v1Cu3uOd1VW3IM7kU4CD0
	BRXw0gd8B0Za7ynOzxHuo=
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr31921134c88.12.1798773946858;
        Thu, 31 Dec 2026 19:25:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 19:25:46 -0800 (PST)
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
Subject: [PATCH net 1/4] net: store RX hardware cycle timestamps in skb_shared_info
Date: Fri,  1 Jan 2027 11:24:28 +0800
Message-ID: <20270101032431.31469-2-kerneljasonxing@gmail.com>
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

Commit 97dc7cd92ac6 ("ptp: Support late timestamp determination") added
void *netdev_data and ndo_get_tstamp() so dual-timer drivers could defer
RX timestamp conversion until __sock_recv_timestamp(). Passing a raw
driver buffer pointer up to the socket layer causes Use-After-Free when
RX buffers or skb->head are recycled/reallocated before recvmsg(), and
leaks kernel pointers on paths reading skb_hwtstamps(skb)->hwtstamp
directly.

Union RX-only u32 hwcycles directly with TX-only u32 tskey in struct
skb_shared_info to avoid adding extra space in skb.

Add skb_hwtstamp_cycles() to convert cycles. ptp_vclock_cc masks cycle
counters to 32 bits (CYCLECOUNTER_MASK(32)) in timecounter_cyc2time(),
only the lower 32 bits of an RX free-running cycle timestamp are needed
by ptp_convert_timestamp().

Update get_timestamp() to fall back to it as the following two
patches/drivers removes ndo_get_tstamp().

Remove netdev_get_tstamp() since it's no longer used.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/linux/netdevice.h | 12 ------------
 include/linux/skbuff.h    | 14 +++++++++++++-
 net/socket.c              | 19 ++++++++++++++++---
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab0..6e560cede2b2 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5459,18 +5459,6 @@ static inline void netdev_rx_csum_fault(struct net_device *dev,
 void net_enable_timestamp(void);
 void net_disable_timestamp(void);
 
-static inline ktime_t netdev_get_tstamp(struct net_device *dev,
-					const struct skb_shared_hwtstamps *hwtstamps,
-					bool cycles)
-{
-	const struct net_device_ops *ops = dev->netdev_ops;
-
-	if (ops->ndo_get_tstamp)
-		return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
-
-	return hwtstamps->hwtstamp;
-}
-
 #ifndef CONFIG_PREEMPT_RT
 static inline void netdev_xmit_set_more(bool more)
 {
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 4ad79de78f03..93c3759afdb5 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -618,7 +618,10 @@ struct skb_shared_info {
 		struct xsk_tx_metadata_compl xsk_meta;
 	};
 	unsigned int	gso_type;
-	u32		tskey;
+	union {
+		u32	tskey;
+		u32	hwcycles;
+	};
 
 	/*
 	 * Warning : all fields before dataref are cleared in __alloc_skb()
@@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_hwtstamps(struct sk_buff *skb)
 	return &skb_shinfo(skb)->hwtstamps;
 }
 
+static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
+					   ktime_t hwcycles)
+{
+	struct skb_shared_info *shinfo = skb_shinfo(skb);
+
+	shinfo->hwcycles = (u32)ktime_to_ns(hwcycles);
+	shinfo->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
+}
+
 static inline struct ubuf_info *skb_zcopy(struct sk_buff *skb)
 {
 	bool is_zcopy = skb && skb_shinfo(skb)->flags & SKBFL_ZEROCOPY_ENABLE;
diff --git a/net/socket.c b/net/socket.c
index 2f2c89abd23d..7c4856c1b029 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buff *skb, int false_tstamp)
 	return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
 }
 
+static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cycles)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+
+	/* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 valid. */
+	if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
+		return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
+
+	return shinfo->hwtstamps.hwtstamp;
+}
+
 static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index)
 {
 	bool cycles = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_PHC;
@@ -897,11 +908,13 @@ static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index
 
 	rcu_read_lock();
 	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-	if (orig_dev) {
+	if (orig_dev && orig_dev->netdev_ops->ndo_get_tstamp) {
 		*if_index = orig_dev->ifindex;
-		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
+		hwtstamp = orig_dev->netdev_ops->ndo_get_tstamp(orig_dev,
+								shhwtstamps,
+								cycles);
 	} else {
-		hwtstamp = shhwtstamps->hwtstamp;
+		hwtstamp = skb_hwtstamp_cycles(skb, cycles);
 	}
 	rcu_read_unlock();
 
-- 
2.43.7

