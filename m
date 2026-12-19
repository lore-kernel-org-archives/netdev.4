Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722411;
	b=h/32m+BfpzUzwogOoEmrzSSrdOrz5WBkVgRmzV3xWL0T51PtHAlyr3RRTC+k2TRuveyF
	 Ez6rxdRDH+DJLM/I/pxC4PQqgQB+bU8X8FOEn2U7EIe782UmJ9rdmMwdAlbWaGZZvjhrd
	 NZqzJNf6A1RpaKbmAiacPfSPytq4yuUKIQ6KjftmmWzO8CLyEjFg0o+7gg/6IiQJ7aWFp
	 TQJie7qfPlqAJLx1ZVzRL0+QBpU8y7vSJwSx6tZNt8zCa6RktO7VEjVommlwpm32hv3PZ
	 DZgVPsyYZT21LNSxUfqDkrvrkRvWLRsFdfZXlZZA3QqQF99OYar3pgPUrYcSbuLH6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
	b=sgAQubUkOjIC3iKK0DO9TmSp9KqADn7ao/dzahy1utMlp4QYiTFITzLdRrvNVpDPP+0Y
	 cSkRY8ErnKB6j2d6idqqUzl2gBCU1QZyQoTj6fdJddqQvMzxlHGLIP1bIwJQbazkILeR5
	 oBe5Ymh+BHDeMIT2XRPQ69zaCDEXSMOPndpg7QwNZ7y0NTHOhKwWauRPFg83pB33i4agR
	 ktWSA+5l3oFBr6WAr+tzjgVb+h9wfhSYNzancHoL1h3P/j9Tc7FwVvPSaUmQhrUXNOtk4
	 iCQ/VM4Xrk3AQENOcj2gxFvqLYY2zAWHzDBooaMeyjOq2vVXCUgfIM7zt+b9TytLf8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=iUOxfItT;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1392606A6AD
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1392606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=iUOxfItT
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59c999af7so3106375ad.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797722408; x=1798327208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
        b=iUOxfItTJxyJwJPRG4ylcaYhBjYQIZPIBi8EfKtxNYM8b9cMSAXFg5pEfaFhCD0UsX
         ubSzl/ffABcIZJmujBQ8e5DwaZ1T0oQIL7g0rd5cDKzBgv4aojtKRbkiYlj7GeSzVbRf
         GwJF1/DSr5ryLObemJnxW9XhTIz6CIlevLWRSynHxZPXKTth+8zrSR/HpPAFZS5rYkNF
         OuF/p7mCCuHu5FnCNsnmZ9V4RDZd9qphzCYExCqYsd8WyUx5mLg3XKUg8Rh6Xs/80ako
         sUefNRkI3BFkVwTnzfkhkWBXWoWRtUomIW+A2xqOPX+M9b6pg0WGLw2/9SwLuzfboto8
         3x8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722408; x=1798327208;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
        b=g+Yt8/9UnTaLT3DR7MIt4XlXUyPT/MvaBxws+FC2zKHZuwBc7c68FP5oAH9+qDaRTl
         jwYm0cvraPV4gGRz1FC+PeUne8+IPO9ZFLr7q4ZMlgGHcXc95OSjAdACAufALaqQxSfg
         Mqddu2uSqZSxEZhef87YpY5ucIjzhDHjAVTtjM6eQNaJX/GWITbnlIzIRJRRzKiZN7uc
         oD82/n7yBLLf1yFywKHLXCNj+24VfX+Cf/Pqq0M8VEYWqNhl+VsxlxD00wkZAYpMPdEs
         9p9SuqVljtmQf9M+geQW6sp6qsb9bbZu6YZD9bf9FMD3yl6Gy6yxNvZ2oXrSVs6OWCup
         Ps8A==
X-Forwarded-Encrypted: i=1; AL+hErGAbFXBD0V6KDgoPGK1CTGkqYT70uxNBUnFiR/mimaJVkFlviyMvHXsEzya/PFp0Vn8Ml3Fmk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhCeYpNthqbbp5Jc3JuyfytDA95r9IfR/ONHFBTOUmlqf0D2f+
	4GIZU72CcM4MGT3NpYcw4o5/rFvm/6qYe9KVP7gNYeGIMwdsRFoRVhkcIeVKrfqDz1Q=
