Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089857;
	b=aWhrtBo0jXmKUG7dUx5+TwzIDEhXo29rBNjeY9/Kk3/x3t34+IlmsC1rETUiyfu0kCFK
	 v+Z1IbIxnNbfNRbu/O6Kg31ZyzNAP/xJTXuXOviknrB8+puqOHHIjs8aVCqE6pPMCNut9
	 SLVLp5iRrx1DPuRDIerKSzSFWZSvME6hiKbmhErSBM7CL9I7VrvfkiOvrfA0mIQMJkI+u
	 xKDJflMdx4GB4Yd4V973HOjLIJc93CyWSvHdpk3pODJqOAJRO5AckDkJvAyjs7NQLHUcH
	 jQW0oVUx0g3ukhK2hmUc2p5GjQU7deYKCY1oQbZWNLg3B1MwYBduzhSns+SBB158gBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
	b=mkrTig10/IfRWyzW+h5c4aZbymIAeIqVyB8ZfGNn2A32UBOiKxjpyuoAXosll1+jCCWf
	 OZM2vrDA8CbQPkbyj7zUWcbcIs7ATFShuMF05fh4X3uLFtTBdJCNJ1dSqsUH+COFjNhGR
	 eG7A+oaHYi8ZHZ6WLzsNZH6fKvSBgJbOlyGT9Ql7AkPmQcD8iKZRx2WJXKONwezYWDkza
	 b+ixtWNz2jKbC1UYYyxYNFVjVmNO+TLoeowQPNHwSteW/lnn0dWiK8EUbVGbuUvGTMKSE
	 GyL+Y4Jk5f1d5wDmAT4eH3PwlramyEfRKi+gJtUrG4EeatNi8XqLFy7VKg1wrG3JrTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw4oOdMD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A261606A331
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A261606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw4oOdMD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so2948329eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089856; x=1797694656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
        b=tw4oOdMD8ytokPAaT//cWzu3yMOYYNNHMbtBeupenfiu3sykvY8T9FhlMY9wTR0XCk
         4N98eVWjdQaXyI2w8kGwNyH7FW56xqQ7AxBEGVDBFeZ/nETKyY57t32LiXUMeILW8q2N
         pIQzdY/lNvcZBiy2W7yN/1cg72s69k1IsxUR6MnRF6nKD0uAp3CJD4XLTQnLP5dgucyH
         hf6NNszuCR5UnLnQSam+vAnBs5EUwG/UKYzKQwFTKR7Ft20UDpYpejP+paf2yYN+JKV1
         LyuKUOWHDQB6lXwWkolCzeMlFs5xWLIPQkqyD3RZQFQbKhj98tbe7l43zlQu+bQP48K2
         jZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089856; x=1797694656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
        b=bRgw/+8u1vmr0XdNTZtWeQSH81rAKhmRvgdogsDtRwmdfA5pgjE7lfyecTX+eCrmuD
         NfBTuImUokJQLCcv0ZSJqNSui+n5tBKJRyz07leDQ2E6ioDhn+E7+0oZsExDBVOuLRXj
         NkrWu0qdXvi50EHfSPtjeXFNJt65byPTVIV2RXy8X8JwMTjOnqCJsMUDdjGq5StpwRwD
         Rlita5rbaGEbPPknmYpGYoS4erGCLQsLk8E5w0AyGeI+luhVoq7l7ppANioN5zzKqZuC
         6futqeQMwD6HiFP8XHNPzpuWnTvLCS9DpP+D+UmLHCiUD/iSBkpu1PZkM8GPbWoaiveG
         dfCA==
X-Forwarded-Encrypted: i=1; AL+hErGhXNztiA5q62+rgydLwl+oKowwyapV3KcgJRt8eq5D+fLVhDEO64FNeKJ1GvnkVoud2OAKt0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1JknXWMXqATVfrA9Pl38YJuqZQjORQ+k5urTi8EQ09kblnk9F
	XfaFEI6slk6mC8U9Lg/JZeTnayXzs95BtST+jdM2MM2G99EpE1bOj955
X-Gm-Gg: AZFdTZfmDACap/e137lmXsFrtDG7ay0eXOAv01XQxb+zfVrVl5ozlKWGoPNQSOc7rJQ
	i1ZKsVqMODuawvws6qrWasyhRKx0iwBU7r1OWWYsUisiB9JlUG4duqVRPlONLUHLvZ0u1dfGl3A
	8JOZ9jyiIEx/JNslp4V4XbvPtyVAlJErAyomXKqz+duz6zUbYnzbcnvkSu00aI5KxAQmdOF7naE
	7UDMirSKpQ7G8fhbKE4AtpEpvXidkr/GCo1XoqULgNvrC3R3/QO6iDMBapA6D8bNc2NpgnJpfdv
	tVSFqoRtBKlGszIB9p+bG+Kl62v13I4kEEssgdx0fwnwuaZ9orG6jLTZPYPIy6xyx66i7Cxa8FY
	CKuLnh7u57+iqL5DXZN+0vslNUFAVqxczx4NxknpxRMctMsC5sLJs5pv9gE5IPw4hi8NarxCWxZ
	J3pePOgjHX6bPz03qox6AZ9sXAMtNSV6FoDZdlQIyKHdXXUWYylS6Y2soj6PelssM1LaJtfK/h5
	2qlYgMPyMFn0ynlTr/XToATQuYuYbNA/QJF9seGE7BW6VnBCzk/OjjSQNHWwI9PEFM21icQHljJ
	qBpT0DLmn3xeJU2iWUeUvAK/kkUyKx5eEODWLcbhLERaIrUNUxVOQkbS4f28G+zLoyA=
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr1158741eec.6.1797089856431;
        Sat, 12 Dec 2026 07:37:36 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:36 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 3/5] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Sun, 13 Dec 2026 00:37:10 +0900
Message-ID: <7d69a355a6cc249d5a91c3bedcc068fa8162e332.1797024885.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

iptunnel_handle_offloads() records inner headers when a packet is
encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
skb->encapsulation so that another encapsulation replaces that record.

After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
clears skb->encapsulation but leaves the most recent inner protocol and
header record active.  The recorded inner_network_header can then precede
skb->data.  If MPLS is pushed, skb_mpls_push() retains the stale offset,
and OVS fragmentation uses the negative network offset as an unsigned
copy length.

Use skb_clear_encap() when removing tunnel offload state.  This clears the
inner protocol marker and the other encapsulation metadata together.  A
later encapsulation or MPLS push will record current inner headers.

Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/net/ip_tunnels.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..90f4c9ca1cc1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -669,7 +669,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 					       NETIF_F_GSO_SHIFT);
 	}
 
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 	return 0;
 }
 
-- 
2.43.0

