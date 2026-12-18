Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616807;
	b=Wquh4yxQ0TPguyvtBz1VbOV3n/2v0TDB6hWLjeW30SGfU9eeNrARG5lfCHelgFzTdfb+
	 Age19+x0vaSiIjAgpgWYOXuWzw1uotmp8fTHtDQn7LJcD7a4EwDLGd/gZwtrZpvdK16DG
	 RuKlcDx8u1YT/OE3CWrdRB4OTL5rA7KFOrTDSd/A5UawgTO4iWo+ZVPvZOIAXJYNqXvtP
	 5eJfUwtd282qTkfjY1hg4/3zM8ymnWXU5koluXGyPSyZr+xwag5SJ1Guev/O5hP2HExgx
	 q4ZSOPCMD3l/vXavgMHNo8RkPIZl3MOQD/Nk1k6nCOxCKDdODiJWJkS47ZPa0pPSrug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
	b=5THGEao9amgMwe5YaJ1/Q3VtWs9+GhMtOWVhI+fP/xdgGJI95n98dFaZvgaKujBaE1m9
	 ruVr8iBNteHHrMTs+Nw5XVg9wjkjBSwjuQuQvxLhNaqjzTvb8OQc7R4UOX8zdNn0Gv1+U
	 RfUvJhUxdEO7+p479BSOnrtDSnpedRKGOyOPDdBf0Rl+bQ6kpbLBpbBhylbDkVLyzaxO4
	 1Y7kL/0Ze+q3BnbHbgkjab5Aeoh5LO3TX6/zUb7uuiNNemtsiLfa8egyIezDML6yQv7Ot
	 Jb34gpINm8htGLivJiVLpJkB3lryhCdgzF6KQcHwHMYtjRgtTtW8q4OmCAMZinVYM2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GB56ZVk+;
	arc=none smtp.remote-ip=209.85.161.99
