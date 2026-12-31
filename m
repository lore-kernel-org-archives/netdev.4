Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724060;
	b=vu42BlvEblzgiuLr8bnyWhmh/ze2oaP561FfyWtpRuJ3Ld0LuNC5RDpFoZldrG9JW4jY
	 eVASVjq4HouTdCWht7RZVO8UHsjeAwnZhFpqg/nK8XIuNf7NhzOKy5s21NHJrdcoyvlFj
	 idFzIvcvQ51jC/bctC6v93tHK1a+43aLy3iWRmMUveKEZ47zgMHrAOL6UpjpyRwFqa5lF
	 rWaOy2edj5VrukINMoTMtwUUaTokhBZNPaRi0oo3yZGtGsXH7mV3VbgN5edL0AXP+Rzzt
	 dY69kM2UalY3Pz90/GwCXdeTK+8dwifBe2TPWrk3VwZEfdqywNC9/FSu573hx6FZ/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
	b=uiP83kSgrZwdFtKnnQwfXtgLroxktr9mIa0d4/hwqdkGs7HsuCe3rrKRm1h4afSmdY/T
	 I7csq4oYZxzEoBrjAtV9gLOm3tLBdBCM2eVx5h6AK1NPOAHYWRVfBzqVBWTYK/BlZJg1V
	 3bknuA6emDWQUBVv+kZX/K0Ysc3YSDVdXQI5kR/2NXDUaf5Duz5RjCJKB7/E6bz5ou0vA
	 smEbWkZ7M/cWa7ebVPKuCBUv5o2YXhhkDT2UeXtWgQt4Az47YkJHp6NihphUCAfxNKjdo
	 0oGXzvZ2l5LTdm5m51l9Je6Aju4UFv6SB3c1eUMqAamZhb+TkSmRE7bDDS/keBvZTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TihYZSsg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96676606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96676606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TihYZSsg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so64401535e9.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798724058; x=1799328858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
        b=TihYZSsgEuejITKddAwcm1a2pLgdsqyrQWsOD02pEglKXQzWPNqwJY2nNDm948VbL4
         DTsWhZn7K8KelMimJAMMwSvZS5+/3CYx7t7EdmGXlnrLNlsOANCJdevmcLllEhFxcXIc
         X0qALblJHJNfajnhccMjaT6jck7QEd22PCafZ6iBeJSqU9zV5TJBn+Y0b6XNOEWpRF6R
         WvVel78m5g+LClbdRinxNfp5jSvSurPKUI+mfLnORxGhQ30SDFSwPWxrkHzqaLDfdzID
         iwhosk9Af7dM5p8gt6PaGT6/rbG8jY9evY1cSv5vOjrxBaplsmayQFCG5KucayYux7KW
         SjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724058; x=1799328858;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
        b=HmACXh14OqqSw6ASgzjx8yL+7Ydtx7JRaqECvWTMuOPjnlio4vg6q2yS3FNGQ4Vm/D
         6csn5M0K39o1Z7k8VT4kt2n7urTfCOnLgxebZvMpc/cuFCp7+Aceb/yWnsziqmh7XL7A
         9whYM1XFL/c6KHRveqMTLoQF3cpWFWauazHoGuRP8tyKQbekJ4vnu0cXChdkedqJMglj
         K8Ma4Cry5VHYS/7Y1483mQKvhGXhtPEsgjTJJR8a5QjP6XKLG+fp5hp97E608TD2B+dK
         +fUcxJDaG5fVf4D9WTW8FtHm8Ig6x36ipJ5Q/x9Vvp+01TtcukZ7wW3UyPzc9CdLHWeS
         muww==
X-Forwarded-Encrypted: i=1; AL+hErEZO4664ewH/QJ4oHyueCnYHcq7Y+j9FHDEhmgJV0xB18tES/6YGA+0kk2Ipvo0n0js6he1XYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLkk5nGB0Rl4WmXBQ8gcfmfhsYbcIRJ6gG57b0XyHwru9Wc65Q
	cJg1qUyg3GbBUEJoF7yUBTO+1pJabMhcvA4PFIahnJtB+ou8Au+45kBgkMwg8YcMHgg=
