Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996305;
	b=Dr3j9YLBcFa2GCtY8+eqWHHdBI7KCwf1vDYZJ8/0tjQRA48LlchEXwqycfuQzWrTxX8Q
	 bMZzAJkoFLzBGvUIDHw2aSwSC54PfyKaFuPzEfHocat0wntulXyxz639mSWIWj3+y1TFD
	 ua4JaL7woWyprC+/l0kYxZA+0DGu+U1N9aBbIl9YuWxrkZOs58Fcy7puVpQ1FNO8vu/wB
	 QTo/ftsy9Xti80I551D9Zx2sj2SeEGhK38doo9IHZoXngGePGhEjqRkMNHHv9BvDxPt69
	 DI7fj48wtmzENLn1VpmoV6LNX763EnMarkDCya+ua7O/PuZ5ymVk0LaTY0Z552j2GIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996305;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B3r5NQP+IdQHvWgLeUK/VQtVNNpNlr422P9C7pIxIG4=;
	b=NrHvJ4Lz7cD4amjs/uaW2i9+9oHC4E4WyLOvrIvQ9H6WHkGIsmLejKtXcdIdwGTlKnNB
	 vVMtv7Ftm6ZnsU06/XDE8cyuppgcwikiMYsD2PhjLQ33Ah4ad4s2JX7JKifGylaQu4HXc
	 Vr51DenfQ9JLcX7nZ1M1LqNzZ49tpprtrOwcnYc7o+vdq5NpHpySe66xpcoR9n8rIOE3z
	 36RNGML4xlSAuthdL4tolawJvWJ2VxRcRv2dAKPembQ7abICyvkZ8FZZ8NoHn9UVVGuIk
	 tZZuRwWihO6f96c7rtnQldlmZKs6+OAsKUqUiMtDKT5tWoe7TrxS/yRbmhkK8JHxHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=o+ARKEjh;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=begjiqLZ;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C645606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C645606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=o+ARKEjh;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=begjiqLZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1796996304; bh=B3r5NQP+IdQHvWgLeUK/VQtVNNpNlr422P9C7pIxIG4=;
 b=o+ARKEjhb+rViFP0IbqQx7Hbv9m6S4hcuYl9nWqHdZvdWf14X7DtZJ4CcXQ0F+UuqW7Q9a5XI
 +/F6nLtM7qnK8Vxv5jsBkDkkhAlOG9lqSrwX5mUF1t/qafRtWbftCyQ3EptKXnmSwooF7EC9d3q
 mkNKVWRtVWNSJpDcj5YyUI0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796996304; bh=B3r5NQP+IdQHvWgLeUK/VQtVNNpNlr422P9C7pIxIG4=;
 b=begjiqLZURckniDnDCw+CV5fe+03WJN+iBt9uPw6oCu2Ln82Gyv721IRWziS8/u02h8D85aoK
 hd3YWFBpGtcelGtfFWdGaiUANs6y2ayv+HcgA5ul1hDzqN6SCBf8S5YQXIaZRLDBxVkY2ANGBHy
 s1WPjvGLkEcx1GawpV7N2l8=
CFBL-Feedback-ID: 6b1bfcce8ab6e2f36fc57ce7:2d1d42dd3149826142eb7efab747d677
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1bfcce8ab6e2f36fc57ce7
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.51
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <dd35cd1e-731a-4305-93df-7f91ed280532@ovn.org>
Date: Fri, 11 Dec 2026 14:38:17 +0100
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
Subject: Re: [PATCH net] ip_tunnel: clear inner_protocol on decapsulation
To: Jiri Benc <jbenc@redhat.com>, Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
 Edward Cree <ecree@solarflare.com>, Edward Cree <ecree.xilinx@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>, netdev@vger.kernel.org
References: <179643988093.2222342.18243841781566981638@gmail.com>
 <179680550482.3148.3977482052125443948@kernel.org>
 <179691125356.2317279.2129787103248758828@gmail.com>
 <20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 1:58 PM, Jiri Benc wrote:
> On Thu, 10 Dec 2026 23:00:53 +0900, Kyuwon Cho wrote:
>> Right. ipv6_srh_rcv(), ipv6_rpl_srh_rcv(), the BPF End.DT6 action and
>> the bpf_skb_adjust_room() decap all leave inner_protocol behind, and so
>> does xfrm. Clearing it at every decap site does not scale; the next
>> decap path would bring the bug back.
> 
> Why it wouldn't scale? If the contract is keep inner_protocol
> reflecting the current skb state, it obviously means that on decap, you
> have to adjust it.
> 
> That said, I can't really say what the contract is. The problem is lack
> of clear documentation about what the inner fields mean and how and
> when they're supposed to be updated. From what I see, the problem looks
> deeper; such rules are not only undocumented, they don't exist. We need
> to design the rules and adjust the code; until we do that, we're just
> piling band-aids.

It feels like we need a generic skb helper that would clear all the fields
that are no longer meaningful after decap.  Something similar to
skb_carve_reset_headers() with a reduced scope, e.g. skb_clear_encap().
And then make all tunnels alike call it instead of manually clearing the
skb->encapsulation.  This would protect us from re-introducing the problem
for new encapsulation modules, as their implementation would use the same
helper if the authors follow the existing code as an example.

> 
>> Given the above, I'd drop this patch and fix it where the MPLS inner
>> record is written instead:
>>
>> --- a/net/core/skbuff.c
>> +++ b/net/core/skbuff.c
>> @@ -6800,7 +6800,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
>> -	if (!skb->inner_protocol) {
>> +	if (!skb->inner_protocol || !eth_p_mpls(skb->protocol)) {
>>  		skb_set_inner_network_header(skb, skb_network_offset(skb));
>>  		skb_set_inner_protocol(skb, skb->protocol);
>>  	}
>>
>> Since cbe7e76d94f5 ("openvswitch: Fix GSO with multiple MPLS label."),
>> inner_protocol != 0 has served as a proxy for "a label is already
>> pushed", so that a second push keeps the first push's record. Every
>> stale source so far (mpls_forward(), nested IPIP, and the SRv6, RPL,
>> BPF and xfrm decap paths above) reaches skb_mpls_push() with a non-MPLS
>> skb->protocol and a leftover inner_protocol, and each one breaks that
>> proxy. skb_mpls_push() already refuses encapsulated skbs, so with a
>> non-MPLS protocol there is no label stack whose record could be worth
>> keeping. A received MPLS packet with inner_protocol == 0 behaves as
>> today, and the excess POP_MPLS case, where skb->protocol stays MPLS, is
>> what Lin's v2 handles. With only this line on net, the nested IPIP
>> reproducer no longer triggers.
>>
>> Ilya, Jiri: you both preferred fixing the code that leaves the bad
>> offset behind over guarding where it is used. Is this acceptable to
>> you? I see it as the producer of the MPLS inner record deciding whether
>> a record already exists, rather than a check at a point of use: it
>> writes the right offset regardless of what an earlier layer left, and
>> outside skb->encapsulation only MPLS reads these fields. If you would
>> rather keep the fixes at each decap site, I'll do that instead.
> 
> Your proposal looks reasonable to me. I'm afraid we'll still get more of
> these nevertheless; without clear rules, we don't really have the full
> picture of how the different tunnels interact with each other.
I'd still prefer fixing all the decap sites, e.g. in a way I mentioned
above, if possible.  Otherwise, we're just hiding the problem and making
the issue harder to spot.  And new encap modules will keep follow the
bad patterns and leave nonsensical fields in the skb.

Best regards, Ilya Maximets.
