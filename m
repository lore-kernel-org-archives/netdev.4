Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813533;
	b=HMcJLtA5mEojkge5WYlTL9e8KQWWe6Crl8pZjx0D/oObuMXVPOYhnPKxDwrnuFaQnNXf
	 kRWrkY9m3cVlcOEMyincOFjsosVNOPwgcbW/zOBxO9lGSq6WaHiht+/SjAR/5B5jd9jIa
	 OFfYREp7LMv0NQRhpWkShVGj6rr/HutQYMqUEPJI4s2CR2QKrIWcFGrF69EXoKAyK8cwP
	 JoVFaSmJ/4TW1FOQ7K8eeVLCFzMVTP40wXv0UmdoB+O3YL315DQ/AtNG2DHzO1B2SOzgX
	 uLYzVOqeoQiwi5EDSOPb9PVWah+IUn7dwUWQgK8oRPupXJEmsn6JgVpqxGJ8SreCKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yZ31phn3/DyDKIdiJ/IVgopWde6vwWlJlGgmmqOwV6Y=;
	b=sxXTD+RIx3YhpGd2oXLOtbbPU2NW47dthNR0GVG6M8S0Pw8WvRXdmEhiY/zsLgphA4CY
	 cEdVDRmo9hGotMhcsgBfZXVObtdY8aNhEUR9jxtXD8n3lqFgfhaxLUOlBK3Hk+c9WTra0
	 lfOnv5SqJptLPWUf6OKJkVkO0FW+hPPT2teV3IqlQInK+7xXt0EUbpwTRmBQNsQ9eW6wd
	 KefxtJ/as63+Oe8AHlOBBpM5sfqEeHEJUKTDZgHj48AES8y75rDzNYdiAmZ+ipzJ4XkEe
	 Yl3vlSXuBmdiMKOYdcJ7g0hnPG+V8DU458JcDSWWmKc5Gh0kW0nDCb5dwVvaV2WdG1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMZt+iuO;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D26F606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D26F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMZt+iuO
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so57110311fa.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813531; x=1799418331; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZ31phn3/DyDKIdiJ/IVgopWde6vwWlJlGgmmqOwV6Y=;
        b=FMZt+iuO3px5jfCfAzr5MveSg6tAAGAtlCbaqZ4sM40RyLUxczOpOH9T0M0Bk0P+vb
         Cvp0AJ0Jqy01TlELEzCG/arHkHkHBILlipWZC9Wpi0J7q1+10So+VAv1u8+3eMpfmlBS
         i/8D1uVhdBMrJBzBTwn0qRWLF4SUOI1PXMJFbUHn+ygD3gq+RlsX9YfM9yyyDGbmcZof
         NdakMfzuZTXrsazQ24GDs1QuRP2YiQyrAQybDk2milMzG4wpEd/t/YIMYCHNnVj52g7j
         Pzz8AWUkqgVw7GiXxn6k/mqvLHTvnbRjZ5fYneS2Ud6yZ1mAmq/F5ExrxNx77madf9ph
         wTjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813531; x=1799418331;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yZ31phn3/DyDKIdiJ/IVgopWde6vwWlJlGgmmqOwV6Y=;
        b=VR2bQHcBrxqvXetSzni3NkpqNnk7b+RhXovbMa+kJzmg5dESCyp96aBxZtmIi6gU8q
         /gE/1cpVt9L10tIMcoKGe7uwTJw2FXtOPKiMoScy8Z1jGQxgt0Hi8Q/RBdDPGiRYlBwJ
         fKYjbLtNo13PvvrjaogKw1bENRktFDKROcYB5SAmG/lv1hN56b7QuzZwfHZn1KpHbHPM
         SNPZxXPie2f/nc8wdGhPskMxVOcvc6TvaKZfCtrI3skaUTT/aE6GVoIauYIchsgCOH1s
         A0fjqPXFwvMOKN2SxA6CjOSJDRVWwbK2IWXPfArjs6a/akjCNq2fO5lR6SJJTMG+t2Mo
         G5Lg==
X-Forwarded-Encrypted: i=1; AL+hErFmOiBvqUsmxvaBbA0hbmD4hmxRzeAu+bVgbIZokL2kZIXrnh2qwcbK/KmKrxXSmBqFaZrALmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUDJNqAdIPnxuqZgbdgKvmbBS4LDYAvNqMirGPcBrT+WN5HKXI
	6CILCBhq84L7vDq+BFNrDgNPrq9lwr3/0V5IjSBRJV0MNKwAFmWVmHja
