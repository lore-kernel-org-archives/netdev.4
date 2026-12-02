Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214029;
	b=u/neo12+wpsbXwRUZo4G/4MXcSuz6drWYRQCQLd3hdBgkztbTqhIbAlOVyg3y4L77rvh
	 yStXcHWzHOS01rGLo/X1LVQDIKVI5fd78tOpp2iG3VBvVx4y7lI4wuVYa+ZsAV7X2dbLg
	 KuKXxsvLU/kAynXi/IsbVxxJ9JjuOM5XeHDd3+zijz2reoek4UQ5yPSvTaLhLyeRdmkD2
	 1m6tnCKR1XJs3BM2IEJHFBldjCQNLYLUjvpaQ2WSkD9ZhhH48whuk8q5Zy05crl7S9hrQ
	 nneq4MOQtpgkUiK2MGvFHco8OHvNTYB8y6MQZIfq5c5m4vr3s5cp0EJAaoASwXCkxNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214029;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rRBYMS7GKUpiKyKnOB0v9YCsI9fl6CZTXelsgwa7eSI=;
	b=ePOsEf5KEXsM+XXXnM2cn3kBjjUfAsSYRw/K8CgeW20SQ496Uj/l9Y28xgstjWl8htSh
	 GPSy3e5W3mb5dlz6BVohmIgD/cBqBlqHBCgpN3XwgWYeWTBhoUypIEGta0X3Q1BF4Iw5S
	 83ah6zk4hnwXNt/9IIiVLUyyhN+8Amo0H/a1PT40gA9PF+eEGKLQ83O/1va8eH0jGgLRC
	 /UgggYOQ3GPhS/HE2pkQMNH5V6Tv+qsApa5730gGi2hV/RooewB30Rd1EilAxoctyHLgY
	 WoGOigOwardu7rB8HDAi4rpQNhF2e8yCPA/QuGzE5Scs4hSon3/EI6uOiEBTJhUAluw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b="sU3PF/6c";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=L6r4FhRc;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC957606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC957606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sU3PF/6c;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=L6r4FhRc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1796214022; bh=rRBYMS7GKUpiKyKnOB0v9YCsI9fl6CZTXelsgwa7eSI=;
 b=sU3PF/6cCllTNrhPvViTSRpPqhiOGL3+iM26NFBz6O2PWimfYAM1GgtNqpnwr3Czx1Ys30fvK
 NB9RvLmUh/K5xpIzSTnbfIiEtiF9OaoLskG8Q3m3ksYDDXGDe6339EsXe7/RtA2Ij4pJp3PO7o+
 xRJKyAstjwJKHojI7Wm5jWI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796214022; bh=rRBYMS7GKUpiKyKnOB0v9YCsI9fl6CZTXelsgwa7eSI=;
 b=L6r4FhRcY8zWnKJOs6XNhL8MyJLicPxxhK4WdAEspeHm0TMDjZR8KACCkr9Vru2lTfEirtpGz
 oxF3u1MBsIMCFkkfYe0dQShHGWZ8rZNUlYxUc5ss1Wt76uaPbVvWmAFKOaJTJkwSVqAmbcMXsEp
 iJIspmAVlHSTtQiaMgiLQxQ=
CFBL-Feedback-ID: 6b100cee4b2b29dda61d25ce:20cf02982f59d3a576d9a020fe5a63da
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b100cee4b2b29dda61d25ce
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.46
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <733aa51d-8cd9-4b08-9e6b-61146dbe843c@ovn.org>
Date: Wed, 2 Dec 2026 13:19:53 +0100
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
Subject: Re: [PATCH net v2] ipv4: validate header geometry before
 fragmentation
To: Lin Jiapeng <ljp1205831794@gmail.com>, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 netdev@vger.kernel.org
Cc: Lin Jiapeng <jiapenglin@tencent.com>,
 Paulos Yibelo <habte.yibelo@gmail.com>,
 TencentOS Corvus AI <corvus@tencent.com>
