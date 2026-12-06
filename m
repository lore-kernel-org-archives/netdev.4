Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549016;
	b=UBWfIBVXPC7B7CaHIwTmmUvhH5p9Pxj/YqOFSLuDpg9YlENE4+EoWdYOxwfaOOU7P9vy
	 7aqhS98LhRML9fAb8WdsbIEIuVg3S+ITVk1F+LCJNk7bsnHl5DH+51xqhVV9nyCppPTkW
	 P54/vw5Fj7pv6mOPkus9hR0Klxmz7oPWZ6Uj9PRYR1OkAgjTDHvigYGNt7bPHKdDkgzRZ
	 WpHdASavySPyOekLJpo5TDJYtXIuKvopSrJC+LWulFyrf9hR5fL+y2v8iL6ZEQ9yHPhnx
	 JQgr1SEMuERbYGMf8y+6lN9SB5f+ljLin41DWTiwg7SaA/m+kCYCgnJgiSVjFOsC4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
	b=c9izSKnyyiBnaovz+lk/fivOSKmZUORZkOvaUVF7G9Hp3f9VR6p+Lt8IwePsT+X4Y8pq
	 Qnl8JYO+2600gpJVgbyCZGM/NplzLyL1Vh0o2nzK8xYm+y/V1UxPTqFlxWGJI7bDSrovO
	 QQ3kJI+xVsMm6GjIkOKtb1dBxsZErwIqBWr9v7zIs13illgaHP/FqwFI41B8bRf6qHRXF
	 VljhyvYNV1XlBzVUHwg3Dgz9qcAMMZlWQ1L+AltRkGxa9i8tGCo2mZNWqsZzlnfxwgjMr
	 NmaseoUU6bLlLHimfoumzf+xiDJC4i0OBK0xy1KvPmRHDyYZQmjj/vCWY8cr7eEqobw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwnvPkU2;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57254606A682
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57254606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwnvPkU2
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5472379a12.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549015; x=1797153815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
        b=QwnvPkU2ZXCa+3BcARmx3psXy2tAlnecGCCFxeUsaG6hHD/UtE7CEgehfG9TAWxj9X
         MqnLi9bfOoG4e1GUZCamr03n6tHLI8pmlklGLynJoYsVySpA3zk9N2eWQU33zsbqtTxP
         9fQeTd2aZqedmLlxcIocnsSIvkjdA1cuzCl+uinSiFJogI+zmCJNYwk6wbowa75GL7a7
         nIIbUJ7vpEMAn589jLfrk25F1k89PO2wNJAKkxp9qMFY+k4o6Sg4DxGs98SqsJJLiJcw
         CQvSO3rIAlFbUhxN7an1kU6c+4cVqZt8td7+CTwvsjSHN/EhHQ3BKNw70LvDn6yCWnXB
         43uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549015; x=1797153815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
        b=JFgJcNPReoVtbvSvQDoQ+CaBboYAIWml0R5jbgqkiXS1FjVPzkP6OGt1bK8R3VX7EX
         qbxLuYRKSqXu89DdOLDapNx2QCueTQKgQgt33dH5G+/3idhk/kiuIB2dqV/fQeMYY8XX
         5oRTSooJGjomh11A5rNRadzM33rSQBB90PbVj142Nmjxl9J/Q/WXYSSHdOW796Kc8Zez
         U4P7ZdcKfGl6j8oU8WqaUd/vD/AOWWdAqFx7HtAgbjNsHvSAJTqrQAwIQ5K1uoZ9LoWl
         GLgxSZyqEI+NxmZc0J+7W+AYKt9mvnzVN3rmiGTI2IMo9GeOBpTJcbDqz2L56cjyIp5m
         xXhA==
X-Gm-Message-State: APuU4Z/DIFrCBpxwlGA/LD1v4T2++hARqKyt0ZsDDWqC/Cz4c0OblxUI
	fPtdjBmGJK7DWwis3aDDRYvyAKbXlzS1eOEVYIw63YNQXmGPN+LoEsuJJXRWsauNgPdtVtYzDGO
	IhxUCfuzS
X-Gm-Gg: AZFdTZegG8rIwSGWpCJj1deKEaOKKZE1/7c2sOMh/I819bnDOh9DTtbM5pnku9vuLf+
	vyxepJ/1hIwlvps4EthI7QsIXltt51/sFBGpg7DCLXtGt0HjmI48qAJ/0KcfNCIPeGScA74+TyV
	c3IYxzyD+w8R2vPCwrD7MH6vFZpZeK1tH1MRPK63zZjqcjb7C42mTqdtqgjKvUMyM8/tQ+1FRHA
	QGC0iI4YD3manFmmMBGNeQTnN5DDZ/HbY+9/ss9XheAPe47AwSFPjxvlX1b1I+FwDjVjEE0SkvA
	uWEF4vJDAJaOnlZXK7/BjR3Vs38PQlPd6KAf8TnsyqeG0Un6tOSqQLpBYFPA/N0obYn8uP2XLQD
	KLo/WbjgJ3jRuIW0q12CozNXt9onGyHqFnfJ5OFJ2H2VWc3qOzD+uiRr2mGnAS/ePpPEsIywXR/
	6qwszIo4GwkunPmeS6up4Xr06OIvyeMx52UZzqOQ9DVPXQFoT9OJHf8CY/tsH3gFC4IpJIZDYGM
	axlk90nJwNahPqpMGe7naWrbKo1rvnWAefNAVkRKSYzsaaiCb1uab9953DIgi8iKPVZEOJ7dT7b
	mFalIFCpdjnvXxe5U6L6yNaHJTwMhmxEYdxwBAK/K0oTnGbzEhEmo+1IBvaZoqGlZGLI6hMmZoh
	GUP4lihkQL6Rs/cuWiZeXK+2x1a3x8Sx2Xcy0UWsvNKxB83SzWsY50ZV4CLoM2w7FQxBgs1sLjF
	wojtFeaR85eE7aqhuL4+EdFjZaOPvWNeeR1lH2UsO5RGL+hZfYYGB+5s1LbyrtHis2Mk6UR1gcQ
	2fuB0J6XUWKvwLIYdh7FCshoRj4Ff0xPIw4aj6OLRVMHUW665PwOgTJnn2TjRYss/c+l1DSUZI3
	rM4df4a9WHJU8ZA2NoN9ZexnVXZSfTRakspt9OSkHaLC
X-Received: by 2002:a17:906:b7c7:b0:c54:e227:3f69 with SMTP id a640c23a62f3a-c54e22740edmr125088866b.23.1796549013747;
        Sun, 06 Dec 2026 01:23:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sdf.kernel@gmail.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	dahern@nvidia.com,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net v2 3/3] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Sun,  6 Dec 2026 10:23:27 +0100
Message-ID: <ff8be6c888c6a45940d53ea4cd241583abeefe60.1796548830.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796548830.git.julius@bairaktaris.de>
References: <cover.1796548830.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- No change; resend, rebased on net.
- v1: https://lore.kernel.org/netdev/95ea9cf917be201aae1fd8c59d7a2582a7bbece1.1795884313.git.julius@bairaktaris.de/

v1: new (Sashiko on ipmr v6 3/5).

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index eb95c9d2819b1..d62ced6f74f2a 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -158,6 +158,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

