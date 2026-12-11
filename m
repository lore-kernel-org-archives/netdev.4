Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974024;
	b=vwIT1zEptnDp/z5zU6kmQVNKoNtBYZEnu+tF/eznIUyV1vojIOlrvO2QuBEMilV9LA/1
	 0h3J+qWCQf9qW9ygKXi9yr9bDdMjec2Bd+x0zr6CKwwTgDCrHNcJHk3vKtnQA2cjn4JE2
	 VqZWmUaPveHNYrSE2r9r4lBjNsmChNu0PAquZnZQeg2Psv36sx3uJeuLlcWoiAFu+sARN
	 eEhA99mubbbpOhIA3lQwL9uNZbMvF0YsCAADm5WlfW9t7kqU/++08C3C8x0RLSmq6FEfw
	 HPSLSBRYZQIBCpCQCQXUBQxmgQp/xkpK2PbtJDQvu70nUNlEeHHgMi34tt/Tp3iIXNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
	b=LxgvZFMBCl+6FHdVbFwt+PkphtippHvrWAiAwkMk4v/uO0oWuuIyY3Q1H0z6uWaHg+QX
	 7J8UR/+letX6FguuKqcCT0NzEZEaTQ/nbTU2/WbAeEnWUXFgmmqVHkudipgCmRJoyG/CP
	 oKHX2i+6or61Uk6f4s1dZPvUMVEAgfkRBogEUzcJY7rMCrZrTcY5w8TjDAeMt/oA8l5iL
	 20xYe07jnJDu//U7QWwVYYq9S03AfXqkQ4rtivjuhQoFTw5KVfeKzxOG1aTwGSaXEPhJ3
	 VtuM3cWqh0O+5PWgMuM9FTFHWkCQxMZZyB9UlJUwo324RZWeMTpwRFu/ZVMPw5T8KVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9BKQqbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31B3606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9BKQqbJ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57148b8ec14so144482b6e.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974022; cv=none;
        d=google.com; s=arc-20260327;
        b=SRZsw7AxvXOHWuuChN1w2v5LU2HywQiQGDCRU+flh5CmCN52WkZ88mR9utCB1Jpzfv
         azfSH48LFOFOGbLMdX0PiisFaAqQtSvKKEJFq3sxCTx+uZZxrhZrQH0CyqDT38zYtwfo
         4zjnizFHpifvMDU3OvfDINgTHArLcVvlk7if17KZ9LJsT1HPvAEcBBldbcd66OPIz4Ix
         ZE77KreUIkEXiST+8JmVO1myOsp6E8eiQjYwvHRxA/ADdp8gFQrl9QEfvXmfeZblV14j
         iiRKfpia1m0/XFPfK7aM3u7bncVURTRNDiT6i2gM4Lyx8V4LMQDFPmF11l543EM5DZIR
         URGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        fh=2bV7qs1rUckRoA0Q9QzIDAiibvYbcd+BViVaHrZuS4w=;
        b=L2D8j8veJFFOLdKy1/loAEBsabsAStzCImLiY69t1jpqd7FiVANXNRMrLZfMIZ3GgV
         dQiaN1YWADFP9BgHrFxvGfpMVo+RT8q65gyjmCAf69y0HEf1c/fPLmI+mkE0gmO/UVkx
         62mhHc40LAOOj3f1/XqSyUE2Fyibwzg/fGDKTik3omtQWfvI3s3scQTOYpfxnIwEa5oG
         VsEFT2jEKJL9wGqPvgCmF5Nq1q3hxnDA4WEyvXfujAvigFnlvJX4HFWjSzk/qc20bbSg
         Q/LPw/Urpn8l8LiZUEFTZcfsNmpurq8+S7Rxrcog+JhujsXgI9wRaCF12DADQbzNruNr
         SRxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974022; x=1797578822; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        b=M9BKQqbJ2D++jpTgfYlo6O6hNcREKSM80EyUc9p6saSWe7c1LWBP5SlorV/xmFUOcq
         rt7VurgAOX8fzt0VZSUiyBFtHb2Vsp5pyTiuz5SuP0Nv/gaUg6ZlS84uejoWuX6KVd59
         VIfsOBJ3tlM2JD/CEw+M81kUJz++PfbMJbfIO3Cz7j9Sg/8+etHRK9ikb0AskwOWXfKG
         FmeLwsYGOAU/KkOh3knBc2HxLLSGWgaPOsbPx/Nz2eXsNS1Qv/50mDeqBDUWgkvSQVMv
         /pKaPQGP2alx2gWr1ACSa9mxq3IysPmqtjZesWfDG/92yjeou5jZJ+xTkBcr4gtEGjL4
         l4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974022; x=1797578822;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        b=C8f9zdSzjqtmORcA1SAl2L5NmDOPW7yAaV30p5Vh+/CnyE0XtxXQ2kfEuHa9CfY01V
         ulbEWRSnRo6Sm4+N6ObvZN8cN1QuBugLzeVX+r5kQS4dvrL7nIuf3oaYmlr/YQPPOXKC
         5MNhVsdrrDD2oEEbpoibetKXfmnHFPWDk9EhvAg+c4/8XHzEyzISIZqzAZqqjIoc7m0L
         qDj4+NolkrCJv6fn5OhtKaKSI8TtKLRKhpkYPo5OCCxUKsfrEf+DLvm15smv9b2Jh0c8
         WXegQYV5T0LS0+3lAugPg7b4cBMRvDbuWD6Feq30fyvrWMDDgFHw2WAHyibU74lCvCpa
         GdTw==
