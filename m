Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217150;
	b=Xfluh6yfPGu9aG6EjRTmu8mUVar/nGoiJ59r2VT+IloHYNvQlIOJf5JsgvdHzROaKnhr
	 lVm3DYAES0RsTmNjzqCipkBmgpVuNkBcpX5Pcv3u0v9YwhF0xRB/OSBS65QNVTbD/HJAY
	 xaIMyYfCiBrxisD/YEco6rM5lGh0B9ezGiIluLbJHTHlv17IOsQj7ePdWreFtC2akL7Aa
	 S5ganUC4RS8lwXtt1QHpRJZZ7btvyUVBgdQWIDWDn9JlboYnjvSgHjgkyEya6D+fspkWu
	 ba+33OSijDJvlV2Nk5iEZ4p8vDujQ2AWD3b+kDVDAmlWwJXgjhfAl3p8q+8D7ED//+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217150;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7hCUWAbfsvxjltKWvznHRlNXqLBfF5BxujpygJ8w+bc=;
	b=SULO3rybKQ1laI0IxF04YcrdoGYKcaCHnPliozzW4cIBsCTMn6yZzWbgLD5lyXZkKGYz
	 M2Dc5G0aiKMILHiKVkDC0WV/vc19WxMxLkbG/Wr/b7Njdwfei842TTL0P6XSrPSh1iYKj
	 /YcPfrHTkRysAxquFNc/cTSfc2GFHwHnR/p6C5RanIONt5h2iYiy32PLXpQO81zwyWR3r
	 qEPk9Ssy2Nbf2Ne0cMs7OVn7o+5g6JTIs34e/BGtZDKNmIXURNsvattpsmOWtRffRFgop
	 ixUVpiNX6JRD0iGGsnipnRm+B/ukO4amV3E/dDtLGb8jzfF+K61X9WIZr0x2COA+zFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX7KMhZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F36606A333
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX7KMhZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10FEB1F0089A;
	Wed,  2 Dec 2026 13:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217150;
	bh=7hCUWAbfsvxjltKWvznHRlNXqLBfF5BxujpygJ8w+bc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YX7KMhZDCLwx9Jl2RPJmBbPRvquNQzzsA8FWqoTRnDMMJd+JdyOgCp4zfqErSb3oN
	 BZCf7ruYQW8DBUsxePhoKEZg+ZAjj76jkQFAZIUhH+XPMhTL/gQrHJWOPVtkRvZXCt
	 8ItFx3SSyfZya/17yujmjZyKUq45tlCxIWJZ0z7lGLlHqvoy9xqK9nhI1o/8LJe6wr
	 gugnNhlU0K5Kgm+irm9P8hqYWg1IlfdiEKmhzguRk/BHFsrU+kCaKZUcZdtqPQ388Y
	 OyDxdG6ROkONGzu6gc0sMpCjLM+0MJvl4nrA7zCvfTMmsrvRWfd/U9fA3thDUQLUh/
	 vHSdUdO9U5uVQ==
Subject:
 Re: [PATCH 11/22] xfrm: fix selector matching for IPv6 atomic fragments
From: netdev-bot+sashiko@kernel.org
To: steffen.klassert@secunet.com
Cc: davem@davemloft.net, kuba@kernel.org, herbert@gondor.apana.org.au,
 netdev@vger.kernel.org
Date: Wed, 02 Dec 2026 13:12:29 +0000
Message-ID: <179621714961.3146.8801090367833323429@kernel.org>
In-Reply-To: <20261201124252.1163254-12-steffen.klassert@secunet.com>
References: <20261201124252.1163254-12-steffen.klassert@secunet.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves the same IPv6 policy miss open for some atomic
  fragments.
- [Low] The patch rewrites the default-offset (*offset == 0) path of the
  exported helper ipv6_find_hdr() in net/ipv6/exthdrs_core.c, and the…

--

xfrm: fix selector matching for IPv6 atomic fragments

This patch makes ipv6_find_hdr() set a new IP6_FH_F_NON_ATOMIC flag when
it finds a Fragment header with a non-zero offset or MF set. In
__xfrm_decode_session(), IPv6 packets that the flow dissector flagged as
fragments are parsed again with ipv6_find_hdr(). If every Fragment
header is atomic, FLOW_DIS_IS_FRAGMENT is cleared and the ports are
restored, so decode_session6() fills in the selector fields.

> diff --git a/net/ipv6/exthdrs_core.c b/net/ipv6/exthdrs_core.c
> index 764c694fb417a..bf4253426c732 100644
> --- a/net/ipv6/exthdrs_core.c
> +++ b/net/ipv6/exthdrs_core.c

[ ... ]