References: <20261202115307.47810-1-ljp1205831794@gmail.com>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <20261202115307.47810-1-ljp1205831794@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 12:51 PM, Lin Jiapeng wrote:
> From: Lin Jiapeng <jiapenglin@tencent.com>
> 
> Commit 6785011f8b16 ("ipv4: validate checksum_start before completing
> checksum") added a checksum-start check before skb_checksum_help(), but
> did not validate the IPv4 header it reads. TencentOS Corvus AI found an
> OVS fragmentation BUG with a PUSH_MPLS/TRUNC reproducer, and review of
> the first fix identified related checksum-order and network-offset cases.
> 
> That fix was incomplete. ip_do_fragment() completes CHECKSUM_PARTIAL
> before validating the fixed header or IHL, while its fragment helpers
> require skb->data to point to a complete linear IPv4 header. OVS
> prepare_frag() can also copy and pull more L2 bytes than remain after
> TRUNC. The resulting state->left underflow makes ip_frag_next() copy
> beyond the logical linear header and then hit BUG(). The enabled 
> detector configuration records the failing path:
>   kernel BUG at net/ipv4/ip_output.c:725
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ip_frag_next+0xa70/0xb10
>   Call Trace:
>    ip_do_fragment+0xdf0/0x1a30
>    do_output+0x33c/0x5c0
>    do_execute_actions+0x5d8e/0x76d0
>    ovs_packet_cmd_execute+0xd57/0x14b0
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Validate the network offset, fixed header and IHL before checksum
> completion, retain the validated header length, and reload iph after the
> checksum helper. In OVS, reject negative or unpullable L2 offsets before
> prepare_frag() copies or pulls them. Valid packets continue through the
> existing checksum and fragmentation paths.
> 
> Reproduce with CONFIG_USER_NS, CONFIG_NET_NS, CONFIG_OPENVSWITCH and
> CONFIG_MPLS enabled. An unprivileged process creates a user+network
> namespace, gains CAP_NET_ADMIN only there, creates an OVS datapath, and
> executes a 60-byte IPv4 frame with PUSH_MPLS x4, TRUNC(45), OUTPUT and
> MRU=28. Boot with oops=panic panic=1 panic_on_warn=1; no race is
> required. The unfixed kernel panics in ip_frag_next(), while the fixed
> kernel drops the malformed packet and still fragments plain IPv4 with
> TRUNC(45) and MRU=28.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Paulos Yibelo <habte.yibelo@gmail.com>
> Reported-by: TencentOS Corvus AI <corvus@tencent.com>
> Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
> ---
> 
> v1 -> v2:
> - validate the fixed IPv4 header and IHL before CHECKSUM_PARTIAL
> - require skb->data == skb_network_header() for the fragment helpers
> - reload iph after skb_checksum_help()
> - reject invalid OVS L2 geometry before prepare_frag()
> - describe the pre-BUG read and remove the incorrect KASAN dependency
> - include the panic/oops call trace for localization
> - credit Paulos Yibelo with Suggested-by
> 
> v1: https://lore.kernel.org/netdev/20261126064445.57665-1-ljp1205831794@gmail.com/
> 
> base-commit: 0d39bf81267861742b80d5f1c52e8a63e9ca0ca1
> 
>  net/ipv4/ip_output.c      | 27 +++++++++++++++++++--------
>  net/openvswitch/actions.c |  7 +++++++
>  2 files changed, 26 insertions(+), 8 deletions(-)

[...]

> diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
> index 7691f262294d..b65304bb5ab8 100644
> --- a/net/openvswitch/actions.c
> +++ b/net/openvswitch/actions.c
> @@ -818,6 +818,13 @@ static void ovs_fragment(struct net *net, struct vport *vport,
>  		goto err;
>  	}
>  
> +	if (skb_network_offset(skb) < 0 ||
> +	    skb_network_offset(skb) > skb_headlen(skb)) {
> +		OVS_NLERR(1, "Invalid L2 header length for fragmentation");
> +		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_SMALL);
> +		return;
> +	}
> +

This doesn't make a lot of sense to me.  We should be able to trust
the value in skb_network_offset().  It should not be set to negative
in the first place.

Best regards, Ilya Maximets.
