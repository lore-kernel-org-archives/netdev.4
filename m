Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282143;
	b=lXNSj+2CyIxzEC8uf70E9WLGrfwWP+R76m1+oPZuiwKU+Ai6OCPUqY1Nfjhtwwvj3suC
	 qI/yq34f2LDg4DETTmH68hB8KQu+83iiIUFHoOLl5JZzK+dkpXh4jB5lr0JhuJxaESR0i
	 Lo8trEOHxzeOqbvQTgfyHXEaF6bzKelMQwH/CxMXl+TCeq23TWhc/9JdL6WWP4avw0qTe
	 kdT6cyDTUWVHAEU0C2fDNGuforxnYDXvvGb2Ol8wpVo1qO1l+kZioFm8eYevNmo2+se/p
	 ueeswKqvo3PmXSPn6KD5gty71Z755LR0YdB2dx9UdedXkiQHzEYaK9orJLI6Q3JaOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282143;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy;
	bh=zKEdVZzz53CEHQ+O7LysnrqnXVFrHyZLYbT1V2U/XLs=;
	b=SJN2O1ifxobxLgEqqavLq8zdlwH1sPDwrSllwIiJVO4gMcZ2L59T5Xn1f2VZnzNqqbNS
	 qBzonnPUFx+mA+iiUOl80VHSFjVFpTRRovRw8R52pMisfIs1EqsYD6ahZzCFy2qS9klpb
	 Ah62V2vL8Dr8iNcm2UphDYwoYAsnadDFB4N9xpbgLi9vFeoRjup1D7Kt97WvzAvr62wQF
	 60cNgnGwVw2jmkHJw570wtKhlmuhUFSZk/siFp/zc2JIPXa01AHx96oCQEVYWW5m53pTV
	 2GEClITJ+0VJ7jiv3iC3oc4zmGTXeAQYWyokxyEtaPejGQyJiE619urkUbylPmwnj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=eJqMCuiV;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13AA606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=eJqMCuiV
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id D7B71207E4;
	Thu,  3 Dec 2026 08:15:40 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id IetmcqDUJWD9; Thu,  3 Dec 2026 08:15:39 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id A2FEE207C6;
	Thu,  3 Dec 2026 08:15:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com A2FEE207C6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796282139;
	bh=zKEdVZzz53CEHQ+O7LysnrqnXVFrHyZLYbT1V2U/XLs=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=eJqMCuiVEBNz4iaJ0b3dpgmfNmmUV0t1bWh9KMTXw7pruDId1rQ5yvVZpjNFtP4pj
	 d9wBODvgcMQT74RuGI5H23YImaKw9TCTs4XpwE4oEjXivC1r3QF7p4lhK5TEE27jl0
	 zhCIBes1T/cusNAdEjYugC3mXLpkuFGp3otQfpooeZ5fQ9biEPlGOo+b9Jmx/1PU2R
	 T01eQEsQMWXvV1vsBqffRHPR0Y6gaM4A2VuQ9SZ6gQ4u2wbGn8xUr2sS9C5BRfj/wG
	 er1Du5R64GEpEkxWFCmH+nPkgHO7Hv+0QxQuGxzatt72VysSsWZKICcxOb/IFBMr85
	 8J1k436Lk1/Qg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 3 Dec
 2026 08:15:38 +0100
Received: (nullmailer pid 1016990 invoked by uid 1000);
	Thu, 03 Dec 2026 07:15:37 -0000
Date: Thu, 3 Dec 2026 08:15:37 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <herbert@gondor.apana.org.au>,
	<netdev@vger.kernel.org>, =?iso-8859-1?B?Suly6W15?= Jean
	<Jeremy.Jean@oss.cyber.gouv.fr>
Subject: Re: [PATCH 11/22] xfrm: fix selector matching for IPv6 atomic
 fragments
