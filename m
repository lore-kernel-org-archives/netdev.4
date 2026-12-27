Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357515;
	b=4rEreMtghop6LvYc6FgGvulU0+ZNtqcp3eFzskpebchr0eMhQ5JlrfnICat95M/UlZ0B
	 ekHxzX6cTX1r2ytRmgtEEFHZNx+1z6qpTFmvwk5J0vVM2Gg3MLRD1gvvpmtHVaqNkw/t3
	 bN2+fpDsqy4x1wgFeH5Sv/C5HhpQkkxBFKZwZZOMOGZsqd7YsF3rGWq/Sv3l1QtqPKZ4z
	 fr1OawO1rZHmAka6xlIpDP3ryd8X08PCBfaL8Q4AplUgOWyIhgew53+F+U7e14THCT5k+
	 IXKg6SlNEdqohefkWmOiVO+36XkvgaDiaGr6y5vZot0NGSyXy6fNzs/2g/Vrw1DMwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357515;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qEKatGaJkpN34p1bPTrirG4bFOvLCjIYwP/z3owHl3A=;
	b=Ee88TeQMRTqgA0+9hKYIY9Ky5x6ohdvKQ3X37HWuLydbX/aAdxgOEWPdgMElcTw1+mPW
	 tvZoTn945dfreto1plUc5Ux0kyr/LHchi6zFYGRCD8VOIXJBcPy3SMgKIT3yu9OwDOVVH
	 XlpuTcPqWvjVc69rIj+9x1NrT5bg/o1jmXrAkvkjX2VwIimioXJIiW0YjFKxNxHmhgPnc
	 Zrq+V5IYEFxvdj5k0fTRhe82aZ5lFRyKddbGNGly1VNkxZa9P5O8GddxmV6ZvtqlWdZSO
	 QsemHXsYCO9MIIgjLSavn6fUkplVIVB6txvmNz4qGpjtyxz1vWszRq+MwgkOS4Ka6Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxXSYdtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96605606A32A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxXSYdtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9724B1F000D9;
	Sun, 27 Dec 2026 07:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357515;
	bh=qEKatGaJkpN34p1bPTrirG4bFOvLCjIYwP/z3owHl3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SxXSYdtCPMc8OXA1qBpMXlTxrViQ0i0td16UyZ4dS3yM5426rBdBMsi3ps0+NMIK7
	 Le5UG4I6OV0CMU5bnqoh4umoJ64/oFqAtB+3Mm4smnKhuP4D7ThzV9Mfq9bzx/7KXg
	 o2TRdRQ9NWnoppjj/Glcj80tGVi6vKvlPi9VefuulvVK/Yg6ZHHwsHdQHBuxPR4jV4
	 0ZXkNaKjA4DRpxgbtOFDePD42CzTRogfRyF5YVO8+bXkFGxCq6ecbTUTf5vJQ+KAG0
	 dgeEvyOclwFKVxZMeE+J03ppzoyIBqvjhkGRrKj5of0QGd1qOEh1sUTraSi+gQLK0o
	 j4Z8prnk3BD7Q==
Subject:
 Re: [PATCH net v2 1/2] openvswitch: reject over-limit IPv6 header chains
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: aconole@ovn.org, echaudro@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, pabeni@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, willemb@google.com,
 horms@kernel.org
Date: Sun, 27 Dec 2026 07:45:14 +0000
Message-ID: <179835751417.179043.8249223232646009811@kernel.org>
In-Reply-To: <20261223070240.727886-1-shawnq1@163.com>
References: <20261223070240.727886-1-shawnq1@163.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new -E2BIG is discarded in the conntrack reassembly path, so
  an over-limit packet can still reach flow lookup and upcalls with a…
- [High] IPv6 packets with more than 12 extension headers used to get a
  successful key extraction and were handled by the flow table.
- [Medium] The commit message describes a bug that the baseline does not
  have.
- [Medium] get_ipv6_ext_hdrs() in net/openvswitch/flow.c can report an
  excessive header count for a packet that has only 12 extension…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but OFPIEH12_ESP
  can never be set.

