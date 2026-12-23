Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033040;
	b=1MnQcOUh0ja75Sm9XgCM7aeA0SFnZLvW4SiWgQJJpwsnMTqUBBUZWk93wPWtHLu5EA++
	 yRcMQ5fjvu3hUemXD0jIv1I7LPnTyzXidQoJJ9t92UcLabPJV8tG4ZHpyJ52fCZkag08K
	 YVjsS5JW01m/pM7b64RbHcPk88jGFLTyhRJcRZ5IREvMShCkQVtm1G+u4nrAMjkDNpki+
	 +fKgVButNxOQWVgOB5N0K3FdUyAJkWqVjcXRzsnvhZhLGqZg+so+yeIUzetOp4Kfj0S8K
	 pIp+83OVJVt+R/K2VChHGNwUdGcSPxGuNONXjzOQ2VGO76Ymdqz+iXqKYp4VFallykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
	b=OnlT/SawuA5NTwtsQMXysX8k8lRDGUVMmEng7kt/7HbL1bPPhTNsKhMFvQ6OX8RsG0J6
	 dEHK6fNF0Nx2gLGvQsRO/7HAjogCT66TiARTfFft5ssb96UlmepsmZqNS7FB145EMa0sS
	 TjSHas3Zz+LxMgMMupdD16wCLgmElfP/Onsd7w5ZNmp5dW+2fb0Hj0WL4MJqrwwW+Au91
	 ItS5fCy0MfTzlLtE8Pyl9dHXmnhpVN2o7eNAnNIAj2wPEAkfZW/jpybt+1df9v9V+eE9q
	 IK+hizjfBDtdTl+3fMkQ31C9pDjopOGmX3sexur9W4m4QANnLHJDgxcIPUfXZyow+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=cSzNTp6d;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FE0606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FE0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=cSzNTp6d
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7763c26e0so7395555ad.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798033039; x=1798637839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=cSzNTp6d2erDx0s2bftvPc09J+F386QWrJyhoC9i7RL6bRy8huWUu6rWSRiwUyI+ah
         f0YCUbVEAJXyVuvFc70R849+MGXYKUfHM3C5v1IPMbAtTgEzd3jK4C01M5GP29k/U6yU
         SBYp0oH7ub8rF8HYBys0Z+5YovIUxvXX4rQVbdcrO7NKDWEflUQAf8C52LYgtBGzePGC
         Nrs5fKnjfUykSTJKMsee/sqVcTHH+P/LoNZopm/u1/BouaVrXAVnnDp56HRQ66vKf8DQ
         aEj/blIXdr40w0aDlgSMjTgJ/RID7ms4OXEXuVil/OeHYxzm4web8eIv9DP+4d9yXcA8
         /6BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033039; x=1798637839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=QdEu9rLQtiDDMN3qeqpOVYDvzUoV+fc2nemr5zVFDDDPP1niT3Yn9HmUYmC2WUTpZR
         VgE8CuNWctnuDtw48YDMChB7VV8T8Q7XPkbhbfGkoEwPHE/3RjLeZqn0U6W6ukBcS+GG
         2eaHnk5Kmys4sV3EkTdpIL22BFpmw9dLk5NM92kj0DHfZjzS2O/yAQ48C5Vt1kVYTEJK
         Tp+UCWSssaz9ZWBXb3KxwypuI3bL4+w7v2ay2NDSfApJc1jQGV40LItQMj27Fz7LnfFQ
         n/7247LGemvdbogSGMUk6JVx2SQZVo7bushFaNWgvUo+aJrUIAFdQBaij+OJab7IPo5z
         EYoA==
X-Forwarded-Encrypted: i=1; AL+hErErkGXhXaFNOmwy/lMVY57snhJsRQ6OSYg1hM7GLDPlyANZcP7p8g9JHvO/awwi8t/PSXVD2pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7xhJ3eI9iThkP9LYlI4euJ55dI1ex8TkMjD8M3g8ClsBRrA6A
	TzGEkS3w6aqIbW0Qf5QJWdyIPolsVYRM/9iaiI/zKEGSpeKMDvR6rqRHshPHLjPwRqsA
