Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264812;
	b=LQCKjg69hUWqtc58kTLmbUy6i7ayyOIbFACLd/R9WrLQe92DcX8KhVQ6//PnUcwLssmG
	 1MzI7oB4v9eAx4p4WVmgS02xEAdG6rdSy+dl3TRaALOs8K1QIBrl3oJfcb4D/eNcGfESE
	 ifFGaXNGLh6FxlxuUMsF93vI7uGULzkQ8MuGQZcF9JEPn/oyUuV30SMCHEVva6QbC5ONt
	 JHlxH+2tDd3/wXduiNtHZkEECqQSYsvAoUAA1Tau1nMfpQ2f1Fz1lw0zWl2ic4mB0Id1u
	 bH5CjsPdaWDs8gF2mznqZfAlJolqCf1YmGwhk/UyYEmQTv3o1dojtpkrU0S18N4jAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
	b=k3cBqjguXWpOeWY1xLe3J+IF1YUxuvDsJ/IjG7ulRZMR0OFSr5RqEYDEjqlzmGvPKM+s
	 vRxu9+lmxey8djFMIYMqTDUvHVV6jgrgFVIczyRW3YzhIxqfQKjahZ1uqWobeHZ+pdy+K
	 7ctAw7n+EJjCWXRYhHKJ9WWAQ6yGT6F7Z++lg1ntUslVtqOAMF+HHn2jx1N/gu4lO6d54
	 0fqwdLvqLTcD80aqRi3hYwAR14JeD3S1fOAoh+ITRFMiRrkeFlCmOlsYoHin/QloX/qWC
	 Jy1NxvY5d50EQ1O9I92IHNzdWkntyaLzPksn7k0zQduGwLCi4Pd3Nz4NuLIQ8eNsnqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJloS1I6;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF831606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF831606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJloS1I6
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9127487eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264811; x=1797869611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
        b=rJloS1I6I4F10jrlwvQk/8Xn01D10kHyhiTvPjbKBNQr8KJ/MDdyvBU0FWHYctbWT/
         Axd/OEHFsDt1mgvRoubhb7R+zjStATs2eMV1hngC27w/2qP/d2lmsZCsPEIQxfKE1oBw
         dy9Mu4fSf53vQ2lGxIJbS69XB9yq5p+JUHF7WZNBRROpdEFKTNSDm+dO2C0Nu5QYAscr
         0Ln1HV4dgwXc0fS/RE38OlB0nCxpwkma3y15yNF+1znmINsBUu/Vso7BNsfJh+xSzCI9
         vHIDA6p4bUkQ0Wlai1aRJTRECGikSE/7wdTvl4DnLHkOrbdhJvViBckRAm1DAXOSH6Bd
         xI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264811; x=1797869611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
        b=sz/YoOe8gualPKpQPqD3VHn1m4e7kfrs3IfPxjwV+lvtenTpSXAV6CE3SbR2Np2o0m
         Yc17SgRLOaQ8rp/qQFd5Z2N67a5zXwX1on3px/Q3abEe6kwjpAf4eoLqj+HTgQPBC/Jp
         Td3UuisvzrFm+0CKWO4vc5qjGk57xPv6p+A48zqw8vsT2HvK9nCLpVGTn80u+xxijx/P
         D4n80g/2/NDoOMpTeiN5UP54eTF4/XccBEFYvjOf7fy/woc7DD8UXIWKaR3BkP1j2LJp
         qPqUl3nohpeWG4pPQ8KpydPRG+KGPgHM9iw4dBX7NY0hbuglxhrdpi34Qy2szcCRhOcp
         aoZQ==
X-Forwarded-Encrypted: i=1; AL+hErGrbNFdX8VA8LCC3MLs+XqGe2Xr9Xw+OVZNfbq7o4dbRwUE7EuNfBeyTBVjl/I+UX55wNRwnfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8MRqreMEALo1Pf1hMQxnBgLSdoRU8jFQV4rGqbbBsOxb7MqPI
	8uQs7W1p0Pxt14YzqTsAr9Q/41AydVUc+E7LY2FT5G0tYdpTg7nZNVQHNUu/lmVP
X-Gm-Gg: AZFdTZdpXCHdARh/NF8j/SIJSQpsHBYbvveKNhUk6EUWil5fLy6eUbvy5dZ/Nj9jXgg
	iRIFTBbgszqtRq3vVGPEOt4w3XINnPxpxCpsk/tGhNuexf7pDPBG3Lb+Z2ZtUqykpq3erys0Iud
	9f15HjkrR7mn2jh8f1SKEr0i0AwxHB9m8a2GqPiv7tiETw3BZHasof0BAVAlSfhqFDCR6MsecIS
	H8CrefM6Zg66Gv7Pl9Wh038rVVQC7MFS/hvD+K5/g6y55Z1bMV2wK0PBE4ugJdxhmWXkI5l7egy
	BAkanPA4HoDNpAGNEB0TdbRbKI28yidF54sxesVZhn3aW3ooar16YxofpGjernVFbGhDzb5tEYp
	cBKYlyioUbFKkjDtEOADX5avknp7B/INMY+k2LF94eOd6rla6URmENHJ/v6w4P40sO83x/3Y4ur
	0+Uq2s2NrMycUAUyrCtrFcl1UQNJ18xa7hjVtVwd8c2Kz+kbOScGfvvOG03m+DY2pI3VPzkQb5S
	EilGlFBuwNIJsCFIuza4RMK0qGrHjL2wuTcS+IRiZeXRudtLwcqx+PiFqOrB+At5j3ACRYyRy7i
	U3H7gsoKirCegVvCEKimtlMwRS9EvBq1J6oG3n3LvWQF2q+HFCic76i+2m1uF9h5F+E=
X-Received: by 2002:a05:7300:3b07:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389fc909177mr8751477eec.12.1797264810764;
        Mon, 14 Dec 2026 08:13:30 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:30 -0800 (PST)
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
	Jesse Gross <jesse@kernel.org>,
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
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 3/5] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Tue, 15 Dec 2026 01:13:00 +0900
Message-ID: <b48e3008f9aec8ecd6d645e1bba6ef3c106abb89.1797260836.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

Fixes: a09a4c8dd1ec ("tunnels: Remove encapsulation offloads on decap.")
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

