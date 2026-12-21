Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867554;
	b=RA9yG+8MsKiEpDwF13pjlz30TZUzlPVtL4Ap7Ocaw+uy06NFAzH79MJt89OuM050Ct4I
	 XZmO2qBDkSxdfBils1qZv00UnfpJLCfMFn7eiIrwzgW7fHl4Mu7Fjeth3gIO+CN5LaVJS
	 lePBCzS8mmvwMDEqzd22ykO2KiSRbMjiyaNcYXOQhvb9CrsOGPZcCeYtrQKGkZV1VS5Wt
	 dFrIHKoFtxHQwF6BGXjPFfOTVIXazn7h7ZjfP4dBZu7Z3Zuvf3KpyLjwZaQxsIr6OdUUC
	 /akAjstt6Wvi6Dt/zz3MndCP25b9WXf270b7pR/kFLse4jSaaed3N30aEqyLFxcDh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
	b=Tk8wWCW3c1eehl+FOSAGRz+P3hLp1pQCQqq60iXRJgwKUr6ei27DFlCDdhzHdQUzFxyd
	 BeYG8v5RhxlBIAbIgDJ3D6qBPylbsTuZ6q0zM7sLZ2Tw/h4j8MrLUcNra83Yz6NyAzIzx
	 oF1FXtMeiCQ/dW/JgkIz3+jeuZNX3GmsIcA9QW4M6XdyRG4cXe9EPFXpiUNsZjSkdnhQq
	 DoCLwURMGBgG0yR5+Rs9ESexIv+JOQq9CXhIyNpOpeFM7aIJBwE8r5c5okhGlHkaXJTiE
	 ORq+862KVP/XP+/+wBpdbccChOhjtCcgIk/3EFZOymu6UL1Oe3bqnUHolU3QfMuoXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssq+bqua;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80734606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80734606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssq+bqua
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2175540f8f.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867552; x=1798472352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
        b=ssq+bquaG8LZH90irBKKe2K9H6fhvzuS0lGl/denElNInF8IYQte+ugXA8zF9rK/T9
         FgUynVBzVh0p1OGZJy8CEvmZUEYfViejPZc/FdizXEjG2+v1pJ4WaKBk/DO+4FEZzqil
         brgqGNxEuGflDmg1PisnTSguMO9aUNxk+Ez9Tr7MDGTprJyReHZXzwfyEjvZDr9f6UmF
         FvXrip3U5hDcZhXNpOV6Hb/+gy+jgANo2eU9tKp/JpaLCLVjSMNfFaCataw+VBkeOSiT
         Z0X81PhmByMxClUDAVJuVdXxJXAnlhsPGW3rZOMwmh3u4bahDI2m7Zg2pkcagWb1fPcM
         R8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867552; x=1798472352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
        b=I4SuAa6WgQZxsRDYDyXyAmPH1qiKqdT4fdDH4bauFLEwY8TjTGS2VkEbCadf1tro0H
         CPh7X5AivfWiBXwBb9Vh/mLVRtJ3utupioGfPbufD0AeNQ6Ha2fQ8TZ1926aTV8cAo+v
         e4lWp5mlxwCNPeMeZYiiISu0rOQaRQy6DzZ0lGnH0Tf5JkSbfNG1MwaScN9hEEb3n7vn
         Nz5cEconZU658DoX8qWrfbhSlXsWogNkzhmSFXjDm5PhmVsr1K8WCrNpRO7wuaV1u01t
         3AQMI5QRy6hb4RF77w/lpE2+/fY3pxQOPHHEZ70wcnYhGa4aqHSi6Yz1CIDvljOaSRj1
         NUHA==
X-Gm-Message-State: AB4q+uGl9hxBv6e0XMWpjYVMiev9hcw0BVdhAdteVCkxHWEotej6Of+T
	dvWJD2t3GmFI7enbKj+NOUFGG6QJLn9Am61KlnHEDbsSno54BGcF70JpcR40J2eJ
