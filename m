Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578851;
	b=XW7c9O/o0nVFDcG6Da63tBvbqVbiQfb3115RqWpcS2/AXbbd6DlQLFTJf7joGZFGPXQJ
	 tDW0AIVr4ULolM9j0Le16dGiawJmfXEK1xq2ktvlz3y6Bs8NjbzTrcsFVzWVC9I1yUlTL
	 bNYQVrSPIR+cH3Y7HKPSSebDCRQNdm1wEgqvAYiKNr18E1d9WOzYZXXxT4/JMVLv4Gj0S
	 p0/QfUhtM0VyizMr4tzHxgI50jpeorsPuJC0V/uicfFbaobR7j6YFI249huH9b4TsZuZd
	 bnSl37wITW5IaIeQnXBgvof9CyHpYHXMqi9wOYDGcrzodpAdcOPG5HyQ6cjslcaWXLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nl9vkVmV81R7kGn+gabwpAJB77329h16UdQ1MhShNZU=;
	b=1VfBMzSldorepla/WYJP3JzZTUKYzk6SNWe6CBklCIahJspupLKb7izvlJlaY2VISOGV
	 8Y/T3BMOstJgcl/eeyQ+c2hPFzZEy9jGkdM/AbrItWhECWL06DAipyOVxFqzMlSo3s2A0
	 Zy/8i/XGF/0PLEv+glA/VyLd2ph0xgSu5ILY9dACJvMhYL0YK21PqsSqZgPS7blHcDCmO
	 NOyv+52MS+GRxeKbIi4besiIiUlmNxVmKhfMHxUcHyhReQ8Z18CDQ0prQpy/AERMeIxai
	 H8bMSpyb1l2bHZ+D9EgwPGmUVpf7FtdKfsGLCdj1w/G3KFfiiWJH6mjXWkxnMPI+jZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=KJUe8VFe;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7372F606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7372F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=KJUe8VFe
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso736524a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797578851; x=1798183651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nl9vkVmV81R7kGn+gabwpAJB77329h16UdQ1MhShNZU=;
        b=KJUe8VFe8jC9RwW+Qiu3dz4uhambSkhJ2XPrKcr2dPPDLzIzfzzGeeqrK9QNroazSJ
         F4XyM9jPMLcJLguIZDUd8aKh5fPC6np5s6fks9iz9ZAUKl7UJasPJAj0wcp4Gbhd+PwQ
         ZTR4OTxuY9YKnZZiDphcCkFu5QOe6HFUfzXAkkxRFOCnHXR/1w9ApI+Nv83MJzA/y7HJ
         w/mulTkafW2McIfxMEnfxvdwIoMntiLnTEh4q++vtwEMD8HIhTWSMJIGKHniha2ky1f1
         oWWqQTykp9x+TLmyMz2me9OHzWaC3QkyHf4lqDvG+SnjyKWY9LjeCPgDpe/lD5URRPMQ
         xXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578851; x=1798183651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nl9vkVmV81R7kGn+gabwpAJB77329h16UdQ1MhShNZU=;
        b=HeBBwjrSq/k9L/YcnC3/bz+45Gjm/OoTBcodrYip3WNZqYHhGr2KiNwEDPm/UKh9kM
         EQzwFA2ogqK95kMxJt3o8Nbb3GbPwxJAW3kjDeMkQg/PQLUntTiX6v9pf3b36tBjDyGr
         O8m3sNu1n8K/YkNzeiaEdPfCb3tveymgjwmLHuARbtcCqF8MmIzC6GZ4wDJ7wrLwEH4M
         0t1ON2gF/0KtLZlWeKvJxDnskBUua4cfcxIKLpwUC81U4T9beqscxdXtrVzMDDQSBjLv
         Ielu6H0icuTZjqJwaftmoKZ2wna31cc5cpWkui2qRQclM4cRNX01BQ4RmtzuiUw83TvK
         4bSA==
X-Forwarded-Encrypted: i=1; AL+hErE6+Tnp91GwUnbgZaMSGdrY64KFhGjdT4grIX9h14FKroY/zqcJrykEXyTDVEZ14rbG3bchFMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdbpWUeuIj2kKvt/RcOjGL3Z8q1eRqcyGHz62hnSiLp722RWf1
	nnMiw5rlUQVkQNdHFP9K6+mMJ6R37/BgzfM2kJfbtjRijJYH/4gjD8/AfV7OjBn3cT8=