Message-ID: <axEXGf9BuBWH4IO8@gauss4>
References: <20261201124252.1163254-12-steffen.klassert@secunet.com>
 <179621714961.3146.8801090367833323429@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179621714961.3146.8801090367833323429@kernel.org>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

Ccing the author of the patch.

On Wed, Dec 02, 2026 at 01:12:29PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix leaves the same IPv6 policy miss open for some atomic
>   fragments.
> - [Low] The patch rewrites the default-offset (*offset == 0) path of the
>   exported helper ipv6_find_hdr() in net/ipv6/exthdrs_core.c, and the…
> 
> --
> 
> xfrm: fix selector matching for IPv6 atomic fragments
> 
> This patch makes ipv6_find_hdr() set a new IP6_FH_F_NON_ATOMIC flag when
> it finds a Fragment header with a non-zero offset or MF set. In
> __xfrm_decode_session(), IPv6 packets that the flow dissector flagged as
> fragments are parsed again with ipv6_find_hdr(). If every Fragment
> header is atomic, FLOW_DIS_IS_FRAGMENT is cleared and the ports are
> restored, so decode_session6() fills in the selector fields.
> 
> > diff --git a/net/ipv6/exthdrs_core.c b/net/ipv6/exthdrs_core.c
> > index 764c694fb417a..bf4253426c732 100644
> > --- a/net/ipv6/exthdrs_core.c
> > +++ b/net/ipv6/exthdrs_core.c
> 
> [ ... ]
> 
> > @@ -192,23 +193,20 @@ EXPORT_SYMBOL_GPL(ipv6_find_tlv);
> >  int ipv6_find_hdr(const struct sk_buff *skb, unsigned int *offset,
> >  		  int target, unsigned short *fragoff, int *flags)
> >  {
> > -	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
> > -	u8 nexthdr = ipv6_hdr(skb)->nexthdr;
> > +	unsigned int start = *offset ?: skb_network_offset(skb);
> > +	struct ipv6hdr _ip6, *ip6;
> >  	int exthdr_cnt = 0;
> > +	u8 nexthdr;
> >  	bool found;
> >  
> >  	if (fragoff)
> >  		*fragoff = 0;
> >  
> > -	if (*offset) {
> > -		struct ipv6hdr _ip6, *ip6;
> > -
> > -		ip6 = skb_header_pointer(skb, *offset, sizeof(_ip6), &_ip6);
> > -		if (!ip6 || (ip6->version != 6))
> > -			return -EBADMSG;
> > -		start = *offset + sizeof(struct ipv6hdr);
> > -		nexthdr = ip6->nexthdr;
> > -	}
> > +	ip6 = skb_header_pointer(skb, start, sizeof(_ip6), &_ip6);
> > +	if (!ip6 || (*offset && ip6->version != 6))
> > +		return -EBADMSG;
> > +	nexthdr = ip6->nexthdr;
> > +	start += sizeof(struct ipv6hdr);
> 
> [Severity: Low]
> This isn't a bug, but this hunk changes the default *offset == 0 path of
> the exported ipv6_find_hdr(). That affects all of its callers (netfilter
> ip6t/nft, IPVS, OVS, act_ct, act_pedit, seg6, BPF and several drivers),
> and the commit message doesn't mention it.
> 
> The old code read ipv6_hdr(skb)->nexthdr directly. The new code goes
> through skb_header_pointer() and can now return -EBADMSG on this path
> when the packet is shorter than skb_network_offset(skb) plus
> sizeof(struct ipv6hdr).
> 
> The commit message says:
> 
>     Read with skb_header_pointer() so decoding does not pull or
>     reallocate the skb.
> 
> The old ipv6_find_hdr() did not pull or reallocate the skb either, so
> this sentence doesn't seem to describe this change.
> 
> Since this is tagged for stable, could the commit message mention the
> change to the shared helper?
> 
> [ ... ]
> 
> > diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
> > index 6baff3f797f8c..d2e938d4db9aa 100644
> > --- a/net/xfrm/xfrm_policy.c
> > +++ b/net/xfrm/xfrm_policy.c
> > @@ -3530,9 +3530,26 @@ int __xfrm_decode_session(struct net *net, struct sk_buff *skb, struct flowi *fl
> >  		decode_session4(&flkeys, fl, reverse);
> >  		break;
> >  #if IS_ENABLED(CONFIG_IPV6)
> > -	case AF_INET6:
> > +	case AF_INET6: {
> > +		unsigned int offset = 0;
> > +		int thoff = flkeys.control.thoff;
> > +		int fh_flags = 0;
> > +
> > +		if ((flkeys.control.flags & FLOW_DIS_IS_FRAGMENT) &&
> > +		    ipv6_find_hdr(skb, &offset, -1, NULL, &fh_flags) >= 0 &&
> > +		    (fh_flags & IP6_FH_F_FRAG) &&
> > +		    !(fh_flags & IP6_FH_F_NON_ATOMIC)) {
> 
> [Severity: High]
> Can atomic fragments with many extension headers still miss a policy
> here?
> 
> The flow dissector walks up to MAX_FLOW_DISSECT_HDRS (15) headers when it
> sets FLOW_DIS_IS_FRAGMENT, ip_proto and thoff. ipv6_find_hdr() gives up
> earlier, after IP6_MAX_EXT_HDRS_CNT (12):
> 
> net/ipv6/exthdrs_core.c:ipv6_find_hdr() {
>     ...
> 		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> 			return -EBADMSG;
>     ...
> }
> 
> Take a packet with 13 to 15 extension headers in which every Fragment
> header is atomic, followed by UDP, TCP, ICMPv6 or GRE. The dissector
> reaches L4, but ipv6_find_hdr() returns -EBADMSG. The >= 0 test fails,
> FLOW_DIS_IS_FRAGMENT stays set, and decode_session6() drops the ports,
> the ICMPv6 type/code and the GRE key.

Might happen because IPv6 does not limit the number of extension
headers, but this is a bit artificial. A packet with 13 to 15 extension
headers has other problems as well. Can be fixed as a followup.

> 
> Local delivery seems to be covered, because ip6_protocol_deliver_rcu()
> drops packets with more than IP6_MAX_EXT_HDRS_CNT extension headers
> before the transport-level policy check. The forwarding path has no such
> limit:
> 
> ip6_forward()
>   xfrm6_policy_check(NULL, XFRM_POLICY_FWD, skb)
>     __xfrm_decode_session()
>       __skb_flow_dissect()      <- reaches L4, sets FLOW_DIS_IS_FRAGMENT
>       ipv6_find_hdr()           <- returns -EBADMSG
>       decode_session6()         <- ports and type/code left zero
> 
> The xfrm6_route_forward() call in ip6_forward() takes the same route.
> 
> Could a remote sender then get plaintext past a port-specific or
> ICMPv6-type-specific FWD policy on a gateway? That is the "Plaintext can
> then miss a matching policy" case the commit message describes as fixed.
> 
> The same packet without the Fragment header is decoded correctly, so
> this only affects the atomic-fragment form the patch targets. None of
> ipv6_find_hdr(), the flow dissector or this hunk appears to change after
> this commit.
> 
> Would it be more robust to record the non-atomic fragment state during
> the walk the flow dissector already does, instead of parsing again with
> a helper that has a different header limit?
> 
> > +			if (offset > U16_MAX)
> > +				thoff = (int)offset;
> > +			flkeys.control.flags &= ~FLOW_DIS_IS_FRAGMENT;
> > +			flkeys.ports.ports = skb_flow_get_ports(skb,
> > +								thoff,
> > +								flkeys.basic.ip_proto,
> > +								NULL, 0);
> > +		}
> >  		decode_session6(&flkeys, fl, reverse);
> >  		break;
> > +	}
> >  #endif
> >  	default:
> >  		return -EAFNOSUPPORT;
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201124252.1163254-2-steffen.klassert%40secunet.com