X-Gm-Gg: AZFdTZeIqHZ5Q3eunRNfX/vOl02ABFRFWAOIWFLwWW4EvqpGXZNI5yaFxHJlkiaob8L
	9jkgxIunval/W9rQImXqvVUC2XBg4ypGQ4KV9ZHpdqPL9jUtkRy2sQl2llr13V1+eiRtkSVBJcS
	NWklKNfir6WYdTg7MV+HiZ8HSxU/RkYBPEPF8MhK8ukLggk0VVXAhj2kZlI0F8gr5ySEFHK2zNN
	D9Ypw4Uv3rrgXPVBzADxBM/mpV1+7TVJ+L8oWrOQMQ1ZajSHe+hoH/4MGnv+LUXroLI2QCTDYP2
	PLdU1kmZRVYtRX1PqETsK+ZmP/HmWzW3tE88FsQVfctwmFcrxUt2R7ZeN8ejSVcJH8WgcZJkg1q
	m01IwIl6HSB4VXSYmAo9ozYDWZ7X3mCjwDT5BjH28GOTBGFQw0c/BOYhwV03JMtWyr309hY7Eup
	t/DT8SbF3WIkw6wcIeAXYFcGhy7wDxygMFIHH8ugYP8DvoB7jg+0Lrg01B/eBOxTunxrbJulB3n
	9I9o7agibiefLsAqbE9KS+OWHTGrY4NYF3ryTPuHpi02nNXALo7bdLMXxmJcSplTsvZn7T+Oy6Y
	8D0lsUozRmRTErxDpzgzH0L9B2JbFeCDUwdxM39AHr7iGjF7aX/fKz8V1jrt00bA03axwafZBlS
	ge9VbhO9KEQ==
X-Received: by 2002:a05:6000:611:b0:4ef:8e1d:4cec with SMTP id ffacd0b85a97d-4ef8e1d509fmr9048186f8f.54.1797867551720;
        Mon, 21 Dec 2026 07:39:11 -0800 (PST)
Received: from debian13.8 ([78.241.145.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm11156629f8f.1.2026.12.21.07.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:39:11 -0800 (PST)
From: Olivier De Smet <olivier.2.smet@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-m68k@lists.linux-m68k.org,
	Olivier De Smet <olivier.2.smet@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
Date: Mon, 21 Dec 2026 16:35:46 +0100
Message-ID: <20261221153550.50992-1-olivier.2.smet@gmail.com>
X-Mailer: git-send-email 2.47.3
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

lance_interrupt() wakes the transmit queue when tx_full is set and
TX_BUFFS_AVAIL >= 0. TX_BUFFS_AVAIL is never negative, so the queue is
woken on any interrupt, including a receive interrupt that arrives
while the TX ring is still full. The next lance_start_xmit() then
finds no free descriptor, drops the frame and returns with the queue
stopped but tx_full cleared. Nothing wakes the queue again until the
TX watchdog fires five seconds later ("NETDEV WATCHDOG: ...: transmit
queue 0 timed out").

Only wake the queue when a descriptor is really free, and set tx_full
when lance_start_xmit() returns early on a full ring, so that the next
TX interrupt wakes the queue.

Seen on the MVME147 (GoMvme147 emulator), where a remote shell stalled
for several seconds, for example while running dmesg over telnet. The
code is shared by the other 7990 users (hplance). Not tested on real
hardware.

Emulator at https://github.com/OulanB/GoMvme147

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Olivier De Smet <olivier.2.smet@gmail.com>
---
 drivers/net/ethernet/amd/7990.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
index 27792a52b6cf..a4a87f0b0835 100644
--- a/drivers/net/ethernet/amd/7990.c
+++ b/drivers/net/ethernet/amd/7990.c
@@ -482,7 +482,7 @@ lance_interrupt(int irq, void *dev_id)
 		WRITERDP(lp, LE_C0_STRT);
 	}
 
-	if (lp->tx_full && netif_queue_stopped(dev) && (TX_BUFFS_AVAIL >= 0)) {
+	if (lp->tx_full && netif_queue_stopped(dev) && TX_BUFFS_AVAIL > 0) {
 		lp->tx_full = 0;
 		netif_wake_queue(dev);
 	}
@@ -547,6 +547,7 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	netif_stop_queue(dev);
 
 	if (!TX_BUFFS_AVAIL) {
+		lp->tx_full = 1;
 		dev_consume_skb_any(skb);
 		return NETDEV_TX_OK;
 	}
-- 
2.47.3

