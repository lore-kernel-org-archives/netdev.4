Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245604;
	b=0WkquGEu/1f5CXiJMTCc2dUBA4xbx81sedTUzaengI/eZYvMxmDwDJvt5Hg7p40B0Dul
	 +ggBtKGg/lUbGgZQCHlCbI2Fpw9quQOL2YJFs/p/lltsrvjTuK0wT5qpvfUoCtvj2OimM
	 LRK7moDq/fz/Ml5KsWVWtEm05mNiSe5ttQcOYi3tVUghcFokkNeVq1HWjXIeHjrgjqhXL
	 OztLdZ4z/yocFn9ForF6bJHKDt+rVfeQBqncpTlmwYqn/TXyEt/bRYFuITJ1J/UbP9Qbv
	 l+raiKVkewrcPZJxjtJjNKMgnyWXikyt/33CvAEMR+IGH+2a9J/NM9vaBbb9t2g18hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ikLkPWk4AlvfljuSS9vxcEF1Z+HmmjGjUj6VFHTbCw8=;
	b=jnnMR0tw2MDPpCEFheE1C4uFW4wBayCtRFdtHDS9eol7Hxi7Pm3ZOn1hjsQ7K3WjHRr9
	 0a7/XQjjmatQiGtutjAhas+H0/WEgkRRZMH1yHPVXwnXnPKBS9QNb87fvHhjqB0YgH9xL
	 NE9YMH697d/iVUB08URx1LdXZsyKh2tFa7TX28ZBQ0aSJ63RaQ2WNNVXzVAeOYYbrJEzb
	 twE20WzwQNtW0qKsSY47AvF3d18SB4TT6l9JLngfAmlq8W77jSHbS6jN6CssS2BTGJxFg
	 b4r72B/O9gI030odz0fl6UR070OxCMt2ezMaUv4+QEp2ta/hdxHLLkaNGA/4BLe7VnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="CiaL+W/F";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3BF606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 21:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=CiaL+W/F
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b090e41eso6904130a34.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 13:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796245603; x=1796850403; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ikLkPWk4AlvfljuSS9vxcEF1Z+HmmjGjUj6VFHTbCw8=;
        b=CiaL+W/FJsDigJgsTENd2wucBk8Mr0cml8dBtfZCbPuHYOWLHYIMmDiS9DoNzJ1uS2
         tBQWw8OOSzS5PrCtFRXArO0rq5u/Ke8iaYmXALzPtOd+XfheYoU4CFEirnLWKLvS6PAF
         mxp9rDr9kCZKnFMNZnWeRBZ/haT34S4ARJnBjPznyaiCQKqN4j/X64hxkVG6aw+Tnxgd
         peKUdUdV7mxGmXtJbgu04FJtfNBW3/OHxeRxq0Bx8KTDTXyCnimOgnowLjm9XgCTXjqL
         Yc8oRPhh75IwqiGXoBVOgRLJbYw9wFbCPB1Gc/GLaunOzKf6/sc+ZK04mMyM74G6UupB
         fSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245603; x=1796850403;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikLkPWk4AlvfljuSS9vxcEF1Z+HmmjGjUj6VFHTbCw8=;
        b=q9Aro5M3CYkR6RycUdzC+xWIT8vp3flj3FP/Y0FKRmO1oWqVMc4mGB9dL9JdPoKD82
         pCY6lpxgoxPpUl6dT+olHY+r4m9AuL8R2kuo+yV5cSodnY5jhzNh/zMdI4izTQcEzdQI
         y580Q1hXGY78RaN19wXVuWrhpDqW9HNbP4fC8oBzWu7hDUGqBcVVupmvEXCfByI0fpZT
         3A13dC13sA8/f9bKv/yJV/zZlLdRs4fo8MsfcejDHz985lfPtQZvLQqhBYIbnFOmtjxV
         MjjeatitWmQ6ODlbVLctsugXvZp0PL8FrkwARoHX1cqKTxuZotfkA0eh+NZBkXlyFqON
         KriQ==
X-Forwarded-Encrypted: i=1; AL+hErF1rVK7nH7PKJ7dBfN5Bvvha9YCnTod2QRVbjQNukMkEOcXUXRQp4firwXNsBcpP2mJr4RSlQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ck9L2dcn4lT/pEFlPxPX/vAd1eaSZaWnAZXXwWnYNycypeEgv
	HdUDBCPQhh3PxktS55Pd9K0wFtCvdPoXwmhIecIzXdiU5ZmkA8bR788y248JI8Zk6J4=
X-Gm-Gg: AZFdTZdyDlJZK8jABk09egeFTx95I6+9zJcLEYduvtXPazHqj4ahx9eX6Q5rnjKuG0h
	jGSp36T5bHdb+AjKM04E6BF13PVs5DTIGiFcZadfNp+zwi7zbaugcPccXwbb4xuVlRMVnUu8S/r
	uYazInzjRAR+eQ2tJbWve3P5m1YwrdI7TUD7SZdODVSfKCyt3s/unKqoVWtIGFjmJ8J6ynIjBTA
	lJD4Bo1/0z2olsDhUzRX1RgYXeaoN2oZzu9XgasP8klxqMSii2to6qmwEo8xn/JyjJAjM0ga/zA
	pFrJNqcH/aQ8dEPSQwdBeedwZa2mYRtlbghr8if5m2mStgeNhvoWD2aIFY03kFfrgvWoaJZtlch
	mO/8eUJglI1wqLXnAJachjcOzFI4gLi/SKx2MllfLRl57YW8iiC1nZ3d+xyrQ8nWFinbVm8y6IL
	Wb7wvHf87i5Cl+zgHRgcNC68uZFQKfN3kNl9bWMLHt4lGGuTRFtucw6x4sNzRTy43tZ7g30x3xS
	BusoUsEKF05mPwDnCAxZ+NkElJJA7Ohsd+ygCj+9YXKJ0zvFzDpI5azYIH2xBgU+uOC3KVK6GyP
	5lFv/DWNEw==