X-Gm-Gg: AZFdTZd6eOBXB69CQKKGtquz2QveJN8/8TtJBrUNDe2/cSmpd/vGQdYbEnKF1hGZ4x2
	zjJhQW8KxA0ylLhzUbHQOtZ/DX2KfSu0U9hRKlw92PKAls/aawoX1qrl6tPXJh15/4REOqOTvqg
	zVnHbn8j0jCg/Q2HCpVgn0KZiSNxyFiN5ze8GP2kcFJtWCCIkFGNx7NZf54JrvrXRH5P5tUdBLi
	uxEuIeQECPpf+wVlj8yNn8PnhcQVguwXgnRzYs3FvjOAwq/55rILm53QySCIQNrEhU9teGJZhzi
	qmr1uDm0D8faadUYSNcrdwvkbByaVjHMI85BmXdUzQJgRfFmAICUPTS40FdO1bwKV6Jdt/uDc8/
	MY9BloRw6nYZp9YbGR0+mrsXLDFLg8uMSMuzSjsBEZZ1v2FFKh2g/XplhDwn+Z1XVFM1f77a2NJ
	jYcjlrFhqINYY4pb23ZFCBkq22PR0WG0vcnly3bjup5/jpWkLrNxMX3VrpufdvzoNXq+wzgpRA/
	2oBj85hbpjxIWvouUu4cKkTRFDwA6peRsHfACNz/tvNHZB0XnAu61muR6qFLqvISx/oZVpLtcU6
	ZmqK7xoGo+XJFWySo/mvtaRI5YzlIWN3UKtpQl7a3cQGFDICjT9idKQ6G1G+dgiYPsQ4F2+dIu4
	lP+2YXU+gInOZveU1DKtTUwEL0qggPib9g0xkcx9lKKfNitYsU7r96eQDtLhcMX5eZg==
X-Received: by 2002:a05:651c:2106:b0:3a8:bd3d:546d with SMTP id 38308e7fff4ca-3c25367e66cmr61910991fa.5.1798813530914;
        Fri, 01 Jan 2027 06:25:30 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf8e08addfsm84309441fa.0.2027.01.01.06.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:25:30 -0800 (PST)
Date: Fri, 1 Jan 2027 16:25:26 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: =?utf-8?B?w5ZtZXI=?= Mete Kaya <omermetekaya0@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Mahesh Bandewar <maheshb@google.com>, 
	Petar Penkov <peterpenkov96@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] tun: don't batch zerocopy packets
Message-ID: <ublds6gfm63cxipkhz4swehustkfv2llre2atk3wyzw2aip7ur@5lb7jbtljvr2>
References: <20261231141633.368934-2-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261231141633.368934-2-omermetekaya0@gmail.com>

On 31 Dec 17:15, Ömer Mete Kaya wrote:
> A zerocopy skb sent with MSG_MORE can sit in sk_write_queue until the next
> packet arrives. vhost_net_flush() waits for all outstanding zerocopy
> buffers, so stopping the backend at that point hangs in uninterruptible
> sleep.
> 
> Flush the queue right away for zerocopy skbs.
> 
> Found by Sashiko. Tested in QEMU with
> vhost_net.experimental_zcopytx=1, with rx-frames and with IFF_NAPI:
> VHOST_NET_SET_BACKEND hung before and returns after the change.
> 
> Fixes: 5503fcecd49f ("tun: rx batching")
> Fixes: 943170998b20 ("tun: enable NAPI for TUN/TAP driver")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
> How to test: zerocopy with rx-frames set, stop the backend after a packet sent with MSG_MORE
> 
>  drivers/net/tun.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index 684b9b86f..a72a42258 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -2000,10 +2000,12 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
>  		skb->protocol = eth_type_trans(skb, tun->dev);
>  
>  	/* copy skb_ubuf_info for callback when skb has no error */
> -	if (zerocopy)
> +	if (zerocopy) {
>  		skb_zcopy_init(skb, msg_control);
> -	else if (msg_control)
> +		more = false;

Wouldn't this remove MSG_MORE batching for all zerocopy packets? This
seems to fix the hang but at the same time it loses batching altogether
on the zerocopy path.

Maybe we can preserve batching and explicitly flush the pending
packets when a batch terminates earlier than expected (for example
stopping the backend as in your reproducer). This is not verified, just
an idea.

> +	} else if (msg_control) {
>  		net_zcopy_complete(NULL, msg_control, false);
> +	}
>  
>  	skb_reset_network_header(skb);
>  	skb_probe_transport_header(skb);
> -- 
> 2.43.0
Best regards,
Janis