X-Gm-Gg: AZFdTZfIVcJsOte6OvQ6zKvo8A1caKCxh+BF2sbMxBrOsOxMYgwFeSr3+2tumCr7gxE
	+JK69e8oca81AW+7qMPu4YYeIB+CxY5SaWBugrcC1P25gouNlmkFgFQGY5aNwShDPMrzC8RoTcW
	hpehU6siVjLlhaLZyheyoqFXUg4s/TFTNSVOPSu6vx/OR3QFCluwquyht+LZotoqAQnxeha282f
	2Io2JNJ2upziScwnic5EeLwD16I+sc4lta84Lte71wN0waSS82DljSMkbMUDmmpKUFy/t/TOL/n
	OJd6QeRyAj1Y2ypWowQTkYqeq+a15mc7kGJ2Fmp0xVgI5/+b51u5B8EsNwFwsRlSf4JrVpTQUOM
	bO3dak02T4sLsyMDCbd5p5J+Qa6mf4mmjzO3A8u3ksecTAhdUNdrt1KIqr+cCt2pX8IrWV+Mktt
	q+Py+GBZMhhsGP6G/du85iv4C0yeuTO2/kTk9znio/CY3fkwu6X5ulRSgE+15b8XKq3BMc2Ng3N
	XYbr8ylYhhAVs7udiM6hsw4g3Q89H88SC8NDTIBZnZCKcNyHZ5oKjm/aVzjktlVwG1Rqw7AxFbj
	WplbXqfh+XEi3XDMTo84ZfPXMuUfYg0gasZiP1h77w55pPTfURdMMROuPQayFAGP96hXiwup6yS
	q
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr448666335e9.33.1798724057938;
        Thu, 31 Dec 2026 05:34:17 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm962583125e9.6.2026.12.31.05.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <86f1df0d-9e46-49cd-8d0a-dcbc04e9afa2@blackwall.org>
Date: Thu, 31 Dec 2026 15:34:16 +0200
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
Subject: Re: [PATCH net v2] net: limit the headroom that bridges take from
 their ports
To: Minjun Choi <sbfmt06@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Ido Schimmel <idosch@nvidia.com>,
 Daniel Borkmann <daniel@iogearbox.net>, Xiang Mei <xmei5@asu.edu>,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261230225000.966-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261230225000.966-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/31/26 00:50, Minjun Choi wrote:
> An unprivileged user can raise needed_headroom of a network device to about
> 64 KiB in a user and network namespace:
> 
>  - VLAN, macsec and batman-adv devices add their own header to the
>    needed_headroom of the device below.
>  - A bridge takes the largest needed_headroom of its ports for itself, and
>    passes it to netdev_set_rx_headroom() for all ports.
>  - veth copies this value to needed_headroom of the peer.
> 
> If a VLAN device is on top of the peer v1 of a bridge port v0, and is
> itself a port of that bridge, v1 gets the headroom of the VLAN device. A
> second VLAN device on v1 starts from there, and the first one can be
> deleted. The nesting limit does not stop this, because the two ends of a
> veth pair are not upper and lower devices of each other.
> 
> This also works without veth. A bridge keeps the headroom of a port that
> has lowered its own value before it leaves. The bridge can then be the
> slave of a bond, a VLAN device on this bond the port of a second bridge,
> and so on.
> 
> When needed_headroom reaches 65520, LL_RESERVED_SPACE() is 65536. The 16 bit
> header offsets of an skb with this headroom wrap around to 0. The neighbour
> code then calls __skb_pull() with a negative skb_network_offset(), which
> moves skb->data forward by almost 4 GiB, and eth_header() writes there:
> 
>   BUG: unable to handle page fault for address: ...
>   #PF: supervisor write access in kernel mode
>   RIP: 0010:eth_header+0x3c/0xb0
>    neigh_resolve_output
>    ip_finish_output2
> 
> This takes 1260 rounds with batman-adv, about 4100 with macsec, and 16380
> with VLAN.
> 
> Commit d41c79e10ccb ("vxlan: cap the headroom inherited from the lower
> device") has fixed this for VXLAN, and IP tunnels were limited before, see
> commit 5ae1e9922bbd ("net: ip_tunnel: prevent perpetual headroom growth").
> For the other devices, use the same limit in netdev_get_fwd_headroom(),
> where bridges and Open vSwitch read the headroom of their ports. This limits
> the headroom that they keep and the one that they pass on. It is only a
> hint: a packet that needs more headroom is reallocated.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, also with
> KASAN: with the loops above needed_headroom now stops at 512, and pings and
> TCP transfers over veth, bridge, VLAN and VXLAN work as before.
> 
> Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Limit the value where it is read from the ports, instead of in
>    netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
>    itself, and the loop worked without veth (Sashiko)
>  - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
>    xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
> v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/
> 
> The reproducers are not posted, I can send them to the maintainers.
> 
>  include/linux/netdevice.h | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index fa95ce92fab..f412add01c3 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -2788,12 +2788,22 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
>  					 struct sk_buff *skb,
>  					 struct net_device *sb_dev);
>  
> +/* The headroom is only a hint that saves reallocations. A master device passes
> + * it on to its other ports, and devices on top of these add to it. Limit it, so
> + * that it does not grow every time it is passed on, until the 16 bit header
> + * offsets in struct sk_buff overflow.
> + */
> +#define NETDEV_MAX_FWD_HEADROOM	512
> +

Netkit recently capped configurable headroom at 1024 bytes. It would be nice to match
that limit here for consistency. I’m fine with 512 as well though.
 
Cheers,
 Nik

>  /* returns the headroom that the master device needs to take in account
>   * when forwarding to this dev
>   */
>  static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
>  {
> -	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
> +	if (dev->priv_flags & IFF_PHONY_HEADROOM)
> +		return 0;
> +
> +	return min(dev->needed_headroom, NETDEV_MAX_FWD_HEADROOM);
>  }
>  
>  static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)

