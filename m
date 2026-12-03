Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280269;
	b=SOtrYZyd7CERkJ9VP6N6OtQSajX8h9UTjLZangCKJ82Kv60+CNXj4lcAMECo04dbDOi+
	 UGPYhBICe7+iG3+eYaq811P+FZNrubCplQWfeGXE+XTpaqJ8hMHB9AF0BJ6k5frV7HFSH
	 Epg2gKA7Wxx7rHICV6DLAxkvqzH85M5sLzMOgjEonv4eBIwXx86243u6kvR6OdiD3Z9N+
	 yxpqrgD6lXqQAuzM5k6UiJejssKajj4MxzLxwXALEfurTHNIU1iv3yoQCbAvt88k7113P
	 4w4BbkT4+NRdYan+7C1A8mp2A07MZEvgzNTOOE3W9D8Q48/+izSODhiwrJA2fkJfA5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GsyO/GZo/xPziXfsD7XYEMiV+wZW6EewD+8XIWKTwIE=;
	b=eJUygAAoD99xxWMSW3IzrPYUmmFCT7VAyPvuHUZwMVoTt+DK/JopNxfdlmujUwWKT0xP
	 JcnVHIjm+gIzER7HTpLt66NbFEnxJ7YUd6wxdphnJvsUr69wct49zYaQ2+V+iPpl3hgBc
	 9cknaM/smXn9czeG1sGH5Yoa4dGMQAN7MZGMl4Ngha+W2HWpwOcpngtK+xACuy0alH9tI
	 VeVXuLAhHgRRbYAefHFiuF9m0WbpGTASmA53An50+c1e/RKnTZvH5tXaD+WeUBwlJtsf3
	 VsFLutCUb/nffH/DVVWo409yu+3EWXCn0pOGbTFJ5I5LXuBtZDakZ21Tv4cksr4F42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I00lnobv;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989B2606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I00lnobv
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6767d92cde6so15081868d50.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280268; x=1796885068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GsyO/GZo/xPziXfsD7XYEMiV+wZW6EewD+8XIWKTwIE=;
        b=I00lnobvcDCLn2+QUtHYatFw7U0vb4qXbj8B2jBHMFkJgrNVE/6S59LEnw6iNHlfwn
         XPTIltrV2xKtBygczPrGplX2CRDRGDDaiZTzTm6oeNBgWeU9nSHUOHMhKYy+EBxPgsnY
         TPCwlti7527D0likRisitwkIqIkJ4hiHYxA+qfl8HeDxOh760wlA+Xqqj15CtOgLyFzA
         vq2brZk6j923r4fVqEolQkiIgFEGwZMuU+9oy5U+cLpbwU4pznCt+xQ+Yngc7uZp63R5
         2naevLxs/geIyODGFQ0vjUidc0UmBtp770F1DSaMxQH5OLF+3POVF8V4+gC3iupde0R6
         SnGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280268; x=1796885068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GsyO/GZo/xPziXfsD7XYEMiV+wZW6EewD+8XIWKTwIE=;
        b=aHxZoQ3N/wOyxpsKll/ytnmonxHvxIORjsbQ/vxFUDPQpXJhaIhFd484J6jTBJfto2
         hEaNzuC9ocdC7TsQKEpHCu4WbHITIm8/wfIDwY0QjeYL0gyxhYHs6YCngF8LuQwVZmoT
         jtLiSyN4nOnXyZGTpozgdxFuueb5Oc3UFRDTLrOP9FWj4PfJ3ik5sNGqdKWaXIWZO25S
         vCq7IKMM3gGdPYz4016M2hxw7dGE5+hYSR/K9eh9qi8PRf2NmrC2Ml83rwiapxj4taTe
         xCn4LM3YY8a+0yoe777pKv18Rsg4fmJE+HuS6kfAETetsiMqIbPk9eFLpemIS0nLRuz+
         myJg==
X-Forwarded-Encrypted: i=1; AL+hErEHXop0QL7lzD7cYBRL7u0g+XFpLJVBDR7bvX+6IV+qDOoQOTG7eEoaRBg1fopuyVJf1qYFBmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tNTfVL6RohZ492WP9E9E9KdUO7NC8fuZ3GJpMSNI6AW06/MMm
	f1etA6wA5hlzJStb2wftunr2a073AHHXtjwYzcho28+QTj65neul/uOi
X-Gm-Gg: AZFdTZfiu8dEefdFFQ9IavxrhJKgERmyT5exs5OOYiEhHlt39e7S5OVSGG/DZ41gzWo
	gI+kUW2o9vOpDWHUet7sNnvdzcVs4OQOwDCCA+0i3ejgU32SvJVHa8uJgs9URbXcVWlsLTMvXE3
	9Q2WlbIAGvJNspIqE9S5oqERoMbe+Om/sIXUkhw07uO/9/jt9QMdvHL3PTHZIqf60OGVjK3HgQv
	RyURHsHXdXe7LfWvisj/JVtLSnmhiUCWTEGWEyhOr3lTmbV8CiTOdpC9RmV3HI9xuLkm/hw3dXl
	hggiAFtVEl7GcxUI2f0FSDAvEsgwK3vumWUT565SCLFl7ZIpTpbmx15+VmBuk/Dafg/251DEnux
	u4DFBHaU8ef2kKxdj08TnmFr0U8KXBaxcVxI8mFo4LyZHaYgcPUQatrZAlQ7UQ1vgJEbEKsuOQu
	GT6Hf6S/RtjoAfbYQoyirz96ro+rj3IWETzORF8ZJI7FqoD3ufKjkUUkEuHjWQ4QSh3cx9I7Ob1
	K61BXexec2NkE8VJqPlRCP14iQvPmcgpANam/CIFbImO5zxb+WtiQywBtIQs47ar7jecmGMjVii
	IeZ4pynECl2+rNm4sdiB9HXrkpYxJ1+zy9CEHuUm4reljTDy5FEVPg==
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id 956f58d0204a3-67df43cb8f1mr21328902d50.17.1796280267846;
        Wed, 02 Dec 2026 22:44:27 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67ecdef2aa5sm495977d50.3.2026.12.02.22.44.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] macvlan: drop the conntrack entry of broadcast clones
Date: Thu,  3 Dec 2026 01:44:23 -0500
Message-ID: <20261203064423.77562-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179607207068.562302.5326868635249894085@skku.edu>
References: <179607207068.562302.5326868635249894085@skku.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 1 Dec 2026 17:04:20 +0900, Kyuwon Cho wrote:
> --- a/drivers/net/macvlan.c
> +++ b/drivers/net/macvlan.c
> @@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
>  	if (local)
>  		return __dev_forward_skb(dev, skb);
>
> +	nf_reset_ct(skb);
>  	skb->dev = dev;
>  	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
>  		skb->pkt_type = PACKET_BROADCAST;

I reviewed and tested this patch, and it is correct for the case it
aims to fix.

While reviewing it I found two other places that deliver clones which
keep the original's unconfirmed entry, macvlan source mode and macsec,
and sent patches for both:
https://lore.kernel.org/netdev/20261203063745.75353-1-juanagusnicco@gmail.com/

Reviewed-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Tested-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
