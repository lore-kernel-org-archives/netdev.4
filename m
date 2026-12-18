Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578771;
	b=RMODiHNDccJCVWd5fGRinaEm3l1s/BEpuV2IQymYXQfhierEJhINcmpnU+cVrreiVJOq
	 Nfalkpu2XcdcweYs8Bs0B+6/BdzzhHkzFKAOdHNCa2faq840utpdSip9T1vHYg2G58jOg
	 90uVzNZ3pcoXULBbKHr7FVdbKJpwEv5xu7OEYQtA7ARWk9AbB2mnN77thNoYliMmPzz6+
	 gci2VY6zYvIze7Eq4fVXJKxNvNk8jOOy8WaLpgHXyy7rnLEzps21xE9DItFu8oSUMI+G5
	 NyX9xwxDdhrtBCBNTJjSnjd/l+vX8a7d/a+YdPiNm6bOgRfeLu++sTTn3a5Cn275Tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
	b=yCXzSORlMmDpzamRcVAlfre8+9dIEaRQRe3CA1MW7ukzebFW9uovhdE/ZawTQzdi9t6V
	 JjRYJWxwqZQ9Ua3RmEbm5Nt/Bp2Xf8M0+CyzPddIBAG7ZHyM0Mo2Ra7Cvn+SKUhb0FipN
	 /+h6i5AkD1BvM0OeakqRJYzxYCE9lQtWmkXfqexmtZMe/dBgcXczSYoI7xG6EvuNV+yrF
	 C1NK26jSMs3T0oTPfqY0946uv01ma1H5yPodOTfd4feK2J2leeHyZdg0oQSbb+Lle29nW
	 k8Yr5j+ZyarsVwhVmUPOoI98bSiOpKCT8taHql8Xv1OEa+MrnElWrNFcf8BQ3++vUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSSNhky+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3168606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3168606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSSNhky+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11865065e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578769; x=1798183569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=LSSNhky++Zulgzo59LGRDJgIo2T2rPfU4C3+xRrlxIjYkZqpuhEyQ/Cp0yI7UjGCp8
         TLX2AseJmz84w7ZHMZv9dU+jEhmPEGvKKhRF2UI6h0Crm+YWmYTlVoqwPZHveTvyBi3b
         UUlAd6nESkB812wVABJrJ+uT/oEA+7nQb7jtjauafc+iXVBKFqvPyrf/05qtwpVvQeC/
         J9SmZrEIhatLqEbgVRIEeLHE2kG5cwN6DqhJsuL/uxClRTs3P6FHbFqN9eqMTE3P2Zi6
         Wrm96pWmhxA090fG8PRWiWnVOij1RDjAYak1hW4ILaXOVr3+Tk9LMxKCKMh+SWjFKWIy
         kM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578769; x=1798183569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=OfHrx0u0ibNYeR9Px/PZ7x515IgEDZkfPvsJioioPfFQWQxhLgC/rPliZwOta0TAK7
         7G3goVh2f/il2OJ0zAek2GRJC2Vvkia4wXNRvdlRLBzGbCfZuEF/Y6vMiEYn52sRm66A
         NVKHcProNUUiWOmoCmzsv5WOARj/7DqWqdzUbLRAK4idfrl5y4hc4pXNiba07chINKiQ
         +BR0EBNgWrMKpPg+uNcBh3dz6HNEPrsRy/xWLK40os5Nr4Z2UnLBVoOYh0/7ZBuqnq3X
         Wwlzn42VojrFIYOtQi1vCfD//0/F7Bg9z6sP8A7BrC3jc5AgJkVf4WwtpOA7m0trWgJY
         HR1A==
X-Gm-Message-State: AB4q+uEw62cnX4VIEgQZI4vKYm53PIvc8F+bKYj8Dsu5CKn5Jn4KKzke
	0i4G9/RndqXIzu1LwYHiF6fLGKRtTvcXgnplsU7gELDM9WiutiL9jSe69IYtuw==
X-Gm-Gg: AZFdTZcrb1mfO1UQ/LwV6HXrkr/qZFy2vPIz9oQ+h7PCdHdTcEs1l5FJ2IptHCKH2Mw
	b2ozjPhFTx+pPXa61Mz0ioZqTZibo5zo5uqStFpNFoYT6cCrG7lqkyQ5mt0UaOnCr4TIZRc1naQ
	FexJZ8FciXsbvV1KVfCgpXIQ+VLu3npQ/5rakYw64zIbvzDwd8EmAgn/jBF+pumc4pG1Kdwgfnp
	Llpgcw+01Afm+3lhPTdIEy18vLUOAT1owvmtzkGw/F2P8QEixySjomiIJabdVzPeKS57EXxDcrR
	+Nq1viUw120Nw5u/Om3hnpS5ggkOkUKH+08mE94StqhONGi8+Fs0XhrsIEaQDiPllsUi3PnRSgE
	GiTw8ArhAUkeZnOeI1xbDpjgX+Eh8ZrYwAmRy21JZh3DYCJRz9J4QVaWYVUDr1Cx2fpSXaPBYA4
	+i1Sa7lANxcRaJqlE1vCIhesSr97Jw06MlR/Tn4hufoJWXcxEYoAuf4HQniJHoehMmOHjh7NDc0
	3vniSqTj8/k36R7pPodmkhmYWvj7MmuCm34WStyQCYdTE0iOCajahCwum154r/IjZgtmOQc82ac
	jfM+fy5BbghwCWGWuMsSX0CdgNoDH8FSH4isUZ+cTAa15PtGOsLDWbXdHYg7ngCnD2uyjc1Rirj
	pY5ImCviUVXqW1CAVnWgcApXZw0iR9oiBCEiTHSUBp+aWs0Tfrjk0GDso
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr66250915e9.7.1797578768775;
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm340067595e9.2.2026.12.17.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: dst: release the child of an xfrm queueing bundle
Date: Fri, 18 Dec 2026 07:26:05 +0000
Message-ID: <20261218072605.64955-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

xfrm_create_dummy_bundle() holds the original route twice, as
xdst->route and as the bundle child. dst_destroy() only releases the
child when dst->xfrm is set, but a queueing bundle has no xfrm state
and is marked with DST_XFRM_QUEUE instead, so that reference is leaked
for every queueing bundle.

Use xfrm_dst_child(), which already handles both cases.

Reproduced in a VM with net.core.xfrm_larval_drop=0 and an output
policy without states, sending 20000 UDP datagrams to a multicast
address so that each lookup gets its own route. Objects left in the
rtable slab cache afterwards:

  before the patch: 20000, still there after the netns is gone
  after the patch:    101 (the packets held in the policy queue),
                        0 once the queue is purged

Fixes: b6ca8bd5a919 ("xfrm: Move child route linkage into xfrm_dst.")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 net/core/dst.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..6f0fd7f4ce2f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
 
 static void dst_destroy(struct dst_entry *dst)
 {
-	struct dst_entry *child = NULL;
+	struct dst_entry *child = xfrm_dst_child(dst);
 
 	smp_rmb();
 
-#ifdef CONFIG_XFRM
-	if (dst->xfrm) {
-		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
-
-		child = xdst->child;
-	}
-#endif
 	if (dst->ops->destroy)
 		dst->ops->destroy(dst);
 	netdev_put(dst->dev, &dst->dev_tracker);
-- 
2.55.0