X-Received: by 2002:a05:6830:b14:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86315963eaemr45178877a34.13.1796245602581;
        Wed, 02 Dec 2026 13:06:42 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:1923::281:c])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm29336694a34.10.2026.12.02.13.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:06:41 -0800 (PST)
Date: Wed, 2 Dec 2026 15:06:38 -0600
From: Chris Arges <carges@cloudflare.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Paulos Yibelo <habte.yibelo@gmail.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	virtualization@lists.linux.dev, linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v9 5/6] net: virtio: compute the outer checksum
 of non-GSO tunnel packets
Message-ID: <axB_NPcujvScN_OI@20HS2G4>
References: <20261202.rfcv9.41657.0.zakinko@snowrabbit.org>
 <20261202.rfcv9.41657.5.zakinko@snowrabbit.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202.rfcv9.41657.5.zakinko@snowrabbit.org>

On 2026-12-02 13:00:00, Showta Ishizaki wrote:
> A packet may be tagged as UDP tunnel GSO and still be too small to
> segment. Then nothing consumes the pseudo-header seed the sender left in
> the outer UDP checksum. The GSO layer is not run, and transmit checksum
> offload completes only the inner checksum, so the seed goes out as the
> outer checksum.
> 
> Zeroing it is not an option either: IPv6 receivers drop a zero UDP
> checksum unless the tunnel opted in (RFC 6935, RFC 6936).
> 
> Compute the outer checksum when VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM asks
> for one: with local checksum offload while the inner checksum is still
> partial, or by a full sum once the inner one was completed in software
> because its metadata did not match the packet. Such packets no longer
> need to be dropped.
> 
> The addresses come from the outer header in the frame and the length
> from the UDP header. udp_set_csum() is not used: it is built with
> CONFIG_INET, which virtio_net does not depend on.
> 
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> Suggested-by: Willem de Bruijn <willemb@google.com>
> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
> ---
>  include/linux/virtio_net.h | 105 ++++++++++++++++++++++++++++++++++---
>  1 file changed, 98 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 714b20acd38f..9fb71a5ee991 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -8,8 +8,10 @@
>  #include <linux/netdevice.h>
>  #include <linux/udp.h>
>  #include <net/ip.h>
> +#include <net/ip6_checksum.h>
>  #include <net/ipv6.h>
>  #include <net/tcp.h>
> +#include <net/udp.h>
>  #include <uapi/linux/tcp.h>
>  #include <uapi/linux/virtio_net.h>
>  
> @@ -553,6 +555,64 @@ virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool has_eth, bool outer_isv6,
>  	return ip_proto == IPPROTO_UDP && outer_th == thoff;
>  }
>  
> +/* Fill in the outer UDP checksum of a tunnel packet that is not GSO.
> + * While the inner checksum is still CHECKSUM_PARTIAL this is local
> + * checksum offload, as udp_set_csum() does for udp_tunnel_xmit_skb(),
> + * and needs the transport header at @outer_th.  Once the inner
> + * checksum has been completed the datagram is summed in full.
> + *
> + * The pseudo-header comes from the frame, not from the seed the sender
> + * put in uh->check: the addresses of the outer IP header and the
> + * length of the UDP header, which skb->len exceeds when the frame is
> + * padded.
> + *
> + * udp_set_csum() itself is not used: it is built with CONFIG_INET,
> + * which virtio_net does not depend on.
> + */
> +static inline int
> +virtio_net_tnl_set_outer_csum(struct sk_buff *skb, bool has_eth,
> +			      bool outer_isv6, unsigned int outer_th)
> +{
> +	unsigned int thoff;
> +	struct udphdr *uh;
> +	int ip_proto, nhoff;
> +	__be16 proto;
> +	__wsum csum;
> +	int len, err;
> +
> +	/* virtio_net_tnl_offsets_ok() has passed; this finds nhoff. */
> +	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto) ||
> +	    !virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
> +		return -EINVAL;
> +
> +	err = skb_ensure_writable(skb, outer_th + sizeof(*uh));
> +	if (err)
> +		return err;
> +
> +	uh = (struct udphdr *)(skb->data + outer_th);
> +	len = ntohs(uh->len);
> +	uh->check = 0;
> +	if (skb->ip_summed == CHECKSUM_PARTIAL)
> +		csum = lco_csum(skb);
> +	else
> +		csum = skb_checksum(skb, outer_th, skb->len - outer_th, 0);

After doing some testing, I found that non-zero Ethernet padding causes
full-checksum fallback to product incorrect outer UDP checksums. I was able
to fix my tests with this change:
```
	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		csum = lco_csum(skb);
	} else {
		if (len < sizeof(*uh) || len > skb->len - outer_th)
			return -EINVAL;
		csum = skb_checksum(skb, outer_th, len, 0);
	}
```
