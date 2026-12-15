Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326236;
	b=vV/ofIDKOLqary3trWdkeC89pogWf4CmQXU2lWvi6/uivLghEpu34fYM4gi6BOkQNXxC
	 d/FvOlk3UGKpvqQADrN+PFsXp3EkRbjbTamO3OsZvd7Eh5IhsMgyMOd4XdHrr0wD/M0dq
	 LTdDf+1fMqfyLWxZABo/fThIVaSJ2PPVFhgDOWVFsLM6d3nTcCCQF+uBzAyOfxBfdFvhH
	 iUKo0kNytBqbl8aYxNxo5jWvqIkG5jp+bZ94QQkIGuwyVL66bO2ZYIXdRKwUd86bYxfpb
	 9E1K3bruD90BxM9QD7RAdFPE7wUCW9w5XI1N3MIBLf7Bq4No9Cou8G2EBjLLCkCF5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
	b=OYl271RmCk/UG1eyJeLYCQpBbCr1APCMxbuJ3LEx7VbAdG/Kgz9HitzgKM5La3n4wtOj
	 5ISuLJ998JnzY/mAAAzd9tgOy8bzcV6/80rWzEhAkYvFLE2kWLVrmrJh3a0mYoeglg1Zm
	 hmgIz2mVDlqp9Ylj13htwXMAmWQ5GMG+lPGuaq3bZeMdVNevmX31f0EBp7JbjvGDKdN/w
	 J4MuNNe+kaskQ8QjCBfZ0RbtKRkpE6axXG+1cQ/qmvjE4cAdW7Lqn28VtLSDMU3bwEoQD
	 XSrFz2XAy/HpN+S+ajxOJUVE4y8lDBnm2H59UfBpA+ZnqIzP1SyfxpMMmS49o3j0z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=d216uGuD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F81606A688
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F81606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=d216uGuD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso339188f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797326234; x=1797931034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
        b=d216uGuDcZxpnSdTkpLv7u08RHPkJlC/zxb0PXCm/GWHGjqxaRUDSmShqVLLS2YGzv
         biOasFAIXPs3d+TIOE0Niv+P38WOhh1euNYkuEMkPwimZg3x477Tzfs6POqxtxQ9IxLS
         yGO6/lE5dwYM6tZ0cvDvYXAV2YRU4ZoTdjZPXxspE6we1ElNgp70IO1smt2Qp+zXeAoD
         7xOmosHpqQnhJ8wvXUsbI4Rl+ZRRahiq1VKm41vhTyJrJdTDcdJT2nMRBE8K3glu/vdt
         lxQXP2d3ByR7NhGuHjiqeT8oV7euBzJAj5Jl10APh72mnByt3R1lcjSUybUus9TybxLo
         S2Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326234; x=1797931034;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
        b=nbABBV8o9Jus3J1XhyFoWTb5r4z7zGhOP/M7iwLGRhtiiv/TZjHYRhaOa5FEkJKbcx
         6EVIz6LtnUSJovaHigWhR+o7RzJ3h0LezRcptw1V9sOFltW4QzY4fhMcV7TdMa76zAnq
         h3KU12s8dqDE3n1cZ3ZVrTPOr1yQqvQdkiM/OWAxM0VGQ2Lrn3MIM8ylUurk7E40WTUV
         ulQynNXov2ORv+LOogvA+aRENBjNyiRtfJ4w3hsAwDVWykwtqgmQxfKUQMeGTpZf26Bb
         g7b/ZC/W4ZJgfLiIjQv1QQETPyduNcL6etflK4iO+19+qQ4T2amA4VSI5+Tkusdqem4D
         fOOg==
X-Forwarded-Encrypted: i=1; AL+hErEDUby2WMNCLJUJp0Aprcg4A3DlUxvNAz6W0XDjwM0sh22OPkT5kpgaMXnteR9Vyv/DNw1CDE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOBILYJRB3lJ6bML+KB3nTDY6WiQLZ1XyuViaZCBxME1QDNDmS
	HRHts6bIjqTe8WTWaVgPMcTUeRRdj9m/GLQ3nY2IKht3zCQelXE95Fxr0uhpMQaP9ms=
