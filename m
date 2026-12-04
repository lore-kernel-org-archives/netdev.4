Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382275;
	b=HZn9Sb2Upk6nGaMUZYmNA3Ilxo+HIPHHcRLyhHLM+LsInudrrTqvaXmtku6a329fpFGF
	 jJoc3T1XC3I8CS7ze6RDV+TeR9TwM/sdFQrQyLnUv6lMWpZeOTElmwtQSx087l/f+Qmpz
	 PgQRXsixeCQcEM8OStgWbInshaLgrojrCMrUhxeEpSTmjcGobuE0BFw5pDBHmjWDOLnUu
	 w1pdApGKmJQaKPuhrEcS7QvcslMzUvJwdrWr4Adckyt1oJDWQsiZRowc6PTcQdFavYbeJ
	 4WFZQFufg09gAjr9pIh+AEJJZp0fFJ9FO8j5X0s17cigLqEbyuskg8Ll7TLUnn7+5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382275;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WoCGAX0HaAWsuWksQ9blNy6RGug/fREPmVFITg9/67k=;
	b=iIgFnNPif/61sc1OiEEwJlb0baCnkTKCTXsl6yDD5AN+DSm+kLKvT9Pa7F8rIh0l1bhT
	 SSZoZeZ4fW2JfIfYSrpYW6qSE5/q8FN9VFhNAGgt7x1X8Ps0Dhbvetkizip1SpDW7oDuj
	 vL4isnM6T+etc0HFW7LVx47ay1ULwF1efMr97g5enhSbb6eAWppIRjffmcmMnXIHZSOrk
	 eKzTAVdOBhe7uGPTJ8GgBCQ+eLoFm4dXWIObKEe7+eTHAGQRr5CawJGujI+3O0LMsUsY5
	 X0j3KBhC9g3QE2m/pHPchIKwyuDoJlr4NRDPVrSpjVEACLOBsEoHSxpLnwMXnQF8n2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh8B5HME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268CC606A336
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 11:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh8B5HME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FFAE1F000C2;
	Fri,  4 Dec 2026 11:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382275;
	bh=WoCGAX0HaAWsuWksQ9blNy6RGug/fREPmVFITg9/67k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oh8B5HMEfiJdBa8v0ZR3CP9xHg4JsZTPs+MlsA3/Am0IBHYT3n/9B9hdnVWr0VNAG
	 ElCT9vdMfTYV5oZwVmdHyRhHlHrOWlkV6ngAZCBLbHo37CfkNBSjz1Z6oNCzEOXJ1o
	 ffyc/T1GGviISd+7j98Wh0qJWtdJTsHIXg4rMDH6qB1afJ2qiVQ+yCtKdCtTRyvHEi
	 TuoJffdbsXNwl2IHTwabm+lPQB7Vp7vCmKguFjzDCzSug0AQsf8CcTFNO/tWurRKmS
	 A6yhl1WKBbvrxGwrXV2KfapKKKpp4l6FyVAx1QmrVtiu069TXmLUEMiYAYjPvYWqVp
	 Tt+uEYd3wwlew==
Subject: Re: [PATCH net] net: mpls: clear inner_protocol when mpls_forward()
 pops the last label
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 littleddfu@gmail.com, aconole@redhat.com, echaudro@redhat.com,
 i.maximets@ovn.org, jbenc@redhat.com, jiapenglin@tencent.com,
 netdev@vger.kernel.org
Date: Fri, 04 Dec 2026 11:04:33 +0000
Message-ID: <179638227378.3146.17732161383387547386@kernel.org>
In-Reply-To: <179607412883.627473.3063198838105400446@gmail.com>
References: <179607412883.627473.3063198838105400446@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes only one source of the stale state, not the
  place where it is trusted, so the prepare_frag() overflow described in…

--

net: mpls: clear inner_protocol when mpls_forward() pops the last label

This patch clears skb->inner_protocol in mpls_egress() once the last MPLS
label has been popped by mpls_forward() and the packet is IPv4 or IPv6
again. skb_mpls_pop() already does the same. The goal is to stop a later
OVS push_mpls from reusing a stale inner_network_header, which leads to a
huge memcpy() in prepare_frag().

> diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
> index ad4ad6f2001ab..e2e5da8d757b8 100644
> --- a/net/mpls/af_mpls.c
> +++ b/net/mpls/af_mpls.c
> @@ -361,6 +361,9 @@ static bool mpls_egress(struct net *net, struct mpls_route *rt,
>  		break;
>  	}
>  
> +	if (success)
> +		skb->inner_protocol = 0;
> +

[Severity: High]
This closes the mpls_forward() source. Can the prepare_frag() overflow
still be reached from other paths that leave a stale inner_protocol and
inner_network_header behind?

skb_mpls_push() trusts the recorded state. It does not check that the
packet is MPLS or that the recorded offset is still valid:

net/core/skbuff.c:skb_mpls_push() {
    ...
	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}
    ...
}

ovs_fragment() then installs that offset, and its only check is a signed
upper bound:

net/openvswitch/actions.c:ovs_fragment() {
    ...
	if (eth_p_mpls(skb->protocol)) {
		orig_network_offset = skb_network_offset(skb);
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {
    ...
}

A negative offset passes that check and becomes the memcpy() length in
prepare_frag():

	unsigned int hlen = skb_network_offset(skb);
	...
	memcpy(&data->l2_data, skb->data, hlen);

IP tunnels such as ipip seem to leave the same stale state without any
MPLS forwarding. Take two nested ipip tunnels and a packet that is neither
GSO nor CHECKSUM_PARTIAL (for example ICMP fragments):

ipip_tunnel_xmit()
  iptunnel_handle_offloads()
    skb_reset_inner_headers()     <- encapsulation was 0
    skb->encapsulation = 0;       <- not GSO, not CHECKSUM_PARTIAL
  skb_set_inner_ipproto()         <- shares a union with inner_protocol

The second ipip xmit also sees encapsulation == 0. It resets
inner_network_header to the middle IP header.

On receive, ipip_tunnel_rcv() runs twice, through
__iptunnel_pull_header() and ip_tunnel_rcv(). skb_scrub_packet(),
iptunnel_pull_offloads() and ip_tunnel_rcv() never clear inner_protocol
or inner_network_header. The recorded inner header now points at the
stripped middle header, 20 bytes before the real IP header.

Suppose the packet is then forwarded out a veth into an OVS port.
__dev_forward_skb2() does not clear these fields. OVS ct() reassembles
the fragments, and skb_morph() copies the fields over.

A push_mpls action then calls skb_mpls_push() with encapsulation == 0 and
a non-zero inner_protocol, so the stale offset is kept. On output,
skb_network_offset() in ovs_fragment() would be -6, and prepare_frag()
would copy 0xFFFFFFFA bytes.

This path comes from reading the code and has not been reproduced. Every
step needs only CAP_NET_ADMIN in a user namespace, the same setup the
commit message describes.

This would be the third point fix for the same sink. The first was
78a86d75a70e for skb_mpls_pop(), and the second is Lin Jiapeng's patch for
the OVS PUSH_MPLS/POP_MPLS path.

Would a check at the point of use be more robust? For example,
skb_mpls_push() could reuse the recorded inner header only when
eth_p_mpls(skb->protocol) is already true. ovs_fragment() could also
reject skb_network_offset(skb) < 0.

>  	return success;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179607412883.627473.3063198838105400446%40gmail.com