> @@ -192,23 +193,20 @@ EXPORT_SYMBOL_GPL(ipv6_find_tlv);
>  int ipv6_find_hdr(const struct sk_buff *skb, unsigned int *offset,
>  		  int target, unsigned short *fragoff, int *flags)
>  {
> -	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
> -	u8 nexthdr = ipv6_hdr(skb)->nexthdr;
> +	unsigned int start = *offset ?: skb_network_offset(skb);
> +	struct ipv6hdr _ip6, *ip6;
>  	int exthdr_cnt = 0;
> +	u8 nexthdr;
>  	bool found;
>  
>  	if (fragoff)
>  		*fragoff = 0;
>  
> -	if (*offset) {
> -		struct ipv6hdr _ip6, *ip6;
> -
> -		ip6 = skb_header_pointer(skb, *offset, sizeof(_ip6), &_ip6);
> -		if (!ip6 || (ip6->version != 6))
> -			return -EBADMSG;
> -		start = *offset + sizeof(struct ipv6hdr);
> -		nexthdr = ip6->nexthdr;
> -	}
> +	ip6 = skb_header_pointer(skb, start, sizeof(_ip6), &_ip6);
> +	if (!ip6 || (*offset && ip6->version != 6))
> +		return -EBADMSG;
> +	nexthdr = ip6->nexthdr;
> +	start += sizeof(struct ipv6hdr);

[Severity: Low]
This isn't a bug, but this hunk changes the default *offset == 0 path of
the exported ipv6_find_hdr(). That affects all of its callers (netfilter
ip6t/nft, IPVS, OVS, act_ct, act_pedit, seg6, BPF and several drivers),
and the commit message doesn't mention it.

The old code read ipv6_hdr(skb)->nexthdr directly. The new code goes
through skb_header_pointer() and can now return -EBADMSG on this path
when the packet is shorter than skb_network_offset(skb) plus
sizeof(struct ipv6hdr).

The commit message says:

    Read with skb_header_pointer() so decoding does not pull or
    reallocate the skb.

The old ipv6_find_hdr() did not pull or reallocate the skb either, so
this sentence doesn't seem to describe this change.

Since this is tagged for stable, could the commit message mention the
change to the shared helper?

[ ... ]

> diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
> index 6baff3f797f8c..d2e938d4db9aa 100644
> --- a/net/xfrm/xfrm_policy.c
> +++ b/net/xfrm/xfrm_policy.c
> @@ -3530,9 +3530,26 @@ int __xfrm_decode_session(struct net *net, struct sk_buff *skb, struct flowi *fl
>  		decode_session4(&flkeys, fl, reverse);
>  		break;
>  #if IS_ENABLED(CONFIG_IPV6)
> -	case AF_INET6:
> +	case AF_INET6: {
> +		unsigned int offset = 0;
> +		int thoff = flkeys.control.thoff;
> +		int fh_flags = 0;
> +
> +		if ((flkeys.control.flags & FLOW_DIS_IS_FRAGMENT) &&
> +		    ipv6_find_hdr(skb, &offset, -1, NULL, &fh_flags) >= 0 &&
> +		    (fh_flags & IP6_FH_F_FRAG) &&
> +		    !(fh_flags & IP6_FH_F_NON_ATOMIC)) {

[Severity: High]
Can atomic fragments with many extension headers still miss a policy
here?

The flow dissector walks up to MAX_FLOW_DISSECT_HDRS (15) headers when it
sets FLOW_DIS_IS_FRAGMENT, ip_proto and thoff. ipv6_find_hdr() gives up
earlier, after IP6_MAX_EXT_HDRS_CNT (12):

net/ipv6/exthdrs_core.c:ipv6_find_hdr() {
    ...
		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
			return -EBADMSG;
    ...
}

Take a packet with 13 to 15 extension headers in which every Fragment
header is atomic, followed by UDP, TCP, ICMPv6 or GRE. The dissector
reaches L4, but ipv6_find_hdr() returns -EBADMSG. The >= 0 test fails,
FLOW_DIS_IS_FRAGMENT stays set, and decode_session6() drops the ports,
the ICMPv6 type/code and the GRE key.

Local delivery seems to be covered, because ip6_protocol_deliver_rcu()
drops packets with more than IP6_MAX_EXT_HDRS_CNT extension headers
before the transport-level policy check. The forwarding path has no such
limit:

ip6_forward()
  xfrm6_policy_check(NULL, XFRM_POLICY_FWD, skb)
    __xfrm_decode_session()
      __skb_flow_dissect()      <- reaches L4, sets FLOW_DIS_IS_FRAGMENT
      ipv6_find_hdr()           <- returns -EBADMSG
      decode_session6()         <- ports and type/code left zero

The xfrm6_route_forward() call in ip6_forward() takes the same route.

Could a remote sender then get plaintext past a port-specific or
ICMPv6-type-specific FWD policy on a gateway? That is the "Plaintext can
then miss a matching policy" case the commit message describes as fixed.

The same packet without the Fragment header is decoded correctly, so
this only affects the atomic-fragment form the patch targets. None of
ipv6_find_hdr(), the flow dissector or this hunk appears to change after
this commit.

Would it be more robust to record the non-atomic fragment state during
the walk the flow dissector already does, instead of parsing again with
a helper that has a different header limit?

> +			if (offset > U16_MAX)
> +				thoff = (int)offset;
> +			flkeys.control.flags &= ~FLOW_DIS_IS_FRAGMENT;
> +			flkeys.ports.ports = skb_flow_get_ports(skb,
> +								thoff,
> +								flkeys.basic.ip_proto,
> +								NULL, 0);
> +		}
>  		decode_session6(&flkeys, fl, reverse);
>  		break;
> +	}
>  #endif
>  	default:
>  		return -EAFNOSUPPORT;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201124252.1163254-2-steffen.klassert%40secunet.com