X-Gm-Gg: AZFdTZcMsVQqTdcMnQt/53+wyZR+M8WKWd5Zsuv8+Ys9z90N06G62RZU53TircQEDf7
	MbNKEMwPyrwqA+SwfNVfWdf3cx8HeZmS3Do3i/OpLXvfYEV6V0vQG6YtxtO2KpdK3Wen/rwrh0g
	JUN6Y4ENKXwwDbkfzXJdsP9b6lD49U0iXuX0Ud0cUb4y0HLu5IAEgyi1QBdqfUY6B4eO6egR6ej
	9JKbUk9Ki5bklCVcZRIxMAKO8OQVmZjglJ7JR+rsHAo08yV8m50yEYmRX52l0IJI4oiUlOwB+yf
	bavnyIo46zQE1IffQ0Rybk8Fdahyky1fGqRFPMQyG9FUp4mosrki9zUSmAX3GsMVMhRR4WlxfnH
	SEQ3RTCbwzZ0vwFALUpziMQ2rnAyRp/ZeCZY05+EnRDlb584J9SJWwRYDES+irxRnBoEwXDfvgl
	0CjNUANeqAc4Cd+Q2kSHd/1ef4E/J6PJy84vcgxcLgyNkEpBYfFEBwxBrLEwD1H+0+q5fdlQR69
	U5TTmgmaZIVrr0nWWP8oIYQ+/iK8MLIOH/WnBas1XKLqk+IbcQqsRg+sHa67tBbaB6PzFUHUOuG
	u7VPCTTf44o6n0FKHigEm0QBih0h+VBwIkJTSACVl/x9opyta090TwkqaLs=
X-Received: by 2002:a05:6000:481a:b0:4e9:2177:955a with SMTP id ffacd0b85a97d-4e9217796b7mr2977153f8f.11.1797326234454;
        Tue, 15 Dec 2026 01:17:14 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm2330603f8f.12.2026.12.15.01.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:17:13 -0800 (PST)
Message-ID: <0daa4bee-f6d2-413f-8b4e-4b1e5457a0df@blackwall.org>
Date: Tue, 15 Dec 2026 11:17:13 +0200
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
Subject: Re: [PATCH net-next v5 13/16] net: bridge: guard ARP/RARP proxy and
 suppression with CONFIG_IPV4
Content-Language: en-US, bg
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, bridge@lists.linux.dev
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-14-fmancera@suse.de>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261213142444.4623-14-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 16:24, Fernando Fernandez Mancera wrote:
> Historically, the bridge subsystem relied on CONFIG_INET to guard ARP and
> RARP proxy and suppression routines. As CONFIG_IPV4 is decoupled from the
> core stack and made optional, relying on CONFIG_INET is no longer accurate,
> as ARP and RARP are exclusively IPv4 protocols.
> 
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---
>   net/bridge/br_arp_nd_proxy.c | 2 ++
>   net/bridge/br_device.c       | 2 +-
>   net/bridge/br_input.c        | 2 +-
>   3 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/bridge/br_arp_nd_proxy.c b/net/bridge/br_arp_nd_proxy.c
> index f306cfbc1679..695510d43733 100644
> --- a/net/bridge/br_arp_nd_proxy.c
> +++ b/net/bridge/br_arp_nd_proxy.c
> @@ -56,7 +56,9 @@ br_is_neigh_suppress_enabled_vid(const struct net_bridge_port *p, u16 vid)
>   
>   	return br_is_neigh_suppress_enabled(p, v);
>   }
> +#endif /* CONFIG_INET */
>   
> +#if IS_ENABLED(CONFIG_IPV4)
>   static void br_arp_send(struct net_bridge *br, struct net_bridge_port *p,
>   			struct net_device *dev, __be32 dest_ip, __be32 src_ip,
>   			const unsigned char *dest_hw,
> diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
> index 0a1ce9e59a4d..8210042d975a 100644
> --- a/net/bridge/br_device.c
> +++ b/net/bridge/br_device.c
> @@ -70,7 +70,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
>   		goto out;
>   	vid = vlan ? vlan->vid : 0;
>   
> -	if (IS_ENABLED(CONFIG_INET) &&
> +	if (IS_ENABLED(CONFIG_IPV4) &&
>   	    (eth_hdr(skb)->h_proto == htons(ETH_P_ARP) ||
>   	     eth_hdr(skb)->h_proto == htons(ETH_P_RARP)) &&
>   	    br_opt_get(br, BROPT_NEIGH_SUPPRESS_ENABLED)) {
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index b5bd9d6808fd..1641ab547705 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -168,7 +168,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
>   	BR_INPUT_SKB_CB(skb)->brdev = br->dev;
>   	BR_INPUT_SKB_CB(skb)->src_port_isolated = test_bit(BR_ISOLATED_BIT, &p->flags);
>   
> -	if (IS_ENABLED(CONFIG_INET) &&
> +	if (IS_ENABLED(CONFIG_IPV4) &&
>   	    (skb->protocol == htons(ETH_P_ARP) ||
>   	     skb->protocol == htons(ETH_P_RARP))) {
>   		br_do_proxy_suppress_arp(skb, br, vid, p);

The patch lgtm,
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

