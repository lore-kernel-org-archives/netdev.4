Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578180;
	b=GfVQhOR3f8Q6seql8GJDWkUL6pwD29YtOTQOGRbYlTAgmonfG7AbsWJWhV+zOFBXVPLg
	 sKVmpAkHAHazH0L1sqRakoVnDy8W0Iz78KTQNVRyJHGo7R52dl3v4wefmJBZIxvnOzdle
	 qCWxRocux4BP2wtt/GEjmsiQvmq5EzsJQcmoJ4wUHlK+2xFDOfpIBu0XBpUWJWiH6JVz6
	 is0Gz0Eb13o+5ZNLQo17/C4Nl+o1Vf/gOIEoY1PqanfzOfUTHjCVG7kAUDwp/w78+pIPl
	 x7wAmY3HhgNoZRMH0fzdHwcM8uNUkO0ncmUz4M0SSOeMFaFqO2RuCoEndDuCw2dwcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
	b=vrzdXShXj9g3d8h/h+/DmFjBrDQPOqfc0ql5rV5GZ9ftNkEokvEaWMbzP8MsOZfBqfou
	 pL2XcGQoycE7Y+0IXRiLIcRLQSlxbQXBCQydfT1vSddr3108TPvMyR1MVxv5VpWjNh27n
	 18tc7CJlSHSLSYL5eGBNSMpza1HNgsQt84E9a4+/YFeryvkXdDhmCEweixOf3J6zUDKqd
	 zJtYtaenWewRBUhEqCp24u9ik5vctYZaA3YtRQQPLioZk9WJ7ghKEdBlYv71mZTnlQq8J
	 XhMye9xp99ubK9N8HuBtp2qpZqxQDkIdAVItg2R4FyZU/uotquJ0qnT0XTpIAQimnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0549E606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0549E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so1923605eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578179; x=1798182979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=L5QFdC9HeQ2dkaPmQlEEIGdZFRehy69Mw+ywEEpfzODb0SyFogs+DD+o8Ldi4l4UzP
         NnLC542mOtQmvoKYPfZNdXZt0kY2emP+Y4IdohrmCUE53nhzcQo/NYNCEk1nSQYgvIjB
         VufxKPHjsaSQRDq6Tj7ji9YP2qkTZX+H9QI/7ou9mM/Sbiq9/cnUv4e+6bo4rA+afJx8
         zH2ZZmpN/zscabtkl899dHZXhhPXK1RTiF7bTmqwuwgMJBHGZRbgEiXEcBTVQYgz4cQm
         k5R65qlXynVSk1hjpSG/4zTL5feFTy5nK+A14jn416bccPifzysckbkSkoPpOK1Q4J+i
         KJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578179; x=1798182979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=HNEPWUYsAahDvvcGkgnlCZrGGFssMFzzyWJAkMgItL0I16x3Nqef5J03oT/Lyxkst6
         8Toe2UMpNL73rXOI3pXzeSpbUOvif+AMeQPYy5PB2xOxtVCz0KIFn8wio031+1+0MY8t
         7ehzBF9rq6GHaoZ1pbyER9VV3dwfLoV0aH7zC3Dy9jPLmwo/YSTYgu6ztV6xukx3Pzce
         2iGsMzf2j1TiRb2tAETQJjryp3QCmjGs7alnqmxEcVEfRw/w1SMVeEk2zj5o6tQ9wRch
         pCJMUnGqBDkipE3NL/a1CVEgTwtXg4JQ3NI22wtTxhF8mcVW2OdHmmNLwJtFcYXn71sX
         RxnQ==
X-Gm-Message-State: AB4q+uG3c+W+wxvp3lkFlSEhq65M7biEO+8OTCGc8OCd2tzjI+Nacvj6
	ZYuUOPXi0PqvGKxNeH1+XidXPeWDTd6NM13ASJRJob9//Kps5UL3gWVe8lBVZ9oHRQ==
X-Gm-Gg: AZFdTZejOXVeZGIjD1nI1xM1wDpGuo/xuJ7fLeDfl5mnAS36Lmmj8vIxPV+TbbgExb+
	OOgbNUDgvqIRpGMVzixNjwsSZCd5Ad6uonDMzuAaTPU0tGfgT1jXaBt4OQj6X+Ico4uh9TOtBug
	xTUjMAGwuzvERTrCeVYLBG6O5ZXXfjdTJBNdpZ5sk1rzxJA+Lfo+2c49wQQWjncvaxlQRw2GOro
	OZYRWBOZRb6w+vwhIqn2CciJjU++PekXVtkH+1REkjuoBYp6IjrbuWzqxfbTGpK0bc2AxwFR91Y
	cHZxM0NplgdU9EBC7oJy9SmWvW0cv9eU3yTCk+3qViztCVGlCbUjOdtdn8IlV1fqyfJ6lchpEPQ
	tIAZLLO6MgykVwgHf/9LzitAEOhLAVhW2cpZkqCfWAPIf+Ud6yBfRwcpRQJx656jbwbM37toFwv
	t0KlHu1Nh7WJUPjGXRLFWXnVOS/Ih+KrbzP3SS/yEGBIFUHFulm6xxIIZYEMoapPQD2wzByZNXR
	0jmkuC+34h0XrpRW74p71wURlRqORTT4pfUDqt7vmhLrwNUqMMhveI96Nx4xKCb3RtYXq8eORRK
	lUVQAD9eC/GOMf/3IONO92F/hSvaEoiq4P3z7B6k3xF4bAdXQwtFriWtoKIY3n0Ywf1OHexjjv8
	NthqWfZ0FEc0=
X-Received: by 2002:a05:7300:50e:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a84d79479mr1489474eec.17.1797578178998;
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm13391143eec.25.2026.12.17.23.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+aeef9ea503bbb0ee@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 00:16:13 -0700
Message-ID: <20261218071613.496639-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

lan78xx_rx() splits one URB into frames and rejects a frame shorter than
the FCS, but never checks that it can also hold an ethernet header.  A
device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
pull, which skb_pull_inline() refuses.  The head comes from
net_hotdata.skb_small_head_cache, so the bytes past the frame are
uninitialised slab memory inside the object - an in-bounds read KASAN
cannot see.  They reach userspace as sockaddr_ll.sll_addr and
sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
core probes VID 0x0424/PID 0x7801 with no capability check.

Reject the frame, as usbnet's own rx_process() does for the drivers that
use it; no conforming device emits one this short.

A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
including kallsyms-resolvable pointers:

  [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
  [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
        kallsyms: shmem_file_operations+0
        kallsyms: ext4_file_vm_ops+0

With the patch the same reproducer leaks nothing.

Cc: stable@vger.kernel.org
Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000 Ethernet device driver")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..18284d487006 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -3962,7 +3962,7 @@ static int lan78xx_rx(struct lan78xx_net *dev, struct sk_buff *skb,
 			u32 frame_len;
 			struct sk_buff *skb2;
 
-			if (unlikely(size < ETH_FCS_LEN)) {
+			if (unlikely(size < ETH_HLEN + ETH_FCS_LEN)) {
 				netif_dbg(dev, rx_err, dev->net,
 					  "size err rx_cmd_a=0x%08x\n",
 					  rx_cmd_a);
-- 
2.43.0

