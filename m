Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.132.42.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736726;
	b=yG7bYI4JLRWbReBOZcA/urjbhGJ3xDIaCr6eVayM84oHP/wRxUhM/BWh1BR235IV06PE
	 aD/lDLZIYJmbN2wUZR9/f3hTmSqN+NXqZt1QSbJ1ldhyxUrVq0XDtyqzPh3mE1M93sbWJ
	 GCRVp1gMmHtNyhXr5pivUL5VVwH9RBONj1FlEoS34vqRWOUPrM18bdeX6bod+ovn1g4X7
	 P04bplTOSsRNq7D2ylpPMvTXk24EqBcU/dakNQ4dfPtJg8Krj/WBPMHqW3pAO6hzNvOpA
	 XmxuyvUcktiiBm7P383PVdrq1JpSR0k+ULKNQ40W+HAsuhsEftlLAB/ytrc+vAQ/TfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736726;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PkiTD/69uytizWgi2FyagEojuIA0mGo1o2pYV4knZ+k=;
	b=kd1hZ2BmgRl5+fuFyEPru/k1rbinFttp05V+rQUqUEXIFrYWOUdra/NPQxHjZGDILsEy
	 9OGm3Oaak6Ae1pyqMoLxgKdXx6cxMS4qiSdocNALatC9L/NwDwqleLXQ9Cj+/QzGNVpYC
	 4ejECIe+LArpXPQNq/RFMME9e4b/vkIHYQwM4JdUORjYCfgZhrQnL0wp3kZKPnTM7QCX4
	 GUcDZzak55eu3PayP/MlKVXcmGQCxTcxQbGW3UZKcog6OcWI9TTvx8/aKFK94Wn5ZnCtU
	 Qydh5ZepM9yEqTrPNX6bnLcCQT2kLzRAyfo4qV33p16FgXABGOJWOa69Rhw1Dg+nLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=phenome.org;
	spf=none smtp.mailfrom=hal.phenome.org;
	arc=none smtp.remote-ip=91.132.42.103
Received: from hal.phenome.org (hal.connected.by.freedominter.net [91.132.42.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E7F606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=phenome.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hal.phenome.org
Received: by hal.phenome.org (Postfix, from userid 0)
	id D7599FF94C; Tue, 08 Dec 2026 14:31:56 +0100 (CET)
Date: Tue, 8 Dec 2026 14:31:56 +0100
From: Antony Antony <antony@phenome.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>, Ilan Tayari <ilant@mellanox.com>,
	netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Message-ID: <axgGzLV0O8LfSqWz@bern>
References: <20261206230503.627379-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206230503.627379-1-julius@bairaktaris.de>

On Mon, Dec 07, 2026 at 12:05:03AM +0100, Julius Bairaktaris wrote:
> xfrm_output() marks a GSO skb as encapsulated whenever
> xfrm_dev_offload_ok() accepts the state. That covers a state bound to
> an offload device and also every ESP state without one once the ESP
> offload type for its family is registered (esp4_offload/esp6_offload
> built in or loaded): xfrm_set_type_offload() sets x->type_offload for
> every new state, and xfrm_dev_offload_ok() returns true when no device
> is set, so the packet takes the ESP GSO path in software.
> 
> Transport and tunnel mode save the inner transport header for it. The
> BEET encap functions do not, so inner_transport_header keeps whatever
> the skb had. For a forwarded TCP packet that was never encapsulated it
> is unset, qdisc_pkt_len_segs_init() gets a negative inner transport
> offset and drops every GSO packet as SKB_DROP_REASON_SKB_BAD_GSO: TCP
> over a BEET SA stops as soon as the packets are GSO, with or without
> crypto offload.
> 
> Save the inner transport header in xfrm4_beet_encap_add() and
> xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
> already saved it.
> 
> Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> Found while chasing GSO drops on forwarded tunnel traffic. Tested in
> QEMU with network namespaces on net 6902a2bb708c: a forwarded TCP
> stream merged by GRO into an ESP BEET SA, once offloaded to netdevsim
> and once with no offload device. Without the patch both GSO packets are
> dropped as SKB_DROP_REASON_SKB_BAD_GSO in each case; with it they are
> segmented and handed to the device.

I am curious.
Do you have a testcase? would you like to share it?
Is it something to add tools/testing/selftests/net/xfrm_state.sh? Would
it fit into that test script model? with software offload.
