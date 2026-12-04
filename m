Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425108;
	b=ofmqnN5YgozZbrlZFrOPrksRZwuSQALvVvYUVQPCs1wzNNDdZl0cFZAWdEAe6+ghjbEd
	 qY1995SgN1mLgVkURcpIr/aYDZdOmGSHqkSNc6NjPjvAh6Icz+uu5aIYzYvWxZrTkBoNS
	 TUeCMt9MNzSopRPtPQKNOaZF+qxHfv2yn2rZzLO6rBea6JCR6UidcA2Yq95t95TLU8yMk
	 4DuLNC9j+Q3PF6GJ83GZkyZH/tIUlnNzf5Bf8BzASTMNUWqj46V7ElbmIxAZjZYMh9/8p
	 Rg3Cs+Y8iPcuT+Eh2HzsmCTdFvqZqDjqHwYCrjB/8xRuCvtAjN8RdFbKYGIlCePKkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425108;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bdo0Z1POy939kKTX/kOhHTIw/30nCNfHBG0xwhA8EAw=;
	b=d4r8BKtelw5XJ1CjreEmPB1vnsfR+ztlzeUKe6cBP5ae3rlxju+r7HLkBvBNdvY0wLrO
	 lGto9qhAtZe/84FGTczVgHOkwGk5D5Zeo0L56BojbfIxqjd+ivBQ7l/uTQgpf6KlrO/PF
	 pHfelQKnxvn8sKgab1mm+YVcs0CftaXY8Wzdg8BYiXjbOrsbiPXRWdyYt3SPDBPU45XEj
	 +7LSGs7PZ+MpfIcR+tC+GD7Px2UDgWWLLN2fb4KrWtV6hh2DBBHOb3DQ79RWzY8xV06rd
	 i9a5m7+oyaZPUNuLXpJdEhBpqadIRV50v02KJQgcTaZbv6vNE2WJ3WtXNmqivRkGUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=adF6dKy8;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pk3HhMe3;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E611B606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E611B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=adF6dKy8;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pk3HhMe3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1796425107; bh=bdo0Z1POy939kKTX/kOhHTIw/30nCNfHBG0xwhA8EAw=;
 b=adF6dKy8xYnDWUvHBJXG4D+AbBtgIGeDrge5E4g6oKz+0ovF083R70aMzLAATw//1Ohf0Lw0e
 Vqnwu+vaPQFuW0j4kPaVVlrZIO4SMXI1bAOrEH4Vr1a453Qq5gjPYEmPWj4X/hNb07HQE3TdDHA
 J4xEGJDzLEkxhAZZlcjXWUY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796425107; bh=bdo0Z1POy939kKTX/kOhHTIw/30nCNfHBG0xwhA8EAw=;
 b=pk3HhMe3FozTZVBzBg07TIavDvjRQhGeF4aP7oZzSoA9afBzCPKovG/n+vAl/CMG0pDB+WJuu
 5qy5+8o3mPoGfCHzkbeX+nvtgfvaEZxeR5Qf3nmBSkAO24T7CbLvooBD4DKxgiQyelK7G9S8Iiu
 S3TNGPAxKZJbz87nIILth7Y=
CFBL-Feedback-ID: 6b13458a760d62debcb31bfc:a83dc4db7e906522c69c484b4afc9993
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b13458a760d62debcb31bfc
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org>
Date: Fri, 4 Dec 2026 23:58:13 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: mpls: clear inner_protocol when mpls_forward()
 pops the last label
To: netdev-bot+sashiko@kernel.org, kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 littleddfu@gmail.com, aconole@redhat.com, echaudro@redhat.com,
 i.maximets@ovn.org, jbenc@redhat.com, jiapenglin@tencent.com,
 netdev@vger.kernel.org
References: <179607412883.627473.3063198838105400446@gmail.com>
 <179638227378.3146.17732161383387547386@kernel.org>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <179638227378.3146.17732161383387547386@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/4/26 12:04 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch fixes only one source of the stale state, not the
