Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905806;
	b=Al8lxFWGu5KNwI/3xdNpURTDEghQL1dRL0jQfVJru6Vmo5qJkMGXlNwR/B9Ll1fJiM75
	 +7W+revz/S2NHVxBo2ww+htlmXyDrltyK8ksBrkXBVqTi7riWJhS7QQ9l3oFRj+Tf/NPt
	 kCuM+aRnio6f1mK+5StLtvQ9ecjJU5C3w6e79mLAOT7fHHsGrDoPJJ57Tsl++IDAIq/OX
	 bHy0tDtoU/xvTgN87Mj/olsPJvpIDYoGoKCXzVXOLeGbQTf1aCkjNwYYCNfUtSp8ne42L
	 8JDO8RYIJrXWAtd2dkj06yUBTWRreDZqSTx6wpxX59FiiU2Qb/SYSPYqsYWdKIXJDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vlffToui0eKOZjEhv8pHBjkWWTUb4eSFkZ+7wccYE/w=;
	b=ZtLAMFeJqcQfpiUG6X9TagQVgAk3NQ31IY3C405Hr7sNL3viFSDXmLQCUYyi7XPXxwMT
	 H/TDPjthv3Tm1vPXmsuw4isLIlgchbBkllbn/urwnSbXgzz7esSYchIS8VAwh5gJDZE9W
	 q0gXg07k/nYaknRDcetFoFk65aN6nxkGnbRapfXUVhCHd41Cy7fpKlXHPvfCNw1kCbKgo
	 BJXQkGV2Ky7XnbM2r0qi3F8uw+vqPOgras+RkU0U078LWAMvONNvSGT/km4pwsV2mRxhK
	 GJ8NOeN9Cy3vYm/k7hfmiT7oK7FZhMC3ebkHhaq8+QJEDeKm4bJf7+Pl+LNU4HhL0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRCrRpic;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E56606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRCrRpic
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so936763eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905806; x=1797510606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlffToui0eKOZjEhv8pHBjkWWTUb4eSFkZ+7wccYE/w=;
        b=gRCrRpic0TDPhC51eve636UKBS2CWHpYVAWtWNVjnXyOM6rezdsy8Da7GzMqkiAq7l
         C85TvvbU8SkVN2Vix1ke3g2KU2skdvkMLWFrAgdKbLbD7tJ2+nSsRPl6aWWHIG3K7LTs
         1tsYSwnQcjo00695T3/boEbr2Slzc2ol4rbtjEiNugE5IVTJfZJU8rXekp7/ClKUOtCb
         vtG0/g0jmIeiJkcA2x1AOB8E8NIlThrfVRX7mlWvHGe9DaJ4zxpRNNwslvQCYBjRSsrB
         qFkxxNTS0HEjbPgY9igRbRrgmN9/Bi3qHQeoTj5VnGSJnR0Wq3ug4qgb58Puj1L/MT77
         +zPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905806; x=1797510606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vlffToui0eKOZjEhv8pHBjkWWTUb4eSFkZ+7wccYE/w=;
        b=ZOG+ktygueAC9U9gxRVXxefXk9Vw4ufPuPLEUUzNotZkf83865fJ1+ndpIPJwnBTYq
         MFpcrE4f+z4YyXvK26FOdI19Cv1oDqV1gkJBAX+I19ausg7ur0/lYbUMxwObKFljW8g0
         drY+2bLnvkYm/Sn9tJLb/Oh3vVaCnbkTMv20fKcFcVQ9AYgg0zwdMDqL1uQAeAK29WNw
         lDiQkrqD6PHkTtHkrIDpZlF+H4RB+ZacbM8TuJAsvw0k1Zs5Ei+u6d1BUU66oPunoeKS
         pliiuV0HkexCShAE9lYKxxJ892f1soADzVpxJC2fYCf+G6bPz0sBJ+x1m+DKwzf+/PPg
         v/Gw==
X-Gm-Message-State: APuU4Z+kttcJ9LKdkVbbjutI+mkKs7dsTat9nxzwkkXp0s+sdSsozEPH
	ldadDZq+1CwQl9rR2FANL/emtd969iza0PTTophj7KL4jSMh68tsic99eq11oDxsfJI=
X-Gm-Gg: AZFdTZcHUxumRw5EkIKq/cP8h0j53tOkpuX7jgfcILrZpYgusqhO/bES2HzQwe24B8o
	J0z0nMu5mZCdAALcJuvCx+d3Y1MOa59oqkN13blYzm1ysSvPPBBDr9XOcpflN9k4r17gPEeva7i
	t2r321YHNS+d5pOA3gtb5nZlojodEh6tzhmZYaNaAzNmMlICR7bF9kmqLzfiFT3a9jL8CfZEJ/t
	AdqihB8SPtWArLQ0DWDsS5BnnGmNIKfYptqEzUU5zMIDotPbBQ/qjvlNLw9hDKlCxe/Np4UdNbc
	3f4/zB3Vx8mlZHPaM5R1Q9rWMSo47HPskyoG6+r70Be7RZzV8KOCXOpmkPI1X2Cbwl89FTYj7m9
	fKXIam7OJQLYsSG+WzCDA4JmjFgvaYgGtOOEwx1Gxb394bCYrhfkzMBF+HzcLCzjwdg5vrTweqZ
	btIAa0DyEEIlvR/IqHDIF+wEfzq59eyOuZzUBvl2yM3mB7Vo0EcTpue6wnXQLTmaGWW/u2t6coY
	6NOs1e62wK2yV0PkJq2iEr2KWdF6d0El04r2CyUjlPaiez5MtnL6Sb8ztg7a0TZkqg4roiBZSvN
	bY5z38MvzxDbv4cSuyNYyi6X31Omj9K34LBkliWWp0TTr8xFw6vLDw6Y0uDov2r/4r8rvoaO1Td
	4WrNP9UqunQGf8Eje0L0BNzh+iRr+OFfFzcjlRGDAYaAit28fqfXqKKFSwFirEwGvsnPS3Q==
