Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182580;
	b=ew9FOKPbtJP1ponyo6+NISE2ziki5wsxI1wNE6cifztLRGR8gbM8KmDJBFJ47ajNj3aR
	 HW9dwy1oI4IsZSBZnRDIFwHjR2r2pzI2S1uTyQ1lwyc57nb/HFquMT1cRC2DJRFg49/th
	 nMCFwE+JVQWAsEGV3MA+zaTMkpfCiVObWeZd7KQ53pH8QJIRNE1O94Mna0xrZFSaGV1dz
	 P0yT31PQyUZhDsIeEao1mJJdiHnPqfEdmkwmWhMLW9Nk//4wQW6My/mKbzttmUIzB9Yu8
	 9+tbIf2uUFZhMs12TFU2EG3N9sttRjmHdy3+m2LhI8q4UUKRmR/y1sKHkEZSWthQNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mgPwpcwRxWBj6ZLN+ACPvJfOLqknNTYqwYZY/H2ELkg=;
	b=SBtHd1lBOak44P3sQXU4Iwasr9WJMaXwIKCMdS7JRvu6HyBn1PUnzjtPlK77LHscObMq
	 y6cd8MNJpJNY8IfJJ+0v/Sii/zJ/3Z5xU9rpt96YO/4ThxXeyZVRRaWntDD6ejGzgNafD
	 aRqaDu8B+zd+BOvL3Lrxcrp8oU8Gh2Sw4lkgyKHhQS+nn5N8dgrs8IhtNRkzsCsdPpQlY
	 z4Z5Dl2Mq7Ku4vDjcHAX+LoCHmgskQ+25x5CE02ZkcZBb7lB7y/fZ0Thw6b/Geo58jXVJ
	 3Q1mmShbkTrvq/UqOktkc3RstGRzts69KC4XnkwNPYsQ9K2Q5mXJtEm+1i4b6egUiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuxiaozhang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zq6A9qYC;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F16F606A690
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F16F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuxiaozhang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zq6A9qYC
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11946991eec.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796182576; x=1796787376; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgPwpcwRxWBj6ZLN+ACPvJfOLqknNTYqwYZY/H2ELkg=;
        b=Zq6A9qYC8ojFadeuaD7Gr7McRw8yutjzGaFBfwiiUGX9+cUJuvbLU4LhMAS0ceXBgV
         cf/+ej0IoLRI0yBunFMg0WJWbFddyT5XkKZuiWD7ABxOLQ3gZg5W3UTQlxjuQX7zR++F
         FgyOYgZ1vIv5tH4jYPUsHMLYgmWA78TlSN/P75/4I3247wMSg8PQc7JqXp7jgO5GFXCQ
         fldV1tkOvw132hENyflW1ExSN3o1XJsjfwbUO1r515iWSBNqND5O25/t7k8ineD8NuAx
         e76XMPE+erqLCpH8u5RgwIseFGvvDAZzx+F+S1YKrsFTazmYdC5/gn7jQQ6iyFx82QEv
         gyCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182576; x=1796787376;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgPwpcwRxWBj6ZLN+ACPvJfOLqknNTYqwYZY/H2ELkg=;
        b=dV5+hNpu3H0NOhItRtWugfBeh16nssShgvpSxX0AERFAePm21uqOgCfLV3ysgqUee1
         ojTKgZjZpGYoi5cU1aXSgrQGXc0akooaWFwTvgl+dFfWJhGg5KvtDj3rdwyJc31ciMkD
         z3NTNxH/4HmnJLKTuGB5JBuh86zTAuF3IWEU2bYKcxCNHaq4axR/mmL6QEcCyBSuORCB
         mtPKkjOR9fLg66aR5o9fSgIHolkz/Eh0jousdRhwrT+iQS8AVOh1f+Nx9xndojVAwbcw
         gBdgprk3sIP7567VCjMGjiNPjx+2nByek/aZiDHsdyXkQW7G4vF+lWBBV2llwzzwJmbT
         uz3Q==
X-Forwarded-Encrypted: i=1; AL+hErFP2uTn7fapQEMeTklNVKzlwUOROWWbYwFbkgoucWs9IbTvvZY3PmAeVkh2GoIwE8Gz5K2dx4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gXI+1PiYw84QPFeuDNUcPChfzoHvDK7yJ0Om8ozO+AZFP7nti
	FrNwybcyFcKjbBgY6dp4/CBf7dO26/8JqzcqD9GsVDwHHPQJiseQuD9vqKwugY9jq0Y5gwy2rzN
	hvRh9c8VjJB5dl4kPmg9FOmy/VQ==
