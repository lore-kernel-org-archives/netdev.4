Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557222;
	b=MJSktn34OzD4vg9IWLBOEBRpJExippbBj3LM9GYCz2iL8/TtqcBTROGXyrF6oqFBT5Gb
	 cvI5Hb1tpEQ5mgJ4rim2iX5K4uRJfXjiBmKnTYGzfsr8vuWKCzy6sJEyEui/hyBNXJNQx
	 scHW0NH9yEORdzAhgJSk3Mg4sJhsAja47Ia7jmK8HfNR3dPET+mFANdYlxGk6qDYEYGmv
	 i8/EeBuaLKjiEuJ2A9sG6MqPkZpOK7gXZgP9n9x/gUGHmeidyQmnXQazuy5HN7mpMOe9v
	 0pXyk/KZ/3UqDNIzesnJO5Z1NGt3HGi/Yrsg0WL4cgR7HlUAQUVP9SYx8A24+5phASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=zONmGalPNb/ssAURSVQKwWI9gk/OZRGnrJkUuIskvFY=;
	b=pGGnEL2Q7z5ShhsU6dk+CtrQmUbfqO60rsxk+we7U5IZy3+FMyi0EunfvEyAdxGSfCWw
	 uHwUBq/TI4K/9gqD1GtCZtqdsYWaPM/dyncTxQH79dmK0Mn9AhAxRtEKT7zoo8lCiBYdx
	 nvkblI+g/gkHWEyH8TC07SnQwRX6ePSIPkaohUm6dHcbkHilTWFCZfYhT6+O3sQenuGT4
	 NiAC926qTx1+UoSgpHrIaljc24IZTgr5jqdkO87gPVd2M0t0SxnBtkDa79KO1vcwDkYxd
	 g4+37Ewy9uQHRqty7s6DxdtHdXms6x4w2G3FoBlyfDJzIMDm/GlwKpPf/ZOl+188IzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXA6YShl;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0DB606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXA6YShl
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1855316b3a.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796557221; x=1797162021; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zONmGalPNb/ssAURSVQKwWI9gk/OZRGnrJkUuIskvFY=;
        b=sXA6YShltkQlWuBMDEXVqB+QD6jfiPP3lUpP3wxNWGLYEnUDNQ08xL4QrtMVUJPYb2
         tZWNX56oNphAflbrGBaPUYKivJr3nAE5z/CwpIk8wd7KnWphrWF8Tp0RCLf7rG+NZ6hR
         akGxCkSi42NigKVuy+MKVZ3APjYP4Tg/g1WqlSe4cn2jKuKSnE/3auSJViYPKaNtmb58
         tSXCg4gYnG6e8+43fR+dB6LCveOn8XIOOQYeF8kkDuKvSF529adUBE6elMBIBHoloB3I
         bXtl2qQ2gBJkWURAfL8+ScSn4XmVBLr6ffZuaAkfyV1T2DLvYujRGTlpDEUlUzTGSEM+
         3/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796557221; x=1797162021;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zONmGalPNb/ssAURSVQKwWI9gk/OZRGnrJkUuIskvFY=;
        b=UlLrwKnGp0ayidUAm1VJ9qU7aZjbp4eWZZCQZF2LXKBtqwEPzXv7eiYamW3y2c9J41
         8rNA7dKyePAPB2o5B745BwUfM8FTdUT+wrUm9qPgHgUFrIEMRe7HfsZ/wiLaOIX690Ze
         9yRT0H5iMMi0sabat6sosJxtKZP7VBoDd+6yOfuu16euFr2M7ctX99DJuhv/GownrTzl
         0OdDmwa8FX0t8m8mt3yLzYJB6o9dPQLH/+v+ekkW++j9K0Z4A9eM0B7kh3VPR6r4O8Ug
         jIlY6oRGRGlnft4FXxReblEX9snoV+8pgiq9ONXcPHR5mY/f4lmGDVDW/P3fXZZ2KVH4
         G2Eg==
X-Gm-Message-State: APuU4Z8Dc13nPz5Zi39IkodQqRGTfSXKouohJcqpeK+z/xkYGlT9C0rW
	9ufEOkjR2zcZP//cuNiieeJmybmvyYCDdY7e3S2uPq5mo47aNMYIibzO