X-Gm-Message-State: APuU4Z/3G+/BGuShJLUyX5iTYjw1jT8Zp2Vzy/gj2+IgExUm5F15uu2F
	LMIRtR5U1CgPfMrjWcgyPFUJPxbStloh4FcedrkB3PvZ5ddGdCoc+S7MGq8ZF7ThXxkl3iC63VB
	MVFDUc8USKFnpAKZgRkkyvO2ewlonSQ==
X-Gm-Gg: AZFdTZdpLXUJ8VFLQWZWw3HqiNowW57GuDDGas1UDNfL54CEek8+PWzxzKZKXqCtuC+
	oDXDb1Wowh1owEID39QaNlGQ/3Kmreiw0lmedZWgmYlyeuPkmJkwl1MluMvuzE+Equ56N+XusGK
	oLvY+UZomsoGQn1Z3LzR5m25Ws34Szu5Z7f4Qo3htH8I5EJ6ofoQ1/3EAadBtKFIINR+CJGhIml
	8gGViaT6G1o7NpAsI+/V1l9ABGPBlPkyXUGvOdViILRL0fGoGGROvpbRGENZrp11n/pbd4kBpVm
	dkWq57Dqqn++aYp5rF2YBA7OuOeDRzSarH2SocNIXl9tAyddKajFMYiGlMXhP+IZlb/KCVCFFNw
	8KJy1mQ6qiqiA3lUtRU5Mq1Q+s2x8TcO1vPrTabkjpQxGwcYdJStcQNad
X-Received: by 2002:a05:6808:c2cb:b0:4d6:92b3:c1b7 with SMTP id
 5614622812f47-57fc6305126mr2042647b6e.58.1796974022556; Thu, 10 Dec 2026
 23:27:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 23:27:02 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 23:27:02 -0800
X-Gm-Features: Aa3M54rPRAYsfF2HC52uWyu4L97sg0t0NUUV9O3hb-w_58GyBe2E0zBATl-Y-pE
Message-ID: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
Subject: [PATCH net] veth: check active features in veth_gro_requested()
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

veth_gro_requested() currently checks dev->wanted_features & NETIF_F_GRO
instead of dev->features & NETIF_F_GRO.

When userspace attempts to enable NETIF_F_GRO on a running veth device,
__netdev_update_features() updates dev->wanted_features before invoking
veth_set_features(). If veth_napi_enable() fails (e.g. under memory
pressure with -ENOMEM), dev->features does not get NETIF_F_GRO set and
the per-queue NAPI structures remain uninitialized, while
dev->wanted_features still has NETIF_F_GRO set.

Subsequent paths that rely on veth_gro_requested(), such as veth_close(),
veth_enable_xdp(), and veth_disable_range_safe(), then wrongly assume
NAPI is active and call veth_napi_del() -> napi_disable() on
uninitialized NAPI instances, causing a NULL pointer dereference in
netdev_lock() / napi_disable() (or a permanent rtnl_lock deadlock if
napi->dev was already populated).

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), XDP no longer modifies NETIF_F_GRO in dev->features. Check
dev->features & NETIF_F_GRO in veth_gro_requested() so that it accurately
reflects whether GRO is actually enabled on the device.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
 drivers/net/veth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 911da9893..7a158041e 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)

 static bool veth_gro_requested(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return !!(dev->features & NETIF_F_GRO);
 }

 static int veth_enable_xdp_range(struct net_device *dev, int start, int end)
-- 
2.34.1