--

openvswitch: reject over-limit IPv6 header chains

This commit adds an extension-header count to get_ipv6_ext_hdrs() and makes
it report when a chain exceeds IP6_MAX_EXT_HDRS_CNT. parse_ipv6hdr() then
returns -E2BIG, with the aim of rejecting the packet before a flow lookup or
upcall uses an incomplete key.

> The OVS IPv6 extension-header walk can stop at the parser limit and leave
> a partial ipv6.exthdrs flow-key field. Flow matching and upcalls can then
> use a key that omits a later extension header.

[ ... ]

> A code review found the OVS walk did not stop with the core IPv6 parser. The
> KUnit regression in the next patch checks the exact limit and the first
> excess header.
>
> Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")

[Severity: Medium]
Is the first paragraph an accurate description of the code before this patch?

In the baseline, get_ipv6_ext_hdrs() in net/openvswitch/flow.c has no counter
and no limit. It walks the whole chain and records every header it can read,
so a chain of 13 or more headers gives a complete ipv6.exthdrs value.

The commit in the Fixes: tag added the limit to ipv6_find_hdr() and other core
helpers, but did not touch net/openvswitch. For an over-limit chain, only the
later ipv6_find_hdr() call in parse_ipv6hdr() fails, after exthdrs has already
been filled in:

	if (unlikely(nexthdr < 0))
		return -EPROTO;

The limit-induced partial value seems to first appear with the check added by
this patch. The third paragraph also says the OVS walk did not stop, which
conflicts with the first.

Could the message be rewritten around the unbounded per-packet header walk and
the mismatch with ipv6_find_hdr()?

> diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
> index 5fbeb0cca9dce..e8d8c8d7cbf8f 100644
> --- a/net/openvswitch/flow.c
> +++ b/net/openvswitch/flow.c
> @@ -264,24 +264,31 @@ static bool icmphdr_ok(struct sk_buff *skb)

[ ... ]

