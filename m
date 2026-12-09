Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812089;
	b=xNDSbYYppad26Ll5wXyJDu9tdTQvPjD0Pa1upxywPk16icOJKIU5nGDeZPoiqWxLiYED
	 4VFprmnl4BU+CtUwEEYQivkyo9AIiss+skwAARVNyNxk6pWzWvwTn0c/2tlLgWx4vmBHI
	 0NoK/wwRnDHx+xhl78a7nygVNUrpbIah1tJvcFfxHC1jbij5LWLf217S+bMeU+jdc8jQM
	 Wsc1RUVVIZEL+RSTB78WVbWX/rGJTC4Itr7orDyempOpZXP7CfcZ1HeElYCSZ4KJmv2N0
	 GtSSKZ5JhxKDEhCSJzpqe6Vfqdm7wjt5q4YamKNJ0T3MfpSY5vTnLNzGajwph+HPvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812089;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rABgNuhQbv5Mwct3YAtxmdY7E3dEgf0Rm5v95PEYTLo=;
	b=d9c4XWwwLy3dv9LaYedCS/yLCvsL6Csao42ncxl2iEmv8lG/us1PwjvV7ZwQU1WUWbQx
	 uuEY5lWGUm/aNMxeNmTeAdTJ6gedRDA2ugVvXjAlkyWcg9H7fnqLfNAxmLLIzGCy0YYsP
	 jVFiL4na/Iqpv5yH3OwiQyrrLc+3Hgj9+SrKdS3TL57e2B1mCfr9mTxueSc1+xsrHc58x
	 dUI79PUlPqyoMkjlTg1w0FuH3G0pvlKO0LV74whgVscYfmoh4JJ62oTOsepKGNPqgJ/AI
	 aHw2LTd4VVv8XTiEMWF+Wb873Z7f/HAlzGedocVqNQFzZO/EnrGZ/D4N6UcVaWHhN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hJgcbdop;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="HAtv/CFt";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8197D606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8197D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hJgcbdop;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HAtv/CFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rABgNuhQbv5Mwct3YAtxmdY7E3dEgf0Rm5v95PEYTLo=;
	b=hJgcbdop9gEAS9pamMKmXbnsYZ4JkJKZfE46qJ9kcK2i7R/+PpXIomY1LYJ1UNHAdlyfkj
	x0RPXY5y4Jy8fR50AWypKjs/gWyHJEhiRS2jI3tIHDmueygC9y0/hcZi5XHSsKmBjq6+9f
	lb08dJRO2C6YF/J2Y+dPjY7bqJGMLko=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-91-ezTohnAiOJyRGRpdo4mcLA-1; Wed, 9 Dec 2026 10:27:58 +0000
X-MC-Unique: ezTohnAiOJyRGRpdo4mcLA-1
X-Mimecast-MFC-AGG-ID: ezTohnAiOJyRGRpdo4mcLA_1796812075
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so4531475e9.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796812075; x=1797416875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rABgNuhQbv5Mwct3YAtxmdY7E3dEgf0Rm5v95PEYTLo=;
        b=HAtv/CFtGq/xrq6Ak4+GEiEAvBu1ApLtcP4UvJKaK35jHn7PudnSaqjnGxeCp0QgV1
         xBG3a6nLcN0vBibnKStgNOjtRMPzQVBG+fYBwNCZVs2ZppREJ9nd/uo1LlCBltQrlSgi
         Kitd90X417vPhhfStltxtYjrv0bvJTXwYkJ8uPb/N7sSsxE7DXKr3F94uyWHFDt56sSK
         Vwh5LDwvJjJRzeucazfDDHrv7OFxPUFngn81q3btqxySZvo1aG+KEDxCrG8IXbJwylUu
         gMkwxn1v6VRvuxEukU6yYo06q9Azdp4noLBUSxZT5L3T80TH6Z+rkies3mhD4I7iKvUT
         oRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812075; x=1797416875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rABgNuhQbv5Mwct3YAtxmdY7E3dEgf0Rm5v95PEYTLo=;
        b=abfZm1r4oqaBwHrFzb9MqSbEmpEWi/58SHUbYLco5+8UPIhoXxfOmzzEX2AOHjFdVU
         0JwCufThgw8GFJTlZJRmjguWMNEeMIl4iheVPv2tuIES96YJqCVqwYJtNfPwcgOrHzVR
         t+skAXCs45FSrMo0Jol9slafjGFk40N5q4qCg1sGLuHcFKVjxquvbQ5NBed5oxWnZ5ET
         YPrp+YLqKlH0YbczWH2a53kM7MSaJKyL9wKLQkmA+6rdV9CPzvKA39UacALQMg/ShCZF
         zhjR5OPwQAwbBkn9uv4WnNIWFEdpUbSkYS4TbM1PRKEU0g+Q4zVtViVobWehgtFeLENk
         l7pA==
