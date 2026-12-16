Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398947;
	b=2JIHzcKVoDWE+2UviVw8zd0t19OW36VjDVrKj6iNDqba8PPadNfQR/lVKvyBw/TCyp6c
	 VrgG1zq6Ww0AijHat1ecELwV/sBhg9jAt3k7tpaWXI1skDeB9dMRayc9JvpEoSrKH0TV0
	 k3/y5UIrcqFtKhNoNSd1kDfVJU1r7lSeNLkr+rDHduVWEMyE1/d9zBsN9j0q4te2YBFc0
	 ciKUgqQRNuyoxrV6OY3UJ4O+c5HV/Mp79Nlx/1DsVccn54DjNtsUCmGkgwn8kJshsk106
	 BZi0Zjra9tWzKs7+TTM63OSt1VtLcyjP25KVDxzBTmmjKiJWTdq9IHfOJNb4S6+Sfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398947;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XKkkoPHCcIVySPItun//rEWIPEJZMzIMTyL6T927L+U=;
	b=n1TeEiAh2YJCgxRkxxulutvKA3g0M/OFu945+h8XnfxU/r8Ax3l6Wo/iAzNfNHXmCUVd
	 yv4KdYiMLkwa4utoUxCbrGe8qToibh8aOJ1mJc5RSgiVY8e2q6E0Zs+XGdeMchA9Va9JW
	 g06MFCSVL/yFyx7stkXlHJxUYHxMbNukcv6X50FKvNdUl4xV4mdH9TbBb0LF53WaQ+z/0
	 6Q3r+GNGax0rxKW/ue6/Ry2jOfJHuIzKLiBpsn8zh9bMsw+CY5LqE6IfkH47CVuXpZVg2
	 JeoVin9zI9Xdinp/5tw2slfDHzu6Cq2dqGpbtJGotJmE8TQEpAdCnQG9mV0FRgE0fVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HVFuw6yf;
	arc=none smtp.remote-ip=91.218.175.196
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76C2606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HVFuw6yf
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ksib8THuqjsJ0yd2U74KpOo9YL4R6/+5shxtyQi9A0c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797398944; v=1; x=1798003744;
 b=HVFuw6yflIRz7IVtJKspsMswtKaYivCwdiNx3jjm1z7cxpzcq4IcVbGXgwLiJZWCWbHN1AdJ
 hcUWmgCP1tFmgq71gxYYQ3YCONTJG8IPb905eZgeNtl0FmEqDekWYjK4A4+YppO48XKBEGdy2b8
 waJEMKrqE7SnA/NK01j9V/E4=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2536436a76dcc2b4;
	Wed, 16 Dec 2026 05:29:03 +0000
X-Mizu-Trace-ID: 2536436a76dcc2b4
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 13:28:41 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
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
	Mathieu Xhonneux <m.xhonneux@gmail.com>, netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
Message-ID: <ayIhiYjVoJ5KBCHm@fedora>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
 <ayCalWkagOazLLe9@fedora>
 <179733516190.107746.2120870598509392856@gmail.com>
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
In-Reply-To: <179733516190.107746.2120870598509392856@gmail.com>

Hi Kyuwon,
On Tue, Dec 15, 2026 at 05:42:35PM -0800, Kyuwon Cho wrote:
> Hi Hangbin,
> 
> On Tue, Dec 15, 2026 at 09:40:37AM +0800, Hangbin Liu wrote:
> > > +static inline void skb_clear_encap(struct sk_buff *skb)
> > > +{
> > > +	skb->encapsulation = 0;
> > > +	skb->encap_hdr_csum = 0;
> > > +	skb->inner_protocol = 0;
> > > +	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
> >
> > The name is skb_clear_encap, but we also set the inner_protocol_type to
> > ENCAP_TYPE_ETHER blindly. Is there any possibility that the
> > inner_protocol_type is ENCAP_TYPE_IPPROTO?
> 
> Yes, it can be ENCAP_TYPE_IPPROTO on entry. ipip, sit and ip6_tunnel
> (FOU/GUE included) set it with skb_set_inner_ipproto() on transmit, as
> do ipvs tunnel mode and the flowtable tunnel path. Such a packet can
> cross a veth into another netns and be decapsulated there;
> skb_scrub_packet() leaves these fields alone, so iptunnel_pull_offloads(),
> the SRH decap or bpf_skb_adjust_room() sees ENCAP_TYPE_IPPROTO. Today
> those paths clear only skb->encapsulation and leave the type and
> inner_ipproto behind.
> 
> Resetting the type is intended. ENCAP_TYPE_ETHER is 0, so after the
> helper both the type and the union are zero: the state of a freshly
> allocated skb (skbuff_clear()), and what skb_set_inner_protocol(skb, 0)
> would give. ENCAP_TYPE_IPPROTO next to a zeroed union would describe an
> inner_ipproto that is no longer there.
> 
> Nothing after the decap relies on the old type. Every path that marks
> the skb encapsulated again writes the type with the value:

Thanks for the explanation.

> skb_set_inner_protocol()/skb_set_inner_ipproto() on transmit,
> inet_gro_complete()/ipv6_gro_complete() in GRO, and in this series the
> Geneve GRO hint path (patch 2/5), whose hint geneve only builds for
> ENCAP_TYPE_ETHER. skb_mpls_push() checks only the union, which is now
> zero, and then calls skb_set_inner_protocol(). The readers of the type
> (skb_udp_tunnel_segment(), xfrm_get_inner_ipproto(), the drivers'
> features_check) look at it only with skb->encapsulation set or with
> SKB_GSO_UDP_TUNNEL, which the decap paths strip.
> 
> So I would keep the helper as is. If it helps, I can say in the commit
> message that the type goes back to its zero value.

Yes. If you post a new version, it would be good to add a comment noting
that later encapsulation will overwrite this value.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