X-Received: by 2002:a05:7022:b148:20b0:1b5:17c5:9f61 with SMTP id a92af1059eb24-1b5fe65238cmr5007464c88.0.1796905805479;
        Thu, 10 Dec 2026 04:30:05 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:353b:ca08:9f30:58ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm19460458eec.21.2026.12.10.04.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:30:04 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	jiayuan.chen@linux.dev
Subject: [PATCH net v3 2/3] net/tls: publish offload state inside device_offload_lock
Date: Thu, 10 Dec 2026 17:59:37 +0530
Message-ID: <20261210122938.75109-3-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122938.75109-1-anantxgarg@gmail.com>
References: <20261210122938.75109-1-anantxgarg@gmail.com>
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

NETDEV_DOWN can see an attached context before TLS_HW or the TX
validator is published. It can skip tls_dev_del(), and TX setup can
overwrite the fallback.

Publish the mode and validator under device_offload_lock. Give each
mode its own byte so concurrent software setup or option changes
cannot touch the other mode's storage. Use release/acquire for the
lockless RX offload check.

Found during an LLM-assisted audit and checked by manual inspection.

Fixes: 3544c98acd09 ("net/tls: narrow down the critical area of device_offload_lock")
Fixes: 4799ac81e52a ("tls: Add rx inline crypto offload")
Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org
Signed-off-by: Anant Garg <anantxgarg@gmail.com>
---
 include/net/tls.h    | 11 ++++++-----
 net/tls/tls_device.c | 11 +++++++----
 net/tls/tls_main.c   | 34 ++++++++++++++--------------------
 3 files changed, 27 insertions(+), 29 deletions(-)

diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c..660d86c9a28 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -229,10 +229,8 @@ struct tls_context {
 	/* read-only cache line */
 	struct tls_prot_info prot_info;
 
-	u8 tx_conf:3;
-	u8 rx_conf:3;
-	u8 zerocopy_sendfile:1;
-	u8 rx_no_pad:1;
+	u8 tx_conf;
+	u8 rx_conf;
 	u16 tx_max_payload_len;
 
 	int (*push_pending_record)(struct sock *sk, int flags);
@@ -252,6 +250,8 @@ struct tls_context {
 
 	bool splicing_pages;
 	bool pending_open_record_frags;
+	bool zerocopy_sendfile;
+	bool rx_no_pad;
 
 	struct mutex tx_lock; /* protects partially_sent_* fields and
 			       * per-type TX fields
@@ -511,7 +511,8 @@ static inline bool tls_is_sk_rx_device_offloaded(struct sock *sk)
 	if (!sk_fullsock(sk) ||
 	    smp_load_acquire(&sk->sk_destruct) != tls_device_sk_destruct)
 		return false;
-	return tls_get_ctx(sk)->rx_conf == TLS_HW;
+	/* Pairs with RX mode publication in tls_set_device_offload_rx(). */
+	return smp_load_acquire(&tls_get_ctx(sk)->rx_conf) == TLS_HW;
 }
 #endif
 #endif /* _TLS_OFFLOAD_H */
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 3ea764bdc94..5cf5d62db3c 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1194,14 +1194,15 @@ int tls_set_device_offload(struct sock *sk)
 	if (rc)
 		goto release_lock;
 
+	WRITE_ONCE(ctx->tx_conf, TLS_HW);
 	tls_device_attach(ctx, sk, netdev);
-	up_read(&device_offload_lock);
-
 	/* following this assignment tls_is_skb_tx_device_offloaded
 	 * will return true and the context might be accessed
 	 * by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
+	up_read(&device_offload_lock);
+
 	dev_put(netdev);
 
 	return 0;
@@ -1281,6 +1282,8 @@ int tls_set_device_offload_rx(struct sock *sk, struct tls_context *ctx)
 	if (rc)
 		goto free_sw_resources;
 
+	/* Publish the RX driver context to tls_is_sk_rx_device_offloaded(). */
+	smp_store_release(&ctx->rx_conf, TLS_HW);
 	tls_device_attach(ctx, sk, netdev);
 	up_read(&device_offload_lock);
 
@@ -1372,10 +1375,10 @@ static int tls_device_down(struct net_device *netdev)
 		synchronize_net();
 
 		/* Release the offload context on the driver side. */
-		if (ctx->tx_conf == TLS_HW)
+		if (READ_ONCE(ctx->tx_conf) == TLS_HW)
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_TX);
-		if (ctx->rx_conf == TLS_HW &&
+		if (READ_ONCE(ctx->rx_conf) == TLS_HW &&
 		    !test_bit(TLS_RX_DEV_CLOSED, &ctx->flags))
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_RX);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42..002cc5613bd 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -629,7 +629,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 	union tls_crypto_context tmp = {};
 	bool update = false;
 	int rc = 0;