X-Gm-Gg: AZFdTZdoebem0UBG4nYsUo3mksja0hoWlm5CRWaAjNVuoHZfeWt5uCSo90K1+QbW/0G
	MYtyHqvt6FAM2VPQ0Md9BvVKGqxm2nMMJ8y0+BWKjZ8cKU69XcSftyKKbi41Qtr8iLT9kCCw/HE
	r9fvJx7GXws5oRlFJPoOkkLFAg8NbK0mHv/RY7gYkvCtSYltjPmwHydDLxsG3aKPzJD39lgm6Jh
	9irDpgudTJiMHkV4Lyok7BuZXgsa5KO78cBTVZEU24+XovAH7jsAZWKTk3gCS0VjUYpe9s1Ugfv
	00R1NimNP600CL76nBRDt28oxmgMKssid+pUBFSTU+vrQGAGr05Rag6qxh0I5x0UaKu3KzV/DkU
	9531Tp87YRD0o8XeBR3Tlj2zIs8kaDZVZ5Bs6vTGYK7xYUkeS6i7jK3/K3RVqntEt0md0lYKIa4
	ANPSbatRwgLEtdUvRYyVjOEA32H4tmKWlIB55VSZppUrSvf5SYNEk82nMwR2l/HMGRQFPZjci93
	S2MGWJlq5JX/TauaCJG6WlsqlqoUID5QhCNsrPyA3JiuGO0jHnkuEwYLWAp8g3AAoz7HqVb2HPP
	Vy9qiXOSSAlPwD9CHPfUV5g62gjsesuzvAkFRvb4t2fC1EZth6IKIefhlg7bFLpNcL4UEkVFIAQ
	33Bjml25KbHssA7js5lWkJFhbp1Iq+2bYbsU=
X-Received: by 2002:a17:90b:1dd1:b0:3b9:6a1f:a051 with SMTP id 98e67ed59e1d1-3b9701fa5f0mr3266340a91.19.1797578850520;
        Thu, 17 Dec 2026 23:27:30 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm19912322a91.17.2026.12.17.23.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:27:30 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Oliver Neukum <oliver@neukum.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net: usb: cdc_ncm: ensure low-mem NTB size forces a short packet
Date: Fri, 18 Dec 2026 07:27:28 +0000
Message-ID: <20261218072728.3477353-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

cdc_ncm_update_rxtx_max() increments ctx->tx_max by one byte whenever it is
smaller than dwNtbOutMaxSize and divisible by the bulk OUT maxpacket size,
so cdc_ncm_fill_tx_frame() always has room to append a trailing zero byte
and end shorter NTBs with a short USB packet.

The low-memory fallback in cdc_ncm_fill_tx_frame() skips that adjustment
and sets ctx->tx_curr_size directly to USB_CDC_NCM_NTB_MIN_OUT_SIZE (2048
bytes), or skb->len when larger. When a fallback NTB fills to an exact
multiple of dev->maxpacket equal to ctx->tx_curr_size (for example 2048
bytes on a high-speed link with a 16384-byte dwNtbOutMaxSize),
skb_out->len < ctx->tx_curr_size is false and no pad byte is appended.
Because cdc_ncm_info sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP,
usbnet_start_xmit() neither appends a pad byte nor sets URB_ZERO_PACKET.

The gadget keeps the bulk OUT transfer open and merges the start of the
next NTB into it, desynchronizing framing and dropping subsequent NTBs
(such as "Wrong NTH SIGN" in f_ncm) until a later short NTB restores
boundaries.

In addition, tx_max_store() allows setting ctx->tx_max below
USB_CDC_NCM_NTB_MIN_OUT_SIZE, and an oversized skb->len can exceed
ctx->tx_max, which would let the fallback exceed ctx->tx_max and skip the
short-packet adjustment.

Abort the full-size allocation failure when ctx->tx_curr_size <=
USB_CDC_NCM_NTB_MIN_OUT_SIZE, clamp the fallback ctx->tx_curr_size to
ctx->tx_max, and increment it by one byte when it is strictly smaller than
ctx->tx_max and divisible by dev->maxpacket. Snapshot ctx->tx_max once with
READ_ONCE() paired with WRITE_ONCE() in cdc_ncm_update_rxtx_max(), which
updates ctx->tx_max without netif_tx_lock_bh() when shrinking, so the clamp
and short-packet check observe a consistent bound.

Fixes: e1069bbfcf3b ("net: cdc_ncm: Reduce memory use when kernel memory low")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: netdev/net.git main (base-commit below; drivers/net/usb/cdc_ncm.c
  is identical between v7.4-rc7 and net/main).
- Runtime testing (v7.4-rc7, fault injection): tested the earlier 6-line
  diff (without the READ_ONCE()/WRITE_ONCE() accessors on ctx->tx_max) on
  an NPCM7xx (ARMv7) board running v7.4-rc7 over a high-speed USB link
  (maxpacket=512, tx_max=16384) to a 64-bit USB f_ncm gadget peer, with
  CONFIG_FAIL_PAGE_ALLOC enabled (min-order=3, ignore-gfp-wait=Y,
  probability=100, times=30, stacktrace-filtered to
  cdc_ncm_fill_tx_frame()):
  * With min_tx_pkt=1024, sending 40 1450-byte raw Ethernet frames hit the
    low-memory fallback 40 times with ctx->tx_curr_size=2049, emitting 40
    2049-byte NTBs and 40 usb_submit_urb() calls with
    transfer_buffer_length=2049 (verified via kprobes).
  * With default min_tx_pkt=14848, 20-frame bursts at 927 and 928 bytes
    also used ctx->tx_curr_size=2049 and emitted 18 2049-byte URBs (9
    each).
  * Post-fault IPv6 ping passed 5/5 (0% loss), followed by iperf3 TCP,
    bidirectional TCP, UDP 1200-byte, UDP 64-byte, and 20/20 IPv6 pings
    under load, with 0 "Wrong NTH SIGN" logs on the peer and no kernel
    warnings on either side.