X-Gm-Gg: AZFdTZebkTWReRWzsZLzZRpQbCy5y1uB0qLSvX5tmYTr+ciKCb/3DpoBkgyDcXbJJ2I
	BmP3Kcla/iey9XWWcbEM1S/LUAq2nf8X/unkFEM2dIu+9/exCkpw/9I02aDNN8YYM+QoTsJAV0p
	0g3A34O/FdPZofh8Vdzqq/+GFKlxAbOtQmqpH4TA4JZY9FBZvmiT11kTWWGXtAqIaPN+rHWGDuH
	Gpibx/77qp8n11U727GgMHDoLW3N/+i81uPBH8y6nQN7GnX0okVgFPq5r9844VsTuUIinVH+yan
	oznNjVoEvce3RTLpJfH4ISLNaob+CYqlRygOWsyChoHFWWsWsza3SVbkCDjEYQYDt5KD5ALqHKg
	5D4jraBYT2gZaV3yyzQjYkkyehVpumfjYj3oNOl4ME4zWrsJC82pOJwcPJ8d0A7ucgNdwZUj638
	0M7SvM4426bW1NOnzDxvSgG9xyePn135/k+hRMpyDIENnGzWUYzvvja+B0k/MIWQFswRj0LVVOS
	9XoQkYRj4LNMFux46lIXhI0hNgBljNy1lldCrXWV2QYotJQrrJU8CblACoPUb4goyja7UsxMPKs
	RvkHZR/BNeH3/M6u6egDK/lnGpU/l70r0IkYhwzokTTvCyXzTyAUyU1vyU6zhf6DO8hJRITZlr9
	MVQEmtKsr1GcKM1V41EXL/USCPbmOMfdWrwpL78cfDJd1C+cl/PmFnXLgF5RF+LaVhf9LQaBCEC
	OByMbFoaKFhfNyiQ3+FpZ1jG8SXBMnXBjJCeDJmB2RHvWH63F+v7dLGtKG7oaDaVx0ail41swfb
	HI=
X-Received: by 2002:a05:6a00:a8f:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e147169831mr843025b3a.33.1796557221303;
        Sun, 06 Dec 2026 03:40:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e996csm4416738b3a.17.2026.12.06.03.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:40:20 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 06 Dec 2026 20:40:11 +0900
Subject: [PATCH net] netdevsim: fix use-after-free of skb in nsim_napi_rx()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-b4-netdevsim-rx-uaf-v1-1-d314e4a9b303@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJpJFWsC/yWM0QqCQBBFf0XucwM6pGz9SvTgrrM1QVvsqAjiv
 7fp47ncc1aYZBXDtVqRZVbTTyrQnCqEZ58eQjoUBtfcNVx35M+UZBxkNn1TXmjqI7W+Dc7xhR1
 HFPObJeqyV28ob9yP0Sb/kjD+e9i2HzDILrt8AAAA
X-Change-ID: 20261206-b4-netdevsim-rx-uaf-5b5c8829282f
To: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Breno Leitao <leitao@debian.org>
Cc: netdev@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

nsim_napi_rx() reads the skb's queue_mapping after skb_queue_tail()
has queued it on the peer's RX queue, where the peer's NAPI poll may
already have dequeued and freed it on another CPU.

With AF_PACKET senders on one device, threaded NAPI on its peer and a
2 ms udelay() after skb_queue_tail() to widen the window, KASAN
reports it within seconds:

  BUG: KASAN: slab-use-after-free in nsim_start_xmit+0x693/0x6c0
  Read of size 2 at addr ff1100010124a57c by task python3/200
  Call Trace:
   nsim_start_xmit+0x693/0x6c0
   __dev_direct_xmit+0x2d1/0x420
   packet_xmit+0x195/0x2c0
  Freed by task 190:
   kmem_cache_free+0xf8/0x390
   __netif_receive_skb_core+0x2155/0x2e30
   ...
   gro_receive_skb+0x4f2/0xb10
   nsim_poll+0xe2/0x420

Read queue_mapping before queueing the skb.

Found with a prototype static analysis tool I am developing. The
analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5).

Fixes: ff2ac4df58ad ("netdevsim: implement peer queue flow control")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
I found this with a prototype static analysis tool I am developing. It
checks drivers against ownership contracts of the networking core, and
flagged the skb read after skb_queue_tail() hands the skb to NAPI.

The analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5). I reviewed every line of the patch and the commit
message, and re-ran the reproducer myself.

Tested in a QEMU guest with KASAN on net (6902a2bb708c). With a 2 ms
udelay() added before the read to widen the window, the report shows
within 10 s without this patch, and not once in 600 s with it. Without
the delay it hit once in two 30-minute runs on v7.3. The netdevsim
peer.sh selftest passes with this patch.
---
 drivers/net/netdevsim/netdev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
index eebc02ccc4a9..b68b108a1fc7 100644
--- a/drivers/net/netdevsim/netdev.c
+++ b/drivers/net/netdevsim/netdev.c
@@ -85,6 +85,8 @@ static void nsim_stop_tx_queue(struct net_device *tx_dev,
 static int nsim_napi_rx(struct net_device *tx_dev, struct net_device *rx_dev,
 			struct nsim_rq *rq, struct sk_buff *skb)
 {
+	u16 idx = skb_get_queue_mapping(skb);
+
 	if (skb_queue_len(&rq->skb_queue) > NSIM_RING_SIZE) {
 		dev_kfree_skb_any(skb);
 		return NET_RX_DROP;
@@ -94,8 +96,7 @@ static int nsim_napi_rx(struct net_device *tx_dev, struct net_device *rx_dev,
 
 	/* Stop the peer TX queue avoiding dropping packets later */
 	if (skb_queue_len(&rq->skb_queue) >= NSIM_RING_SIZE)
-		nsim_stop_tx_queue(tx_dev, rx_dev, rq,
-				   skb_get_queue_mapping(skb));
+		nsim_stop_tx_queue(tx_dev, rx_dev, rq, idx);
 
 	return NET_RX_SUCCESS;
 }

---
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261206-b4-netdevsim-rx-uaf-5b5c8829282f

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

