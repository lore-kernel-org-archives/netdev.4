Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928764;
	b=Ng6IjeTVkE+2sH29fJQwecKLW3gHDrb9xf4qVxJrAQb3erWkxDlgi+EWl4f5jvf0+pX7
	 8Gz1kFlvW+oUe+110zhRQDLMaMpn/KZX1RzEWdRklS/eTKGq9UR7RgL6CMeWQeg2TxLp4
	 X4fe5MA19N1QUDRg/WntwL+jaIrGnwsvr5e1Jt96WDF+KOMpxjQ0jBMGCLWo0yMEgDVBT
	 Tje+J36pDtKfsKk82zrgxop1whi6/M6mRVoJdb0L6TU+hZC5le9xEfQIP1nJeo3w1vLaG
	 W4BkXVr2Q1f+4/n+XDHWcyyDM6/97Ba4f8dGrPZ4vVgipMsnkIJNPreLANEjaNGSutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
	b=3gQysWXSNiK5iNF5+8urN/fdjFd9amT73YYDm6rQFftLgTzL++YkRX4bVBLySbtFVRUP
	 zOUM+JNXfJotTgTb+LNFDC9ag8kh+4gyBWxqhKL3ljMWDQ+zRqzZZ3833AkFGxfP7kYXs
	 UYYAE2Df8DvTrBKY5pcRktFm2Y4cQEdvCPhWV1XQ3WvITBJKuJkC0AcAvCJSidRy5L4UY
	 7YQWiAYLkoLus4LMjJS4jcfs8DMgyDu0uuCNffSnPcPYc4tzGGj7vQzYQmn/+f23erohH
	 GN2/OOLIe2aBXNJmxOeXgJinxvXNl2Pj+fSBoHwHXyiIMESAkV+6p2mUx9WD9M5WqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HarjGNyv;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58700606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HarjGNyv
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5578d07096so209539866b.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928763; x=1797533563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
        b=HarjGNyvxWmN7imkuv3I8ujVsubUEjwKEGUIFvBgp5s1Ybkg09Se5SYUI7+Fkt5l3j
         RVliF4tdmEAlDMazEHHAl3pPpjbS78EKPrlZCAL8oLZlVyXWKRzsGMvx3rheYbsibOJO
         ktqffjn5g3bePux8kFFrMC6Om3tZrmmGhmuJLKo/pV6MwSAobKTa02LwMUe3bDh9EwBg
         r8WWH2GIcdLQEwD3gzY8GgO6hZp3dn1858/SWCl4kIZzy4FH6Fo1uh7CkBluWJI/PWah
         GdWUlxEXrU6mDVpw7G/1HeqzpRP02ORSi2DMbLScE9CsQod4I79LyGGlS75d/OhQ8nrm
         UDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928763; x=1797533563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
        b=jw8OwlPPK9nPnSgeGc6fV85nOH3eHQmLJ2b72kMho42s+XHSzYSfGhREyB0wl9F3Bh
         H1prVKI+zEH/oWwP+v5k8JxTIeERtHpsJfsAx00wWE5lYHi9zB6LQytc+9Lc8o0n4kkM
         FcYuLrXoaFvoab3BmYtQeqWWn87jQxq7vwGWfQMm7pdCytY4NgfT+2Z37SQVVtsRPkMh
         lrjVpg+ed1fHn8iP3Gj/A8Qa5tXwyqGqwu4z9dMU/481b1+1lJf/wZBaFUsFMOlTemsY
         LOpXHd+Q5rqvoztxtjFYi9qKbqIUEjJGnOFV2usBBPkb5jFF5L8d3uS/G/JWqstx2cRq
         E5Bg==
X-Gm-Message-State: APuU4Z8mUDjsj+9KCUtjoCAMLI46rVu5hv8TsJUcu57OBVlEYlM+i8LJ
	X1353Ijkbk9TYzBX611BGzihUrYf0yrjyQuFzcAWaROYzeuOWCjmI2ACyNSbKy51iFS6krTDv1E
	OMR3R/00=