X-Gm-Gg: AZFdTZeT/QcVmrwNe7jnzFVXuymWqjdEYatK5nKsZlTN+ihYuUPlB7uPEv/vSAVTPwW
	Rbc1yf2fBRVPyzgKukm4Bq9AOAs3HnfpxFiJbhadRbXwJYAAeZwuGbVc8+2p7D4lXt6tSP+pbVO
	VfvUY/NvGFuPNUbUTdLWka/6zJmLv41t51WvPpn1VGMSr/ElQ7SUGAh3H2lJaWen+PxAZ8wG9w1
	WLFhNOYEYipqX2kObKFICp9Al49DzV7qrh3B2RWyXnvOlHuxCvzWcb/DeyDCac0MP7xZ8cNVwib
	45KaOSAQ4TIsjbloKdpIKBqiyExHUQTdrWBTMLkIf1599pm9Fi57gHPv4PyCCSq8xJMarkA438m
	4nyJPNyWYlqSnyYooC4EMGB7f/aKUjLVYmcpQtQNdzHrCqVqkj/VYVQKqiejvUTqUhR/A8OKrkn
	iSWdSukQx+NLivK/s1QbKqhQXb85gOrRSZIuRcJyk3wIm23oj2+HOZ6PJ32MhQSqv2k9fsH21Ur
	yh31rbAOKDKotahT1qaZcWoG2SH0z9F13MdPB89xdF4Vd7JDaUx/aTZS2c2tFMOXWOk1n7FjcN1
	L2MRndQvGPfmeIGbh1Arvf8NUrU/hWw0XcCZDB+LDkIZcw==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr4846972a91.7.1798033039214;
        Wed, 23 Dec 2026 05:37:19 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm22531035a91.15.2026.12.23.05.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:37:18 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Martin Willi <martin@strongswan.org>
Subject: [PATCH ipsec] esp: fix KMSAN: kernel-infoleak in XFRM_MSG_MAPPING
Date: Wed, 23 Dec 2026 13:37:12 +0000
Message-ID: <20261223133712.1709824-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

When the source address or port of a UDP-encapsulated ESP packet
changes, esp_input_done2() reports the new address with
km_new_mapping(). It passes a stack xfrm_address_t with only the
4-byte a4 member set. build_mapping() copies all 16 bytes of it into
the XFRM_MSG_MAPPING message, so 12 bytes of uninitialized stack go to
every XFRMNLGRP_MAPPING listener.

  BUG: KMSAN: kernel-infoleak in _copy_to_iter
   skb_copy_datagram_iter (net/core/datagram.c:535)
   netlink_recvmsg (net/netlink/af_netlink.c:1984)
  Uninit was stored to memory at:
   build_mapping (net/xfrm/xfrm_user.c:4631)
   xfrm_send_mapping (net/xfrm/xfrm_user.c:4658)
   km_new_mapping (net/xfrm/xfrm_state.c:3038)
   esp_input_done2 (net/ipv4/esp4.c:771)
  Local variable ipaddr created at:
   esp_input_done2 (net/ipv4/esp4.c:768)
  Bytes 64-75 of 80 are uninitialized

A user who can create user and network namespaces can set this up and
read the bytes: one ESP-in-UDP SA, a listener, and a packet sent from
another port. In one of our runs 8 of the 12 bytes were a kernel heap
address.

Clear the address before setting a4. esp6_input_done2() copies all 16
bytes and is not affected.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 3a2dfbe8acb1 ("xfrm: Notify changes in UDP encapsulation via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested with KMSAN on ipsec/master 40f7f1195869, 3 runs per kernel, two
of them as uid 65534 in unshare -Ur -n.  Before the fix each of the 12
mapping messages carried stack bytes and got a report; after it those
bytes were zero and nothing was reported.  Reproducer available on
request.

 net/ipv4/esp4.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 1bb7c4b24cc6..9f7d63b22d19 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -767,6 +767,7 @@ int esp_input_done2(struct sk_buff *skb, int err)
 		    source != encap->encap_sport) {
 			xfrm_address_t ipaddr;
 
+			memset(&ipaddr, 0, sizeof(ipaddr));
 			ipaddr.a4 = iph->saddr;
 			km_new_mapping(x, &ipaddr, source);
 
-- 
2.53.0