>   place where it is trusted, so the prepare_frag() overflow described in…
> 
> --
> 
> net: mpls: clear inner_protocol when mpls_forward() pops the last label
> 
> This patch clears skb->inner_protocol in mpls_egress() once the last MPLS
> label has been popped by mpls_forward() and the packet is IPv4 or IPv6
> again. skb_mpls_pop() already does the same. The goal is to stop a later
> OVS push_mpls from reusing a stale inner_network_header, which leads to a
> huge memcpy() in prepare_frag().
> 
>> diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
>> index ad4ad6f2001ab..e2e5da8d757b8 100644
>> --- a/net/mpls/af_mpls.c
>> +++ b/net/mpls/af_mpls.c
>> @@ -361,6 +361,9 @@ static bool mpls_egress(struct net *net, struct mpls_route *rt,
>>  		break;
>>  	}
>>  
>> +	if (success)
>> +		skb->inner_protocol = 0;
>> +
> 
> [Severity: High]
> This closes the mpls_forward() source. Can the prepare_frag() overflow
> still be reached from other paths that leave a stale inner_protocol and
> inner_network_header behind?
> 
> skb_mpls_push() trusts the recorded state. It does not check that the
> packet is MPLS or that the recorded offset is still valid:
> 
> net/core/skbuff.c:skb_mpls_push() {
>     ...
> 	if (!skb->inner_protocol) {
> 		skb_set_inner_network_header(skb, skb_network_offset(skb));
> 		skb_set_inner_protocol(skb, skb->protocol);
> 	}
>     ...
> }
> 
> ovs_fragment() then installs that offset, and its only check is a signed
> upper bound:
> 
> net/openvswitch/actions.c:ovs_fragment() {
>     ...
> 	if (eth_p_mpls(skb->protocol)) {
> 		orig_network_offset = skb_network_offset(skb);
> 		skb->network_header = skb->inner_network_header;
> 	}
> 
> 	if (skb_network_offset(skb) > MAX_L2_LEN) {
>     ...
> }
> 
> A negative offset passes that check and becomes the memcpy() length in
> prepare_frag():
> 
> 	unsigned int hlen = skb_network_offset(skb);
> 	...
> 	memcpy(&data->l2_data, skb->data, hlen);
> 
> IP tunnels such as ipip seem to leave the same stale state without any
> MPLS forwarding. Take two nested ipip tunnels and a packet that is neither
> GSO nor CHECKSUM_PARTIAL (for example ICMP fragments):
> 
> ipip_tunnel_xmit()
>   iptunnel_handle_offloads()
>     skb_reset_inner_headers()     <- encapsulation was 0
>     skb->encapsulation = 0;       <- not GSO, not CHECKSUM_PARTIAL
>   skb_set_inner_ipproto()         <- shares a union with inner_protocol
> 
> The second ipip xmit also sees encapsulation == 0. It resets
> inner_network_header to the middle IP header.
> 
> On receive, ipip_tunnel_rcv() runs twice, through
> __iptunnel_pull_header() and ip_tunnel_rcv(). skb_scrub_packet(),
> iptunnel_pull_offloads() and ip_tunnel_rcv() never clear inner_protocol
> or inner_network_header. The recorded inner header now points at the
> stripped middle header, 20 bytes before the real IP header.
> 
> Suppose the packet is then forwarded out a veth into an OVS port.
> __dev_forward_skb2() does not clear these fields. OVS ct() reassembles
> the fragments, and skb_morph() copies the fields over.
> 
> A push_mpls action then calls skb_mpls_push() with encapsulation == 0 and
> a non-zero inner_protocol, so the stale offset is kept. On output,
> skb_network_offset() in ovs_fragment() would be -6, and prepare_frag()
> would copy 0xFFFFFFFA bytes.
> 
> This path comes from reading the code and has not been reproduced. Every
> step needs only CAP_NET_ADMIN in a user namespace, the same setup the
> commit message describes.
> 
> This would be the third point fix for the same sink. The first was
> 78a86d75a70e for skb_mpls_pop(), and the second is Lin Jiapeng's patch for
> the OVS PUSH_MPLS/POP_MPLS path.
> 
> Would a check at the point of use be more robust? For example,
> skb_mpls_push() could reuse the recorded inner header only when
> eth_p_mpls(skb->protocol) is already true. ovs_fragment() could also
> reject skb_network_offset(skb) < 0.
LLMs keep suggesting to handle negative offsets at the point of use, but
we have a large number of places that rely on the skb_network_offset()
returning a sane value.  I don't think its a good solution to check in
every one of them.  Also, it can be wrong even if it is positive.  We
should be able to trust that offset and so the code that breaks it should
make sure to not do that.

Best regards, Ilya Maximets.