X-Gm-Gg: AZFdTZf+a3vlXgjMVOsQmOtmSt+PVH5VMTPzb6otkV7AWgE/MYGhtL1GPrqN/UIUpE3
	2a8Sp7QkoPBrsuUHNdPjiq3OEfTJ8tV7HfZClkFhZqQko6BY+7avFnmWe/S0+xAHQHDsulnH852
	s2GdialLrGyfF8dVctP3ElPNUDQ4iISfJKZhkWKQyb2HDA9FVopU0ni5hylR6xMExzVOwg9wkAk
	k5tTlK9Z+W5p4y7/ANVb/GvliGYk4Ycl1UOYHFQcl6h1ctnpe5SNkHMAVJSnEaXRZmJHkFAl8Az
	1UANuDKjb3BSpy3zgwM+ZnHwvMIHCvvpU5sX2UlILXcKFUbcLgyPWy8hTAfP6q8qLZk3vjSC/F6
	Eq0UgdLLLtqiVRUmi7cVhW8AYACY2GDu0a84XNAv2+c84re+0cHTIvthkYmfsaap3qGW8SPZv+W
	VocWTwjCO1MTKgU2ioWIkxDzECjpXlkXWAURgxvsqS+e5ZqA/+ate0eaihwu1LHTYUYCkHWOE5m
	Y1n2TIL6iDbz5hZOylseog8MEODuFEGj6L0lCjuLQ25Q0Y9xxji6S/vJ6hXLmWVv5ZQuw4B2XEZ
	//4qmk7m7aI25llDtHxbFBtopazaqBz+trVTmp8L4r+QEBU=
X-Received: by 2002:a17:907:c09:b0:c55:6402:456d with SMTP id a640c23a62f3a-c55d117d5f1mr8693666b.20.1796928762661;
        Thu, 10 Dec 2026 10:52:42 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0b8sm5239566b.38.2026.12.10.10.52.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:52:42 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	Naman Gulati <namangulati@google.com>,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net] veth: wait for in-flight XDP before unregistering rxq with GRO on
Date: Thu, 10 Dec 2026 18:52:39 +0000
Message-ID: <20261210185239.38424-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

veth_disable_xdp() clears rq->xdp_prog and then calls
xdp_rxq_info_unreg(), which sets rxq->dev to NULL. RCU requires a grace
period between the two steps. A NAPI poll may have loaded the old
program before it was cleared, and the program still uses rxq->dev. With
GRO off or the device down, veth_napi_del() calls synchronize_net() in
between.

But when GRO is on and the device is up, veth_disable_xdp() skips
veth_napi_del(), so nothing waits for a grace period. Then a program
that reads ctx->ingress_ifindex, or calls a helper that uses rxq->dev
such as bpf_fib_lookup(), dereferences a NULL pointer.

Call synchronize_net() in that case too.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
Link: https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
Sashiko reported this in [1], Jakub pointed out the same race in [2],
and I also mentioned it in [3].

I reproduced the race with pktgen flooding one end of a veth pair while
an XDP program was attached and detached on the other end 3000 times.
The program reads rxq->dev through bpf_cast_to_kern_ctx() and counts the
NULLs. It saw rxq->dev == NULL in 83 of 23.8 million runs without this
patch, and in none of 12.5 million runs with it. Tested on net at
08d0d57c8b4e in an arm64 VM.

On net at d7f2d9b6c7d0, which has the same veth.c, and on 6.12 and 6.18,
a program that reads ctx->ingress_ifindex crashes the kernel with a NULL
pointer dereference. With this patch, the same test runs without a
crash.

There is no selftest, as hitting the race needs a packet flood.

Naman Gulati's pending patch [4] changes the same veth_gro_requested()
check. The two patches apply in either order with git am -3. With [4]
alone, the test above still saw rxq->dev == NULL in 406 of 10.8 million
runs.

In net-next, commit 774a5a756d20 ("veth: refactor NAPI enable paths")
removed the last argument of the veth_disable_xdp_range() call after
that check, so this patch does not apply there as is. git am -3 and the
merge of net into net-next resolve it.

[1] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
[2] https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
[3] https://lore.kernel.org/all/20261105143356.17062-1-tianyi@cloudflare.com/
[4] https://lore.kernel.org/all/20261210010619.2951903-1-namangulati@google.com/

 drivers/net/veth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b..e9227315ad9f 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1226,6 +1226,8 @@ static void veth_disable_xdp(struct net_device *dev)
 
 	if (!netif_running(dev) || !veth_gro_requested(dev))
 		veth_napi_del(dev);
+	else
+		synchronize_net();
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
 }

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.56.0

