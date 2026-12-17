Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537983;
	b=NsG4MSi9tcb/i0TAI/9mV7n+z/N4yUDoS7dbnNxIcBKVf9r6OWvr+fIR7/cfAml18bpa
	 BEpdy7HWaRQcTM3xU7gurMfoUxzHsPU0kDAkXkoGjzYgXhhgqMqjBdQtC1/OIAhYtw1VQ
	 noJV5YBiQHHH3Ft2Y9CBY4fq+mAEI0r7Ne57sIi07SWwyjogSWQHKvgHuhzzVU82qZKTS
	 QZLMWhX6sZBGU5VyrPulGaLq2D1s2Z+8oR6ZVCMUvrrhUfR/M1E3CvInpBOVXEQSROL0V
	 eGGl/ZIGK8MrmgqGsyMbkJqx1xul3/T5fuKgBs3yZ8CCPu0cozWbYiOLWt/L6AM+lFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537983;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aLI66LRHKN8RQhp17oat2fi7iA3UOqgPXwQdEDMR1Ug=;
	b=z4p999yTkDRyZcgJtz85gsyiuFFe+CetbTpNAcM9R/Uhupu6Bc+Lv8XONcmyTXx+Odpf
	 gwl4VMQAfD4DL7bwjGSKbLyyizw6X4ndjW5mEVydtidWnqIKKI3WJrZuxRKEPaAnKNUAz
	 h07wZcS5HMMnOMhamY+MA9Wg1j0k9QkLwOtnkHDVE4wNwVNoiWDskj7iisAqTazJwdmRx
	 zX68V57r5/wVzR9Wlryk8VTQev7iLmhEs3fLcyNJ5WTb8QmsgvcfzhMpxqGDby2tfGuNs
	 IPBM/EoUObWFU7xWShgUIUV5I+XguBDxnOTu748au6c2sUJCK7gGCqjq960hVaSF6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndp1HVNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985F4606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndp1HVNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9171A1F000D9;
	Thu, 17 Dec 2026 20:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537983;
	bh=aLI66LRHKN8RQhp17oat2fi7iA3UOqgPXwQdEDMR1Ug=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ndp1HVNwhDIHRwKD2jpym1XXcxhPk2KyfiOAKeP2gL5xMTCqR0Wp0fADtdXsbJErT
	 xv5mMCNvMwGY+cWXpU27YYujG1tFheYJ2lJuMS8tONPrjKnQ0qpvACfO0tt3eHDwRt
	 Vj/UWhr4f6BAuebLAtcQllpG+bYr+93TzwANPgjRSw9p+4W8cY7BaK4xREyptXdTzl
	 ZIQyMlbSzd7/3f/3CyyDAkLxW6BmR6WoNGSr5c7nVvPf/urZS4xsJeXDo/wKhGeGFy
	 kE/zoJlBYI3yvvyModprT6EC730DBa8eSb7nnjkxTPJjYHiq5keS80LTMPhU7ZKFNi
	 9tOIrmT/7C64A==
Subject: Re: [PATCH net] openvswitch: limit IPv6 extension-header parsing
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: aconole@ovn.org, echaudro@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, i.maximets@ovn.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Thu, 17 Dec 2026 20:06:22 +0000
Message-ID: <179753798214.3147.3538216903558952326@kernel.org>
In-Reply-To: <20261215080326.1617342-1-shawnq1@163.com>
References: <20261215080326.1617342-1-shawnq1@163.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] get_ipv6_ext_hdrs() (net/openvswitch/flow.c:281-283) now stops
  walking once exthdr_cnt reaches IP6_MAX_EXT_HDRS_CNT (12).
- [Low] Parts of the permanent commit message are inaccurate or cannot be
  checked.

--

openvswitch: limit IPv6 extension-header parsing

This patch stops the IPv6 extension-header walk in get_ipv6_ext_hdrs() in
net/openvswitch/flow.c at IP6_MAX_EXT_HDRS_CNT, the same limit that
ipv6_find_hdr() enforces. Before this, the OVS walk went through the rest
of an over-limit chain before the core parser rejected it.

Link: https://gist.github.com/shaos26/4fefca955c73e9a143225e76600b3a12

> Stop the OVS walk at the same limit. A KUnit test confirms that the
> unmodified parser records a late Routing header before returning an error.
> A live two-port OVS kernel-datapath test forwards a 12-header IPv6/UDP control
> packet and drops an over-limit chain.

[Severity: Low]
Does this patch cause the drop of the over-limit chain? The old and new
kernels both seem to take the same path for such a chain:

ipv6_find_hdr() returns -EBADMSG
parse_ipv6hdr() returns -EPROTO
key_extract():
    case -EPROTO:
        skb->transport_header = skb->network_header;
        error = 0;
        break;

In both cases the packet is classified with ip.proto = NEXTHDR_NONE. The
notes below the cut line also say the packets were "missed/lost" on each
kernel. That makes the drop look like existing flow-miss behaviour.

The ovs-ipv6-exthdr KUnit test is not part of this patch, and there is no
KUnit code under net/openvswitch/. The only way to find it is the
external gist.

The impact statement ("excess packet-processing work, not memory
corruption or a system-wide denial of service") is below the --- line, so
it won't be in the commit. Could it go into the changelog for people
backporting from the Fixes: tag?

The message also doesn't say that over-limit chains now get a truncated
exthdrs key, and userspace can see that key (see below).

> diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
> index 5fbeb0cca9dce..55e5c09941535 100644
> --- a/net/openvswitch/flow.c
> +++ b/net/openvswitch/flow.c
> @@ -271,12 +271,17 @@ static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
>  	u8 next_type = nh->nexthdr;
>  	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
>  	int dest_options_header_count = 0;
> +	int exthdr_cnt = 0;
>  
>  	*ext_hdrs = 0;
>  
>  	while (ipv6_ext_hdr(next_type)) {
>  		struct ipv6_opt_hdr _hdr, *hp;
>  
> +		if (next_type != IPPROTO_NONE &&
> +		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> +			return;

[Severity: Medium]
Can this early return change which datapath flows an over-limit packet
matches?

When the walk stops here, key->ipv6.exthdrs holds only the OFPIEH12_*
bits from the first 12 headers. Nothing in the key shows that the walk
stopped early.

The packet is not dropped later. ipv6_find_hdr() fails with -EBADMSG on
the same chain and parse_ipv6hdr() returns -EPROTO. key_extract() then
treats that as success and leaves exthdrs as it is.

The truncated value is then used in two places:

  - flow matching, via SW_FLOW_KEY_PUT(match, ipv6.exthdrs, ...) in
    ovs_key_from_nlattrs()
  - upcalls to userspace, as OVS_KEY_ATTR_IPV6_EXTHDRS from
    __ovs_nla_put_key()

Take 12 Destination Options headers, then a Routing header, then UDP:

  before: exthdrs = DEST | UNREP | ROUTER | UNSEQ
  after:  exthdrs = DEST | UNREP

Would a flow that matches OFPIEH12_ROUTER to drop routing-header traffic
stop matching this packet? It would then fall through to a lower-priority
flow. A remote sender could put a header at position 13 or later to keep
it out of exthdrs-based matching.

flow.h defines each bit as whole-packet presence ("Router header
present", ...). That no longer holds for these chains.

Any chain that reaches this limit already has OFPIEH12_UNREP set, so only
policies that match on a specific late header or on UNSEQ are affected.

Should the over-limit case be recorded in the key, or handled some other
way during key extraction, so the key does not just look like a shorter
chain?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215080326.1617342-1-shawnq1%40163.com