- Runtime testing (full patch including READ_ONCE()/WRITE_ONCE()):
  backported and exercised on downstream Linux 5.15 ARMv7 hosts (NPCM7xx
  and AST2600) across four high-speed USB links to f_ncm gadgets under
  TCP, bidirectional TCP, and UDP iperf3 stress, with 0 TX drops/errors,
  0 "Wrong NTH SIGN" logs on peers, and no kernel warnings. The framing
  desync reproduced on downstream Linux 5.15 prior to the fix.
- Not exercised: the fault-injection run was not re-run after adding
  READ_ONCE()/WRITE_ONCE(); the single-byte skb_put_u8(skb_out, 0) branch
  at skb_out->len == 2048 had 0 kprobe hits; and cases where
  ctx->tx_curr_size >= ctx->tx_max, skb->len > ctx->tx_max, or concurrent
  tx_max_store() shrinking were not explicitly injected.
- Build testing: compiled drivers/net/usb/cdc_ncm.o on net/main (and
  v7.4-rc7) with ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y
  and CONFIG_PM=n (0 warnings). Not compiled for ARCH=x86_64 or ARCH=arm64
  upstream (the backport compiled for ARMv7 on Linux 5.15).
- Tool-assisted preparation: Gemini assisted in porting the downstream fix
  upstream, adding the READ_ONCE()/WRITE_ONCE() accessors on ctx->tx_max,
  drafting the commit message, and running checkpatch.pl, compile checks,
  and the v7.4-rc7 fault-injection verification scripts.

 drivers/net/usb/cdc_ncm.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/cdc_ncm.c b/drivers/net/usb/cdc_ncm.c
index e92dc7f011ea..9595fa25e710 100644
--- a/drivers/net/usb/cdc_ncm.c
+++ b/drivers/net/usb/cdc_ncm.c
@@ -457,10 +457,10 @@ static void cdc_ncm_update_rxtx_max(struct usbnet *dev, u32 new_rx, u32 new_tx)
 			dev_kfree_skb_any(ctx->tx_curr_skb);
 			ctx->tx_curr_skb = NULL;
 		}
-		ctx->tx_max = val;
+		WRITE_ONCE(ctx->tx_max, val);
 		netif_tx_unlock_bh(dev->net);
 	} else {
-		ctx->tx_max = val;
+		WRITE_ONCE(ctx->tx_max, val);
 	}
 
 	dev->hard_mtu = ctx->tx_max;
@@ -1242,8 +1242,10 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 
 	/* allocate a new OUT skb */
 	if (!skb_out) {
+		u32 tx_max = READ_ONCE(ctx->tx_max);
+
 		if (ctx->tx_low_mem_val == 0) {
-			ctx->tx_curr_size = ctx->tx_max;
+			ctx->tx_curr_size = tx_max;
 			skb_out = alloc_skb(ctx->tx_curr_size, GFP_ATOMIC);
 			/* If the memory allocation fails we will wait longer
 			 * each time before attempting another full size
@@ -1252,7 +1254,7 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 			 */
 			if (skb_out == NULL) {
 				/* If even the smallest allocation fails, abort. */
-				if (ctx->tx_curr_size == USB_CDC_NCM_NTB_MIN_OUT_SIZE)
+				if (ctx->tx_curr_size <= USB_CDC_NCM_NTB_MIN_OUT_SIZE)
 					goto alloc_failed;
 				ctx->tx_low_mem_max_cnt = min(ctx->tx_low_mem_max_cnt + 1,
 							      (unsigned)CDC_NCM_LOW_MEM_MAX_CNT);
@@ -1269,6 +1271,10 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 					(u32)USB_CDC_NCM_NTB_MIN_OUT_SIZE);
 			else
 				ctx->tx_curr_size = USB_CDC_NCM_NTB_MIN_OUT_SIZE;
+			ctx->tx_curr_size = min(ctx->tx_curr_size, tx_max);
+			if (ctx->tx_curr_size < tx_max &&
+			    ctx->tx_curr_size % dev->maxpacket == 0)
+				ctx->tx_curr_size++;
 			skb_out = alloc_skb(ctx->tx_curr_size, GFP_ATOMIC);
 
 			/* No allocation possible so we will abort */

base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