X-Forwarded-Encrypted: i=1; AL+hErFU00GLLyasJQPN/uCJ6gC8NjtC4ufPBraYElTUDQ1CO78/KjQWyt39FAzQetVGbVEyVEgABEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BYMXodCM7RfU2fvwEBfqb7eq/bIPykfQpEXj1UAEpJhH31eoD
	6sfHQLLMZvCbZB4JOqkDqeApAMI+xaSiyGP1OQ+huvOTD/kCwKvKIxvs1Ubs/KlGly0GbKXaTsU
	uuQhyHlwOYtdJ0TFNuPxlmPvJ1re9NPUaBSPmTunHi38Yfj4PHrcUrONAwA==
X-Gm-Gg: AZFdTZdsfXUbl3L563n/LeFAqWk/C6U5nfxIiG3kISHN7UZsxkOjtzMA0BZ3xGok04e
	j8MoRlTD+P6EU4VGGHnfViQIhPoPzhu7d0C1gcdbTDHE/3hjmmUpdLJOOk/1QHX7QyZwtqzWGGO
	qCMSOjY5KKW+dkxhDZC8INwegS4pboUOne/YUjKPxiJ8sRvLtV3AZ/APikqFHoJvNherclfIXpA
	5tjhdr5TH3ryRdB/qGm3UUJQtQVQKqkbMav3McSPDPt0BjB1xryJ6pCD2JqtHhGavBEakR6BY8/
	0Gz9b5YRpLcdWGzz4xTdRA8HJj8BcL6p1cSlQQh1uxsP6fa00FtY4dUhz4vsbNU7gQyM+SKx+bA
	+v9/Ao/kt1V5METhEegVumrYXfwTZBFAbPOXBIWjhKFiq8N6WfowJ6R7dmyobe/GAl+j+YTskt4
	YEa0RtGV8klW8mR+sFrTasJd3IRtg9DQievjhYDSbsNZI=
X-Received: by 2002:a05:600c:3acf:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc0ed40540mr41831065e9.34.1796812074746;
        Wed, 09 Dec 2026 02:27:54 -0800 (PST)
X-Received: by 2002:a05:600c:3acf:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc0ed40540mr41830735e9.34.1796812074315;
        Wed, 09 Dec 2026 02:27:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11b0573bsm24828545e9.0.2026.12.09.02.27.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:27:53 -0800 (PST)
Message-ID: <9ff86565-719f-413e-87e6-6696144beb8e@redhat.com>
Date: Wed, 9 Dec 2026 11:27:52 +0100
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
Subject: Re: [PATCH net v3] net: avoid clobbering active cork flowi union on
 datagram connect
To: Dominik Maier <dmnk@google.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, James Chapman <jchapman@katalix.com>,
 Tom Parkin <tparkin@katalix.com>, netdev@vger.kernel.org,
 dmnk+artist@google.com
References: <20261130160427.2653731-1-dmnk@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130160427.2653731-1-dmnk@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 17:04, Dominik Maier wrote:
> Connecting a datagram socket while a corked packet is queued overwrites
> the queued packet's routing state in place.
> 
> Datagram connect shares the socket's cork flow union for route lookups.
> On a dual-stack socket with a corked IPv4 packet, connecting to an IPv6
> peer overwrites the IPv4 flow so flushing the cork sends with aliased
> address bytes as the source address (and vice versa). Connected lockless
> UDP sends and L2TP transmit also read or reuse that shared flow while
> corked frames are pending.
> 
> Use stack flow keys when connecting with queued frames, restore the
> connected IPv4 or IPv6 flow once a UDP cork finishes, fill the lockless
> UDP send flow from socket fields, and skip L2TP transmit while frames
> are corked.
> 
> Fixes: 3038eeac027d ("ipv4: Lock socket and use cork flow in ip4_datagram_connect().")
> Fixes: 4e6c91cf60f2 ("ipv6: use inet->cork.fl.u.ip6 and np->final in ip6_datagram_dst_update()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> v3:
> - Initialize fl4_stack from socket fields on udp_sendmsg()'s cached-route
>    path instead of reading shared inet->cork.fl.u.ip4 locklessly (Sashiko).
> - Restore inet->cork.fl.u.ip6 and np->final in udp_cork_restore_connected()
>    when an IPv4 cork completes on a native-IPv6-connected AF_INET6 socket
>    (Sashiko).
> - Skip l2tp_xmit_core() while sk_write_queue is non-empty so L2TP UDP/IP
>    encapsulation neither sends with nor overwrites an active cork flow,
>    guard ip6_datagram_flow_key_init() with IS_ENABLED(CONFIG_IPV6), and
>    keep udp_v6_flush_pending_frames()'s comment in place (Sashiko).
> - v2: https://lore.kernel.org/netdev/20261124180604.73257-1-dmnk@google.com/
> - v1: https://lore.kernel.org/netdev/20261119192147.2640881-1-dmnk@google.com/
> 
> Found with an AI-assisted code review tool (ARTIST) and verified in
> QEMU/KVM across dual-stack cork + connect, concurrent lockless
> udp_sendmsg() + MSG_MORE, L2TPv4/v6 encapsulation, and CONFIG_IPV6=n.
>   include/net/ipv6.h   | 33 ++++++++++++++++++++++++
>   include/net/udp.h    | 31 ++++++++++++++++++++++
>   net/ipv4/datagram.c  | 32 +++++++++++++++++++----
>   net/ipv4/udp.c       | 18 ++++++++++---
>   net/ipv6/datagram.c  | 61 +++++++++++++++++++-------------------------
>   net/ipv6/udp.c       |  8 ++++--
>   net/l2tp/l2tp_core.c |  3 ++-

Ouch, the diffstat alone is not very 'net' friendly at this point of the
cycle.

Also the first blamed commit ai 15y old, this looks really like net-next
material to me.

>   7 files changed, 140 insertions(+), 46 deletions(-)
> 
> diff --git a/include/net/ipv6.h b/include/net/ipv6.h
> index 3de07e738538..3b55b7758a2c 100644
> --- a/include/net/ipv6.h
> +++ b/include/net/ipv6.h
> @@ -1151,6 +1151,39 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr,
>   int ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr, int addr_len);
>   int ip6_datagram_connect_v6_only(struct sock *sk, struct sockaddr_unsized *addr,
>   				 int addr_len);
> +#if IS_ENABLED(CONFIG_IPV6)
> +static inline void ip6_datagram_flow_key_init(struct flowi6 *fl6,
> +					      const struct sock *sk)
> +{
> +	const struct inet_sock *inet = inet_sk(sk);
> +	const struct ipv6_pinfo *np = inet6_sk(sk);
> +	int oif = READ_ONCE(sk->sk_bound_dev_if);
> +
> +	memset(fl6, 0, sizeof(*fl6));
> +	fl6->flowi6_proto = sk->sk_protocol;
> +	fl6->daddr = sk->sk_v6_daddr;
> +	fl6->saddr = np->saddr;
> +	fl6->flowi6_mark = READ_ONCE(sk->sk_mark);
> +	fl6->fl6_dport = inet->inet_dport;
> +	fl6->fl6_sport = inet->inet_sport;
> +	fl6->flowlabel = ip6_make_flowinfo(np->tclass, np->flow_label);
> +	fl6->flowi6_uid = sk_uid(sk);
> +
> +	if (!oif)
> +		oif = np->sticky_pktinfo.ipi6_ifindex;
> +
> +	if (!oif) {
> +		if (ipv6_addr_is_multicast(&fl6->daddr))
> +			oif = READ_ONCE(np->mcast_oif);
> +		else
> +			oif = READ_ONCE(np->ucast_oif);
> +	}
> +
> +	fl6->flowi6_oif = oif;
> +	security_sk_classify_flow(sk, flowi6_to_flowi_common(fl6));
> +}
> +#endif