>  	while (ipv6_ext_hdr(next_type)) {
>  		struct ipv6_opt_hdr _hdr, *hp;
>  
> +		if (next_type != IPPROTO_NONE &&
> +		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> +			return true;
> +

[Severity: Medium]
Can this check in get_ipv6_ext_hdrs() report too many headers for a packet
that has only 12 extension headers, the last of them truncated?

The walk reads only the 2-byte ipv6_opt_hdr prefix and advances by the
declared length, without checking that the header fits in the skb:

	hp = skb_header_pointer(skb, start, sizeof(_hdr), &_hdr);
	if (!hp)
		break;
	if (next_type == IPPROTO_AH)
		start += ipv6_authlen(hp);
	else
		start += ipv6_optlen(hp);
	next_type = hp->nexthdr;

If the 12th header has a readable prefix, declares a length past the end of
the packet and names another extension header as next, the loop starts a 13th
iteration. The count check then returns true before skb_header_pointer() can
fail on the out-of-range offset.

ipv6_find_hdr() in net/ipv6/exthdrs_core.c checks the full length of the 12th
header before advancing:

	if (skb->len - start < hdrlen)
		return -EBADMSG;

Before this patch, parse_ipv6hdr() turned that error into -EPROTO, which
key_extract_l3l4() treats as non-fatal. The missing length check is older than
this patch, but doesn't the same packet now fail extraction with -E2BIG?

>  		switch (next_type) {
>  		case IPPROTO_NONE:
>  			*ext_hdrs |= OFPIEH12_NONEXT;
>  			/* stop parsing */
> -			return;
> +			return false;
>  
>  		case IPPROTO_ESP:
>  			if (*ext_hdrs & OFPIEH12_ESP)

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
this IPPROTO_ESP case in get_ipv6_ext_hdrs() ever be reached?

The loop only runs while ipv6_ext_hdr(next_type) is true, and that helper in
net/ipv6/exthdrs_core.c does not include NEXTHDR_ESP:

	return   (nexthdr == NEXTHDR_HOP)	||
		 (nexthdr == NEXTHDR_ROUTING)	||
		 (nexthdr == NEXTHDR_FRAGMENT)	||
		 (nexthdr == NEXTHDR_AUTH)	||
		 (nexthdr == NEXTHDR_NONE)	||
		 (nexthdr == NEXTHDR_DEST);

When the next header is ESP, the loop ends before the switch and OFPIEH12_ESP
is never set. net/openvswitch/flow.h documents that flag as "Encrypted Sec
Payload header present", so would a flow matching on the ESP bit of
OVS_KEY_ATTR_IPV6_EXTHDRS never match an ESP packet?

[ ... ]

> @@ -409,7 +418,8 @@ static int parse_ipv6hdr(struct sk_buff *skb, struct sw_flow_key *key)
>  
>  	nh = ipv6_hdr(skb);
>  
> -	get_ipv6_ext_hdrs(skb, nh, &key->ipv6.exthdrs);
> +	if (get_ipv6_ext_hdrs(skb, nh, &key->ipv6.exthdrs))
> +		return -E2BIG;

[Severity: High]
Is this -E2BIG lost in the conntrack reassembly path?

ovs_ct_handle_fragments() in net/openvswitch/conntrack.c ignores the return
value of ovs_flow_key_update_l3l4() and reports success:

	ovs_flow_key_update_l3l4(skb, key);
	key->ip.frag = OVS_FRAG_TYPE_NONE;
	*OVS_CB(skb) = ovs_cb;

	return 0;

An IPv6 datagram can exceed the limit only after reassembly. For example:

  fragment 1: IPv6 | Fragment (offset 0, MF) | 8 x destination options
  fragment 2: IPv6 | Fragment (last) | 4 x destination options | routing | TCP

Each fragment passes key extraction on its own. After nf_ct_frag6_gather() the
skb has 13 extension headers, and parse_ipv6hdr() returns here with only the
first 12 recorded in key->ipv6.exthdrs. In this example OFPIEH12_ROUTER is
missing, and ip.proto, tos, ttl and label are not refreshed.

The key is not marked invalid, and nf_conntrack_in() accepts the packet as
invalid-state traffic instead of dropping it. With a flow that does ct() and
then recirculates:

  ovs_ct_execute()
    ovs_ct_handle_fragments()       <- error discarded, returns 0
  execute_recirc()                  <- key looks valid, not re-extracted
    clone_execute()
      ovs_dp_process_packet()       <- lookup or upcall with partial key

Before this patch the walk recorded the complete exthdrs flags on this path,
so is the partial value here a regression from the new early return?

Should ovs_ct_handle_fragments() check the error, and free the skb before
returning it? ovs_ct_execute() returns directly on that error and expects the
skb to have been freed already.

[Severity: High]
Does returning -E2BIG from parse_ipv6hdr() also cause a forwarding regression
for packets with more than 12 extension headers?

Previously ipv6_find_hdr() failed on these packets and parse_ipv6hdr()
returned -EPROTO, which key_extract_l3l4() in net/openvswitch/flow.c converts
to success. There is no case for -E2BIG, so it becomes a hard error:

	case -EPROTO:
		skb->transport_header = skb->network_header;
		error = 0;
		break;
	default:
		error = nh_len;

ovs_vport_receive() then frees the packet with a plain kfree_skb(), with no
flow lookup and no upcall. A bridge flow that never matches on L3 fields can
no longer forward it. ovs_packet_cmd_execute() also now fails with E2BIG for
packets it used to accept.

This appears to conflict with "Handling malformed packets" in
Documentation/networking/openvswitch.rst:

    Don't drop packets in the kernel for malformed protocol headers, bad
    checksums, etc.  This would prevent userspace from implementing a
    simple Ethernet switch that forwards every packet.

    Instead, in such a case, include an attribute with "empty" content.

Could the over-limit case produce a well-defined key through the existing
-EPROTO handling instead? If the drop is intended, could the commit message
and the document explain the exception, including that these packets were
forwarded before and that userspace can now see E2BIG?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223070217.727849-1-shawnq1%40163.com