-	int conf;
 
 	/* TLS and sockmap are mutually exclusive. A socket already in a
 	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
@@ -709,7 +708,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 
 	if (tx) {
 		rc = tls_set_device_offload(sk);
-		conf = TLS_HW;
 		if (!rc) {
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
@@ -725,11 +723,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
 			}
-			conf = TLS_SW;
+			WRITE_ONCE(ctx->tx_conf, TLS_SW);
 		}
 	} else {
 		rc = tls_set_device_offload_rx(sk, ctx);
-		conf = TLS_HW;
 		if (!rc) {
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
 			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
@@ -745,16 +742,12 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
 				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
 			}
-			conf = TLS_SW;
+			WRITE_ONCE(ctx->rx_conf, TLS_SW);
 		}
 		if (!update)
 			tls_sw_strparser_arm(sk, ctx);
 	}
 
-	if (tx)
-		ctx->tx_conf = conf;
-	else
-		ctx->rx_conf = conf;
 	update_sk_prot(sk, ctx);
 
 	if (update)
@@ -794,7 +787,7 @@ static int do_tls_setsockopt_tx_zc(struct sock *sk, sockptr_t optval,
 	if (value > 1)
 		return -EINVAL;
 
-	ctx->zerocopy_sendfile = value;
+	WRITE_ONCE(ctx->zerocopy_sendfile, value);
 
 	return 0;
 }
@@ -822,7 +815,7 @@ static int do_tls_setsockopt_no_pad(struct sock *sk, sockptr_t optval,
 	lock_sock(sk);
 	rc = -EINVAL;
 	if (ctx->rx_conf == TLS_SW || ctx->rx_conf == TLS_HW) {
-		ctx->rx_no_pad = val;
+		WRITE_ONCE(ctx->rx_no_pad, val);
 		tls_update_rx_zc_capable(ctx);
 		rc = 0;
 	}
@@ -1078,8 +1071,8 @@ static int tls_init(struct sock *sk)
 		goto out;
 	}
 
-	ctx->tx_conf = TLS_BASE;
-	ctx->rx_conf = TLS_BASE;
+	WRITE_ONCE(ctx->tx_conf, TLS_BASE);
+	WRITE_ONCE(ctx->rx_conf, TLS_BASE);
 	ctx->tx_max_payload_len = TLS_MAX_PAYLOAD_SIZE;
 	update_sk_prot(sk, ctx);
 out:
@@ -1105,10 +1098,8 @@ static void tls_update(struct sock *sk, struct proto *p,
 	}
 }
 
-static u16 tls_user_config(struct tls_context *ctx, bool tx)
+static u16 tls_user_config(u8 config)
 {
-	u16 config = tx ? ctx->tx_conf : ctx->rx_conf;
-
 	switch (config) {
 	case TLS_BASE:
 		return TLS_CONF_BASE;
@@ -1125,6 +1116,7 @@ static int tls_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin)
 	u16 version, cipher_type;
 	struct tls_context *ctx;
 	struct nlattr *start;
+	u8 tx_conf, rx_conf;
 	int err;
 
 	start = nla_nest_start_noflag(skb, INET_ULP_INFO_TLS);
@@ -1149,20 +1141,22 @@ static int tls_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin)
 		if (err)
 			goto nla_failure;
 	}
-	err = nla_put_u16(skb, TLS_INFO_TXCONF, tls_user_config(ctx, true));
+	tx_conf = READ_ONCE(ctx->tx_conf);
+	rx_conf = READ_ONCE(ctx->rx_conf);
+	err = nla_put_u16(skb, TLS_INFO_TXCONF, tls_user_config(tx_conf));
 	if (err)
 		goto nla_failure;
 
-	err = nla_put_u16(skb, TLS_INFO_RXCONF, tls_user_config(ctx, false));
+	err = nla_put_u16(skb, TLS_INFO_RXCONF, tls_user_config(rx_conf));
 	if (err)
 		goto nla_failure;
 
-	if (ctx->tx_conf == TLS_HW && ctx->zerocopy_sendfile) {
+	if (tx_conf == TLS_HW && READ_ONCE(ctx->zerocopy_sendfile)) {
 		err = nla_put_flag(skb, TLS_INFO_ZC_RO_TX);
 		if (err)
 			goto nla_failure;
 	}
-	if (ctx->rx_no_pad) {
+	if (READ_ONCE(ctx->rx_no_pad)) {
 		err = nla_put_flag(skb, TLS_INFO_RX_NO_PAD);
 		if (err)
 			goto nla_failure;
-- 
2.43.0