Received: from mail-oo1-f99.google.com (mail-oo1-f99.google.com [209.85.161.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C57A606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C57A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GB56ZVk+
Received: by mail-oo1-f99.google.com with SMTP id 006d021491bc7-70b875f6f1fso1967493eaf.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616805; x=1798221605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
        b=GB56ZVk+8FW/XTcsqQHagJMdZskpEp5x1M7+5alIOrwlqaCC21M3ILME/CoOcb8yW7
         EsqSGzeDqRbK2xOOwyA20y7MhlPc4wKLSz7fSzZeueQpCudEmNQRXJ0DSqOVVz/Jw2vC
         STgFx4ZS4WhhHDV95r0iNg7B/wornzAm5o5IOgvDsT6i4GMAuIonvDXTypXiu1u78vAX
         EJ++bWODxgXrf08ntpWLQpnOkKJC6uk7WkLN5WbVFmzEGHq2njonzJUPnKf8sAFXMmXj
         jtXEv2a8s393CL6juACUCiMOzOdiieZdq0NJ4MKyQpoI/DVYbSTwWda2ZtYOieOQpM2T
         Aojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616805; x=1798221605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwQxHjW1tB/URqAbLH02/TaEG23Ukky41eUBrxOnHoU=;
        b=dj1t8cenpThkT+kOxMWCISkrMgU+R94wF12o183wfVjzjsmEOmpwvDBlWjWEY5tFMX
         lArvKlJtmzwVJCCGi0xyaI1Tzp4mgF7z+PGjBtj+9h058+s83N5Wwd8/yCUGZTDbqp6h
         BgWne+25mZ9IW+jmVu3CnHUG/5+RxsvyAwZVVX432heytq+wDRfgfzMWHhOpRvD0e/+p
         e7tNvp3Hxik/muJ3afFP+zfuAeqB5Twm6wM4fBRO1UZmG6QojelxRUN8kARXoRzrhnUx
         snOStjw6RJP8P8Q+P+300hI3F32G6fsOvaS6C44n4/RP7vNq7QwkXaxr7rQ8RHnN6MWP
         dN1g==
X-Gm-Message-State: AB4q+uHFJ6xG9hX523PLU98ht9MShxo/300Cxxkl4sOuVYxzgN+eQ32u
	RyuFqzLIN0gplZazA7NB8orhURQpaiNs+sN21VLN3qRxAcsLbrsZaMFp7NPIvYlOTRjaREEmWP5
	rXzHHVOR9pYo3q8aVNT5slV1nQYEqkwwI6H6WnDKme/0yviDdMhhf
X-Gm-Gg: AZFdTZfZQqjbooFfRSfJxIIFMg+8lNX4whCjEAGXObxoXN2sPnuI+7Zl9DEOyGHnGGo
	kuQqz86GwACSqxdDKN74GXC6/IjvH8fHYuHfEGPR3lszLqDQNfoGssehHi8RP2PaFvycFgVtaoW
	uO/hRHIAC/LgkXnqDQI4C7fp4d9NAi7yky/4nQ9MHc2QrhCy9XeZhtJZanrD+0THdHochgpek7R
	REuxG+FGNEyw/sbaQw5OwAooiA9TF3Ri3dbaCNCTr5hdTVbMUyltpCW3FiMZqV3hOC5NRiD8mwH
	h3Tkx2ijsj3ciCx9NH+PeJJSotrQIsriFaiMTZHyPzxwLjYYi8H5wxit73FHL2LlydEZ6K/8Wg=
	=
X-Received: by 2002:a4a:ee0f:0:b0:71a:f121:3f7b with SMTP id 006d021491bc7-72a2a7930c5mr1962519eaf.68.1797616805329;
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa286c25sm403598eaf.13.2026.12.18.10.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:05 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 8841540A11;
	Fri, 18 Dec 2026 11:00:04 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 859E7DCE155; Fri, 18 Dec 2026 11:00:04 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	sd@queasysnail.net,
	john.fastabend@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tariqt@nvidia.com,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v8 2/3] tls: restrict device-down TX fallback to hardware TX sockets
Date: Fri, 18 Dec 2026 11:00:00 -0700
Message-ID: <20261218180001.50146-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218180001.50146-1-rjethwani@purestorage.com>
References: <20261218180001.50146-1-rjethwani@purestorage.com>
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

tls_device_down() sets sk_validate_xmit_skb to tls_validate_xmit_skb_sw()
on every offloaded TLS socket on the device, including hardware-RX
sockets without TX offload (RX-only, or software TLS TX).
tls_validate_xmit_skb_sw() passes the skb to tls_sw_fallback(), which
expects a tls_offload_context_tx in priv_ctx_tx, so such a socket can
crash when transmitting a payload skb. In the oops below, a payload skb
queued on the neighbour entry during the down/up cycle was flushed on
ARP reply:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  tls_sw_fallback+0x11b/0x450
  validate_xmit_skb.isra.0+0x14f/0x420
  __dev_queue_xmit+0x5e8/0xf30

Switch sk_validate_xmit_skb to tls_validate_xmit_skb_sw() only if it is
currently tls_validate_xmit_skb(). Record the switch in the new
TLS_TX_DEV_DOWN flag and call the TX tls_dev_del only when it is set,
instead of checking tx_conf. do_tls_setsockopt_conf() sets tx_conf after
tls_set_device_offload() has released device_offload_lock, so
tls_device_down() can see a context whose tls_dev_add() succeeded with
tx_conf not yet TLS_HW, skip the TX tls_dev_del and leak the driver
state.

For the same reason, set sk_validate_xmit_skb in
tls_set_device_offload() before releasing device_offload_lock.
Otherwise tls_device_down() could run between tls_device_attach() and
the store, skip the switch and the TX tls_dev_del, and setup would then
set tls_validate_xmit_skb() on a context already detached from the
device.

Contexts never return to tls_device_list, so TLS_TX_DEV_DOWN is never
cleared.

Tested on Mellanox ConnectX-6 Dx (Crypto Enabled): the crash reproduces
without this patch; with it, an RX-only socket survives interface
down/up and keeps receiving TLS records.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Fixes: 4799ac81e52a ("tls: Add rx inline crypto offload")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 include/net/tls.h    |  2 ++
 net/tls/tls_device.c | 11 ++++++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..f9540910b2e3 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -194,6 +194,8 @@ enum tls_context_flags {
 	 * tls_dev_del call in tls_device_down if it happens simultaneously.
 	 */
 	TLS_RX_DEV_CLOSED = 2,
+	/* tls_device_down() replaced tls_validate_xmit_skb(). */
+	TLS_TX_DEV_DOWN = 3,
 };
 
 struct cipher_context {
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 3ea764bdc949..3473299b16de 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1195,13 +1195,13 @@ int tls_set_device_offload(struct sock *sk)
 		goto release_lock;
 
 	tls_device_attach(ctx, sk, netdev);
-	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
 	 * will return true and the context might be accessed
 	 * by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
+	up_read(&device_offload_lock);
 	dev_put(netdev);
 
 	return 0;
@@ -1348,7 +1348,12 @@ static int tls_device_down(struct net_device *netdev)
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+		if (READ_ONCE(ctx->sk->sk_validate_xmit_skb) ==
+		    tls_validate_xmit_skb) {
+			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
+				   tls_validate_xmit_skb_sw);
+			set_bit(TLS_TX_DEV_DOWN, &ctx->flags);
+		}
 
 		list_move(&ctx->list, &list);
 	}
@@ -1372,7 +1377,7 @@ static int tls_device_down(struct net_device *netdev)
 		synchronize_net();
 
 		/* Release the offload context on the driver side. */
-		if (ctx->tx_conf == TLS_HW)
+		if (test_bit(TLS_TX_DEV_DOWN, &ctx->flags))
 			netdev->tlsdev_ops->tls_dev_del(netdev, ctx,
 							TLS_OFFLOAD_CTX_DIR_TX);
 		if (ctx->rx_conf == TLS_HW &&
-- 
2.50.1

