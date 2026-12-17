Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503530;
	b=juhH7Nwsk6ru/OrJgCZTsiI2aqljO6B0wXjY6E8MsIzLv44rp3WCyBO/DLTShA3F9ztM
	 IProqLMbSpoEf2PIz6prYyW7Jjb8qc4eV7Uw7liYL1/WPIP8N+KbzHAIqOAPmGybeSous
	 4HaC/mcNmZ7+92V3kj3Onw8QKGdPAGSywjGhz4qIhTg9bko0JmJRdePB3jE981dZRIvhc
	 yw7kGY25B8Iz5cw5PWmWJCsW8efqY5/wd3Q1p6sIz52AHqZO40CnqUdQ+go7AFgzr0PBE
	 h+Uru1MYM+o/j9sWsoK35Pf1i2mdEiq1VVR+aEnEpV2qwWsZiesHr5E0js3eF1CelpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
	b=5szOUSNV7tdWQcscHBoHp7jZQBHPOB7q3cZ7Hlv6DHhIjs9eKdUZ55lwOdOp2pXBkFS3
	 IhswUT4AEEFtjI2l+udx+woEs6Mkpn9ncxh4pyElxwereQfHA0evHXy0xRuhiIEiHdTpl
	 3USFtg94FHYzlwEbAbPlemz0dYK+ChjkIHGyMu3zKRf7CoZuIGm1WOy3NtXA3TgUvuADy
	 dHp+J7+uCMQCLXhcwKz0r+9rNUrAdAUV0kGpLRrccjt92yd1BSusgKdieiVF7s4z7TF/4
	 7wQziXx6btEjg4xVgN7mYFw8wzW7HVZ71kUxfvN7S7Ssvo4EgmtaG59JwrdqjeijO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA6D606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA6D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec72108a00so209258f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503528; x=1798108328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=HMitIuK0NWKmLK+EKl2iWS0O+e/WO/2lDEsWLRpA3lRa0TH1E4wYreAJF+Ts98Uill
         kB0Eajy2I2vkq1y0NVnExVrqAJb226EWeU9O1UIZO1DLtwspjXjU9rJqvZqfNtNLwtva
         q3Wz5v0L22vjm4xPsKaTM/EoeLY8I2YGTBu+KEcRnXogGXZ8waaMz+Ecxy1Y45Bht9oJ
         mEguQ97zbSQ4jA01GSeP5Ilvq/0yzrIlgMwzfDAbAwNpxHuYxeOEDRGeYfbN7kTJG4jk
         CSj87kDgn+MVqzFlybhqOYLIUdGa/j7r/TYyNqA+P/1GzI7UUejdFbvxc4Ou0crJKLzH
         BItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503528; x=1798108328;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=OH0QcswfSb4EhhgFx+d85+nBMdL4PfpFFK08Nrvi1L2UfghGQNR3Em8N8vM7mzi5Rh
         9DDHIgtdy3Y4zlQs6lhnadwWqBf2hcvR7pkeg1TOMwIjQkggeOBRtLVpYezggPYHf/sZ
         EQVkgIFVJd+oezwtn3ZX2mn1KdF9rmTO76QzWp8yZrWObAk2fRArXO59EQp3HrlReAh3
         K2rtq8cMaaWJxoS6CwgkZRen9sik1lY8bFRhbHyCYXsYZieES62bd+HQlN2I3hm4y7FR
         JS3i6U9EuYSkuCO5kRaryZHIosIjzfEOuL2axEnC1AS5M4uCtsJSP2XkLx5gxUJ5uo1J
         WB9Q==
X-Forwarded-Encrypted: i=1; AL+hErHQr6DFNFQcKUZ0j/Vsbq1LmVB7kZksU+efQ1d6N6yDc/v79uV1KB8NRbinCTQZ+JfpA+1n1m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOH+1yBkx/NmPOHOSjcAnNwRlUbMGDYxvRvZlsIXyNX+FmtF7D
	llcWBxPLK+W74xtyLy7j+lKLpCz8x0jVqwetI++w8Son1hbc+hq9WxYW
X-Gm-Gg: AZFdTZcwR+nw0NVWVTL3zQFiT+hranNAbzuCRhB+ukF6iuuK5AMroKR53a9qxZq3rEe
	JyFhrq4NbEdzwztFcpM7tzfJMDtSzY7E71bhNM6retXwvPXAhIYF+pt9RcafAOGIiLtN0pkIdG4
	o5BThpscy/HvDMueQ7lZnS4+0atQxrsRVJPoJ1suA6emvSW2AVQ3O5nnxCqbCkVKgPtFae480RQ
	p7q+6BWDmr8Ie6vjkkKVFJb78AZabBTaC+8YD+v7s2tlidPHrmViY67ktjmcm9YS2hkiVLue5wL
	XWfbM7d1Rvw4JPhLAGmHVSTlgJAwAbEWdRWQi039UlGVDIjnt5Z02ZnneH85R4RsjwEUPzVkSwQ
	k0e//G/Omon+Ot2YUC9aA1eQdwNia6V5yDz2Cw0hRBPqubZ3o2VK+lMZGir+Xj+HHBjbu1y+hJA
	XCNmQGzSVgZG3LZNVu81IcCEt+RTamoXAdGLNDdobFsCO5KK3QfejTiS7hhcuQXvpoBVG9yhqZt
	E7nonhi2nQdYofVmBBb57ka8KpERkpgvQDW61kicyNreTZd1cNFpsEc4/arNxaUTA2UGHEtfRW3
	2oGMu5IE1iB0HmUfFYO7f34mfGHpnMGBw7B2ycf827o/kTtSZz7yAqVHb0rVw8yuf4aCpVigbAu
	GG+oenBk0MMZQnWWyQouIZzGJy3PBcgm7
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr22206545e9.4.1797503527930;
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm255897575e9.2.2026.12.17.02.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Date: Thu, 17 Dec 2026 10:32:06 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jiaming Fan
 <fan.jiaming@hotmail.com>, Willem de Bruijn <willemb@google.com>, Yunjian
 Wang <wangyunjian@huawei.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217103206.556b7e76@pumpkin>
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 23:58:38 -0800
Haishuang Yan <yanhaishuang@cmss.chinamobile.com> wrote:

> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {

There is no point using unlikely() there.
Not only is it already an error path but the compiler can't actually generate
a 'fall through' path for the 'likely' case.
A 'likely' on the !err check higher up would make sense.

David

> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777

