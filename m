Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625112;
	b=ojihkTZOPaRRVAd7jPbvOerXoQ66WyQyAarz8pwP1mC3Ti63dorp7pfircqadE3xWy1l
	 P/mdyBHyiwIGVCmi1bSwfs23WnkXeEqYWISSl+3EtzJyI2wpyJGsR1EZfvGFqngNtBB4X
	 PvWVOMFWxn17g83s8RyhxzoDxD+aR+yjSvR+Hdnv1GF/4+wnd1+ixVMR6CYXxAnyDWZR0
	 i5tCJ57wMfgjjnUQs11LyxCLC7WjH+GVEce1Mlyw4tCBzlyzmBsHa8/mfDOpPh3IdhZgs
	 8y2vo4b8WsaofHOhvGGeY23tcHtw1y/B4MjebqqjLq8Wg6yp6aFpRwIHpvf6wz3cQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625112;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QkasVhMzHq3vMwWVgOZ6CDJNEQhgLRJm+AZQsUfvMdI=;
	b=GnNn/KlZjQnSgZkuPmeiYlFMhQd55U+1wsUVUVkI6/nIOY8bYltYc4LsJYyUncsTMjJc
	 KQwVoAb5xLVl/6HkcY7RQ1ob8TBMx+6q5S8XeW9A0E1xbpUQjotGqrhsbZfpWmtqIG56r
	 3a4+L72ICenRI6DW0zPghjJMXZr0ObHXQKsjNde1okER2xEoCnKrzR+t+OndHQcBoHwTN
	 ZLPEW5xqmWRXpqlDxMa7WNWK6VMLbBIwQ+tiEqMU+TDgjff83RAAN15lSfCnEK9R6JqSP
	 v2wZURLYfjPiiJ/+6ssC7JJPEtOzy+7jlf37IQMPaj5Bl2qqAn5UKxrahPG1+yg10TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b="dvM+O5/v";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="Ei0o34B/";
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25C3606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=dvM+O5/v;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=Ei0o34B/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1797625110; bh=QkasVhMzHq3vMwWVgOZ6CDJNEQhgLRJm+AZQsUfvMdI=;
 b=dvM+O5/v7XM5tPmPat3vdba/ysdkqxK83IejJ3funZ03ajx0hzwxbpFHK365ZxaV2J+xe+yg5
 ZxzhjB/mjurdN3wjBNkgBmQk9DvYiZv378RnMJ/l/4r85y4NISLIdzqn/uNVlsNARNdwD1R+R3/
 WUqH4l50PYzPI9NYGwuEIwM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1797625110; bh=QkasVhMzHq3vMwWVgOZ6CDJNEQhgLRJm+AZQsUfvMdI=;
 b=Ei0o34B/PIW+9uQTUt04e1Xi8ZmmlK+bicHhH3TjyFSOr0cqYjTDvUUaZTLki5DbYfpH0dMF7
 3Rm5SHFpx7HLTbeyxTtfqW5k04c9kFk/BfQK3MqlP2DlmPveaCnPuNq07pwxwz+nZt9sSHhSDXr
 rWSojHrvUk0v8s+6sx/zvyU=
CFBL-Feedback-ID: 6b25950f19ad0ce117c688b6:36e3db9dc5b4658134af29141e178046
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b25950f19ad0ce117c688b6
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <80ec6460-95e4-4d7d-8e85-c955089383c5@ovn.org>
Date: Fri, 18 Dec 2026 21:18:14 +0100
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
Subject: Re: [PATCH net v2 3/3] net: openvswitch: conntrack: fix skb geometry
 after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Aaron Conole <aconole@ovn.org>,
 Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org, dev@openvswitch.org,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Paul Blakey <paulb@mellanox.com>, Yossi Kuperman <yossiku@mellanox.com>,
 Zero Day Initiative <zdi-disclosures@trendmicro.com>,
 Aaron Conole <aconole@redhat.com>, Eelco Chaudron <echaudro@redhat.com>
References: <20261218102225.148646-1-z2ad0nam@gmail.com>
 <20261218102225.148646-4-z2ad0nam@gmail.com>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <20261218102225.148646-4-z2ad0nam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 11:22 AM, Sanghyun Park wrote:
> ovs_ct_execute() pulls skb_network_offset() bytes, lets
> ovs_ct_handle_fragments() reassemble the datagram and pushes the saved
> offset back. Reassembly turns the skb into the head of the queue, so it
> comes back with the head, headroom and link-layer header of the first
> fragment. The defragmentation queue is keyed by
> IP_DEFRAG_CONNTRACK_IN + zone, which netfilter and act_ct use as well,
> so the first fragment does not even have to have passed through the
> datapath. If it came in on a device without a link-layer header, the
> datagram leaves the output port with headroom bytes where the Ethernet
> header should be.
> 
> Recompute the offset from the reassembled skb. If the reassembled skb
> has no link-layer header while the flow key says Ethernet, or the other
> way round, the packet no longer matches the key it is being processed
> with; drop it with a new drop reason, OVS_DROP_FRAG_MAC_PROTO_MISMATCH.
> 
> The change is based on a patch from Jamal. The adjustments to it and
> this changelog were written with the help of an AI coding assistant.
> I tested it in QEMU on a KASAN kernel: a first fragment queued by
> act_ct on a tun device and a last fragment sent into an OVS port is now
> dropped with the new reason instead of going out with a zeroed MAC
> header, and a datagram whose fragments both go through OVS is still
> reassembled and forwarded.
> 
> Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
> Cc: stable@vger.kernel.org
> Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
>  net/openvswitch/conntrack.c | 12 ++++++++++++
>  net/openvswitch/drop.h      |  1 +
>  2 files changed, 13 insertions(+)
> 
> diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
> index d3326edcab..6c8188f0d4 100644
> --- a/net/openvswitch/conntrack.c
> +++ b/net/openvswitch/conntrack.c
> @@ -1076,6 +1076,18 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
>  					      info->family, skb);
>  		if (err)
>  			return err;
> +
> +		/* Reassembly took the first fragment's geometry; the cached
> +		 * offset and the key's L2 protocol may no longer match.
> +		 */
> +		nh_ofs = skb_mac_header_was_set(skb) ?

This check should not be needed.  What is the path where it is not set?
skb_reset_mac_header() is the first thing key_extract() does and every
packet should be going through it.

> +			 skb->data - skb_mac_header(skb) : 0;
> +		if (!!nh_ofs !=
> +		    (ovs_key_mac_proto(key) == MAC_PROTO_ETHERNET)) {
> +			ovs_kfree_skb_reason(skb,
> +					     OVS_DROP_FRAG_MAC_PROTO_MISMATCH);
> +			return -EINVAL;
> +		}
>  	}
>  
>  	if (info->commit)
> diff --git a/net/openvswitch/drop.h b/net/openvswitch/drop.h
> index cedf9b7b57..b3ceace817 100644
> --- a/net/openvswitch/drop.h
> +++ b/net/openvswitch/drop.h
> @@ -20,6 +20,7 @@
>  	R(OVS_DROP_FRAG_INVALID_PROTO)		\
>  	R(OVS_DROP_CONNTRACK)			\
>  	R(OVS_DROP_IP_TTL)			\
> +	R(OVS_DROP_FRAG_MAC_PROTO_MISMATCH)	\
>  	/* deliberate comment for trailing \ */
>  
>  enum ovs_drop_reason {