While targeting net-next, please use a separate patch to move
around this helper.

> +
>   int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr);
>   void ip6_datagram_release_cb(struct sock *sk);
>   
> diff --git a/include/net/udp.h b/include/net/udp.h
> index 5bc25dcf25fb..921d2a32431b 100644
> --- a/include/net/udp.h
> +++ b/include/net/udp.h
> @@ -25,6 +25,7 @@
>   #include <net/sock.h>
>   #include <net/snmp.h>
>   #include <net/ip.h>
> +#include <net/ipv6.h>
>   #include <linux/ipv6.h>
>   #include <linux/seq_file.h>
>   #include <linux/poll.h>
> @@ -417,6 +418,36 @@ INDIRECT_CALLABLE_DECLARE(int udp_recvmsg(struct sock *sk, struct msghdr *msg,
>   					  size_t len, int flags));
>   void udp_splice_eof(struct socket *sock);
>   int udp_push_pending_frames(struct sock *sk);
> +static inline void udp_cork_restore_connected(struct sock *sk)
> +{
> +	struct inet_sock *inet = inet_sk(sk);
> +	struct flowi4 *fl4 = &inet->cork.fl.u.ip4;
> +
> +	if (sk->sk_state != TCP_ESTABLISHED)
> +		return;
> +
> +#if IS_ENABLED(CONFIG_IPV6)
> +	if (sk->sk_family == AF_INET6 &&
> +	    !ipv6_addr_v4mapped(&sk->sk_v6_daddr)) {
> +		struct ipv6_pinfo *np = inet6_sk(sk);
> +		struct flowi6 *fl6 = &inet->cork.fl.u.ip6;
> +
> +		ip6_datagram_flow_key_init(fl6, sk);
> +		rcu_read_lock();
> +		fl6_update_dst(fl6, rcu_dereference(np->opt), &np->final);
> +		rcu_read_unlock();
> +		if (inet6_test_bit(SNDFLOW, sk) &&
> +		    (fl6->flowlabel & IPV6_FLOWLABEL_MASK))
> +			sk_dst_reset(sk);
> +		return;
> +	}
> +#endif
> +	WRITE_ONCE(fl4->daddr, READ_ONCE(inet->inet_daddr));
> +	WRITE_ONCE(fl4->saddr, READ_ONCE(inet->inet_saddr));
> +	WRITE_ONCE(fl4->fl4_dport, READ_ONCE(inet->inet_dport));
> +	WRITE_ONCE(fl4->fl4_sport, READ_ONCE(inet->inet_sport));
> +}

All the above looks very complex to handle a scenario that really
looks like an application bug. Would catching the race and erroring
out be simpler?

/P