X-Received: from dybsl9.prod.google.com ([2002:a05:7301:7309:b0:383:aab7:cc58])
 (user=yuxiaozhang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6b0a:b0:382:75b5:e77 with SMTP id 5a478bee46e88-384b4a80eeemr41016398eec.25.1796182576141;
 Tue, 01 Dec 2026 19:36:16 -0800 (PST)
Date: Tue,  1 Dec 2026 19:36:09 -0800
In-Reply-To: <20261202033609.1934503-1-yuxiaozhang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202033609.1934503-1-yuxiaozhang@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202033609.1934503-3-yuxiaozhang@google.com>
Subject: [PATCH net v2 2/2] net/ncsi: validate GMCMA address_count against
 packet length
From: Yuxiao Zhang <yuxiaozhang@google.com>
To: Samuel Mendoza-Jonas <sam@mendozajonas.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Paul Fertser <fercerpav@gmail.com>, Simon Horman <horms@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Peter Delevoryas <peter@pjd.dev>, Patrick Williams <patrick@stwcx.xyz>, netdev@vger.kernel.org, 
	Yuxiao Zhang <yuxiaozhang@google.com>
Content-Type: text/plain; charset="UTF-8"

ncsi_rsp_handler_gmcma() iterates up to rsp->address_count (a u8 field
from the network packet, up to 255) over rsp->addresses[] and logs each
6-byte entry without verifying that the validated NC-SI payload actually
holds the fixed GMCMA response header and all advertised MAC addresses.

A malformed or malicious NC-SI Get MC MAC Address response with a small
payload (e.g. length = 8 in a 46-byte Ethernet-padded frame) and a large
address_count (up to 0xff, indexing up to 1530 bytes past addresses[])
triggers a slab out-of-bounds read and leaks adjacent kernel heap memory
into dmesg via netdev_info(), or reads trailing Ethernet padding as
provisioned MAC addresses.

Now that ncsi_validate_rsp_pkt() guarantees the skb linear head covers
the common header, 4-byte-aligned payload, and checksum, validate that
the NC-SI payload length covers both the fixed GMCMA header fields and
all address_count * ETH_ALEN bytes before indexing rsp->addresses[].

Discovered via automated LLM-assisted code scanning and verified by
manual code inspection. Not observed in production, but reproduced at
runtime on netdev/net with ARCH=um + KASAN by delivering a 46-byte
NCSI_PKT_RSP_GMCMA skb (length=8, checksum=0, address_count=0xff) to
ncsi_rcv_rsp():

  BUG: KASAN: slab-out-of-bounds in ncsi_rsp_handler_gmcma+0x212/0x573
  Read of size 1 at addr 00000000624d6683 by task kunit_try_catch/30
  The buggy address belongs to the object at 00000000624d63c0
   which belongs to the cache skbuff_small_head of size 704
  The buggy address is located 3 bytes to the right of
   allocated 704-byte region [00000000624d63c0, 00000000624d6680)

With this series applied, the same KUnit + KASAN run rejects malformed
GMCMA frames with -EINVAL without triggering KASAN and continues to
parse valid linear and shared non-linear GMCMA responses.

Fixes: b8291cf3d118 ("net/ncsi: Add NC-SI 1.2 Get MC MAC Address command")
Signed-off-by: Yuxiao Zhang <yuxiaozhang@google.com>
---
 net/ncsi/ncsi-rsp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index e917cefd408b..23f2715baa8e 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -1111,9 +1111,17 @@ static int ncsi_rsp_handler_gmcma(struct ncsi_request *nr)
 	struct sockaddr_storage *saddr = &ndp->pending_mac;
 	struct net_device *ndev = ndp->ndev.dev;
 	struct ncsi_rsp_gmcma_pkt *rsp;
+	size_t min_payload, payload;
 	int i;
 
+	min_payload = offsetof(struct ncsi_rsp_gmcma_pkt, addresses) -
+		      sizeof(struct ncsi_pkt_hdr);
 	rsp = (struct ncsi_rsp_gmcma_pkt *)skb_network_header(nr->rsp);
+	payload = ntohs(rsp->rsp.common.length);
+	if (payload < min_payload ||
+	    payload - min_payload < (size_t)rsp->address_count * ETH_ALEN)
+		return -EINVAL;
+
 	ndev->priv_flags |= IFF_LIVE_ADDR_CHANGE;
 
 	netdev_info(ndev, "NCSI: Received %d provisioned MAC addresses\n",
-- 
2.56.1.839.g22a8290db9-goog