X-Gm-Gg: AZFdTZe9if+nV3S3sUzW3F3UAopOCZ+CcfTrldHfZVd6EXpz0NqQEJ4zV/MtI1BdUc7
	BUcQxlts8WmWDaBp79BVsdGuPSOQpFgfvIT7O6vPmcUlGI3pExVaM4UNpg62ULlSjzD7b4wCKuY
	Iu41ALajDDOuliTq+M/Tvgnm7/WWTzFerk1Pf0FWxOjAq5E5PEt+HYwVxTA17fkYlhf0i0opHad
	AfmzfTPvznWD6oZqSQ0c2oggE4nHtWZg/A4IEdjf5gAnKWmZjVjzb9KERsvN0clUAdbRvI//7bY
	5231KsBoK4dqxLjU0UheAb40kp6aY0Do/Pa1KcYHumPAL83LY0dpieLLycc+k6EaZR6YFhxP/ui
	cPd0U8gNgk1SteKwrIJROJsssJCjgcHJnXHbKmyArUHL4FRQHgloau+hfR4RuH8K3AwyFGAghFJ
	2Ab8JVZ2vNKwaRZuQ5s95f1EBE/QcPfkJLQoKYu5ukGi9ahYBU3DsJ08YGXS+FgH9MW2Ve/2UQM
	hE/NpXcbXIVFSuMTzJK4g6UWYo2lP27rX5a9cqL7/HFV06lrGGfFTnLmF1BRaeS4I96X7bW7Hns
	WHOvVLrVvNKyKNULdjWWu6NdkcgCQ2dOtIlf1/kEAOBAhc/6daMVwBjCw8LRWuo1XOsA12uVqd4
	FsGQS3Mm4r+H0MgmoDszynrMZDYNSQ/3/+8UnkwUZMD7L+gjs2+KfPY84
X-Received: by 2002:a17:903:22c6:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f58ccbced6mr22827165ad.37.1797722408090;
        Sat, 19 Dec 2026 15:20:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm12940615ad.46.2026.12.19.15.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:20:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Oliver Neukum <oliver@neukum.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net v2] net: usb: cdc_ncm: ensure low-mem NTB size forces a short packet
Date: Sat, 19 Dec 2026 23:20:05 +0000
Message-ID: <20261219232005.94467-1-william@wkennington.com>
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
Content-Type: text/plain; charset=UTF-8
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
Changes in v2:
- Wrap the ctx->tx_curr_size <= USB_CDC_NCM_NTB_MIN_OUT_SIZE check in
  cdc_ncm_fill_tx_frame() to 80 columns for netdev checkpatch.
- Add Bjørn Mork <bjorn@mork.no> to Cc per netdev cc_maintainers.
- Rebase onto current net/main (no code conflicts).
- Link to v1: https://lore.kernel.org/r/20261218072728.3477353-1-william@wkennington.com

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
- Build testing: compiled drivers/net/usb/cdc_ncm.o on net/main with
  ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings). Not compiled for ARCH=x86_64 or ARCH=arm64 upstream (the
  backport compiled for ARMv7 on Linux 5.15).
- Tool-assisted preparation: Gemini assisted in porting the downstream fix
  upstream, adding the READ_ONCE()/WRITE_ONCE() accessors on ctx->tx_max,
  drafting the commit message, and running checkpatch.pl, compile checks,
  and the v7.4-rc7 fault-injection verification scripts.

 drivers/net/usb/cdc_ncm.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/cdc_ncm.c b/drivers/net/usb/cdc_ncm.c
index e92dc7f011ea..fd17e3ef4221 100644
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
@@ -1252,7 +1254,8 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 			 */
 			if (skb_out == NULL) {
 				/* If even the smallest allocation fails, abort. */
-				if (ctx->tx_curr_size == USB_CDC_NCM_NTB_MIN_OUT_SIZE)
+				if (ctx->tx_curr_size <=
+				    USB_CDC_NCM_NTB_MIN_OUT_SIZE)
 					goto alloc_failed;
 				ctx->tx_low_mem_max_cnt = min(ctx->tx_low_mem_max_cnt + 1,
 							      (unsigned)CDC_NCM_LOW_MEM_MAX_CNT);
@@ -1269,6 +1272,10 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 					(u32)USB_CDC_NCM_NTB_MIN_OUT_SIZE);
 			else
 				ctx->tx_curr_size = USB_CDC_NCM_NTB_MIN_OUT_SIZE;
+			ctx->tx_curr_size = min(ctx->tx_curr_size, tx_max);
+			if (ctx->tx_curr_size < tx_max &&
+			    ctx->tx_curr_size % dev->maxpacket == 0)
+				ctx->tx_curr_size++;
 			skb_out = alloc_skb(ctx->tx_curr_size, GFP_ATOMIC);
 
 			/* No allocation possible so we will abort */

base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.98.0.rc2.307.g244b56dba8-goog

