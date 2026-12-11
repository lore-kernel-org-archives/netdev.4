Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797028945;
	b=Chm2+nKzIPzHP+OR6tZP638d8cBZ5zV1a/whiUFY5qTnnm9Ngf35/cLTmG8aRv+U2FC8
	 FXDC96a6w8a71uuAAZ9jS9hKwlMcmclpAsJsFQ9S7DEdU1ozwP74ZhATnsy79E6aDCedB
	 KXi0w3iKN5dCW+nWEfja1EGOfNvdiO0KyfG2Tv8VwUOIcAtm5hJFHTeiJLAT29x1DO2n8
	 bauEIFi5a8tPZEiU3zX0lnWRST0AUJSPngIfcmBfzEBo9w6RRGFQwxqgDfRDCQ2dSXEiK
	 J6sCt+oWh0uqEW5OBK89dUmq6ZfBJaRmODHH6TREZ0tYa1CV5MxtKIZTxnn5XuvEKmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
	b=nKohhAU6sFL4bSN0a7ESEGNt6PHuIeDL6jAxdOAk3ggNV/k1vYkNtKU32WhVWGlpsDZX
	 HQ7NAPEBlj1kWf6/t3yakLKcjhxyyqDv8WDnWEQAzsHxuShZBJOCysnkFjWlpaX1TIKt+
	 Gd5zLA3QEe+yEq6y+CaSbIStt0vyhExJQ4qIWd29HF5BxEuNYRJbCY3poWdzmEKnJ7Q0C
	 KwK0nXvwTz6NDqQqzj5U8NT+5K6UZCsnF3o28h8HGlAHuEDYjrUys6bd+EC9jSTVynQOQ
	 00QRUf5iXV7FOqbM/Q9VG7/aER77fVhvhs66ZNEcQKI0ITAgbAfcfJg5g8M1i3/I8BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G;
	arc=fail smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D462606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1314514d50.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028944; cv=none;
        d=google.com; s=arc-20260327;
        b=isPbIad7GcGEyMnDmdesDqAEgtYsmcXhj5lLi/Cv+lRP6bbViB4EpxUiwOSJnApxGT
         70qAsnYKQcwuiAVNrVcvLqBHFiy8nyoiSPh84jqIrDFKG3wIzcsHyikz45miUtrd74ZJ
         bMUXavQjddS6CUueuxGiXzJq/Uua0cw5Ok492J2rOnhehjMdIpg94WNDs0NSOlabaS3j
         v7nc/og0w+0NpRggOASYSmk2rHWNZvCY2EZBLp0syI8O+WHR4KZYE747IfHP2Dz3iqS6
         98sUudazSCeHbJO5yd7potvlrS+vQgn83ZLGWpemSshWgJkLcCVHXKlR6vylK4DSI2XZ
         tuUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        fh=/o0YQuTkq+rP84j7ZR19VelMShCjx7e10GhAjgJrB/Q=;
        b=ZUqR9LQsENqOuT0YPcIyIW3qrSXfqWEUmcPnN64FVmykozj+xZ/OUk5/G3U02hNcUs
         lZwv9R/7g33A65XaTg82v5VB68ecLVUKdirpvMnHasnmti/Jv3+3oRINR15HuzcvvZ7W
         HDAwv3lwP9gKmYoHyYMNyTI00KSwsIPc5p9RzlES/ZKteD2vYEJc6NTpnpYTgBp+OQjj
         9r5JZAkFPo3lJFKArQX+Qp5Lna5JDAB06lxyBt9+sDc6pHN4qOSgsEnoR/qr2kdpgnJs
         1Enr5QH2ouctfVgpQWXL7+K7RnozBpvLP/r/ucO5MCTpDM5cDm7sYkxWK8cTgp1NMdx9
         npLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028944; x=1797633744; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=E6ApWp6GLW8PNsmP+pq8qHIVUetyeF1NE5xJGkuMYUtri/PGo6G0kfJ5yssHA7KNoh
         5+Z2SZT0ETik/8yCqpA+g5Z5BVmlr/+FnZ4kOL3JcpzVsIYNwjhHlpOCUPsn6ndMB2FJ
         ZSlf3kkrJvOaE5BgfLok9ldlk4JY9J0FAqt+mI5T5SJk34rf05GBvymA2BZdO9ys9t1r
         9+sJ26e2i9XjT1P7frFag+o5WlykH+4XjJoLOcUUd8FrYpl1xcaSYEMyg/K9tYkB7f4F
         uCG0yOSJaR+tvtNFiKuDj1N6jDnvseFD9SYeIw2+tDHVPyq/DuHm6mK3u+MKv7gF2sWW
         SZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028944; x=1797633744;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=tvWBJbyfC8keBEXB6m4hG8c2+JnGdXou+vcJZUniRwVAQ46lxphEq2EGiJtYpqZbCD
         Rze7aoj7ScD8FAC50rjA1RF079Un0ZOMhUgkJme7oJSlreDaxn/0839hwPbp9j0UJ07c
         hQFQOBIBCqbdcgu2bRZCSvBB2LqVqbzyn+YoGIyK7x6oqatj7QhXyaKkJknWmuLMxPnK
         vl8Kck+knQkq3GMMRPIbjYWFqW6x0U5ppMnqPLtSxcM9ajXQLSriLxuIPxMizYjKLKfn
         qkwvVNanN45ehSXiqcr+498VVSk/mharz+G7adz1yevn7SMTobcn+e2mOkHaKsm9Bh+t
         urxQ==
X-Forwarded-Encrypted: i=1; AL+hErHKNN73uplVt0/MM+Tm8dn7G+0JNk92iggK38NIYJDdIZtbmPG5GSQO3D/23d1rwuAfgVnqcD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBYePXf/9uu1SIR1NvNIkzPAzrv6FEMbxkp539WS/57RlGndYL
	qHc2QmcXk0rxtVWpGZm3ERu7ZmHdZVPNOobDEpLCtwqBwDgA4kUIVUBwwSak9irHvLx1gig05hp
	9vjk+lho+LvoduUM2LgueT2XSk0C+CqE=
X-Gm-Gg: AZFdTZf8wkASj1YVT3647XJxtDVF+KEnRz/MJ/GGuAkIXIFc3M2Ig6GXf7bkGDxYAJD
	6YitBV4OSilN5jwlNJ8gu4qSCiwbAl7oy9swwrzHaUrvM+/MzFFrFC9BBl6PFe4pGgWhdhoqkDq
	j4xbapJGHhSqFTWeQTp2Oi+wAH5PjSt+PM0C5Q4mS8IXda3jzchLdULWMFNDZJh0H/siTlufO7a
	Mn1kwGo5r2Jt/FMCnrOxYBXtE1/fL0Fr/v8Bru45R2aljLGreyFodIoWv6DyKEiZbrelfkEtGr0
	gqmiltE6J4LPRi0wBwF4/b92vQz3YTYUJPgaDkJF/jHokQh/VDlIAAMVKnRr0nEet0qMaEhVAcC
	uXHQbZJVtWYq+FqT0j00nk2YjorrYYnKeCKFLuNB54ufngEjiWMvqqdx0rozWbdrc1DB/278tVg
	umiF03gTWYCyP0reclKQFbHya5VmvmioH3y5Kg11oslCanrh2xtg2bHgYU0l8gyklaqANS64CxH
	QJb8qJzSFG2f+KqKdFOHw08XW5YcotWGWWbo21S+w==
X-Received: by 2002:a05:690e:4388:b0:677:cb43:4b3a with SMTP id
 956f58d0204a3-680501e6c22mr1195586d50.156.1797028944517; Fri, 11 Dec 2026
 14:42:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:42:23 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 14:42:17 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 14:42:01 -0800
In-Reply-To: <179702839082.3307.10475762083942759217@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <179702839082.3307.10475762083942759217@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 16:42:23 -0600
X-Gm-Features: Aa3M54pWaaJ6EFO8YKqyieEcsl763WxegkM0Y916SH77rD7mUcT941C91aXYfik
Message-ID: <CAKb52UT4dMsD2Vr9UiU0N1LN6j6OdWOkhLfJ0a939xL4foP8Eg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
	Alex Guo <alexguo1023@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

I found both issues by code inspection. I tested the fixes on a ZBT
WE826-T2 (MT7620A) with the board and DSA patches applied. I don't have
a pre-fix runtime trace for either issue.

For 1/5, mtk_poll_rx() used the descriptor's L4-valid bit to set
CHECKSUM_UNNECESSARY even with NETIF_F_RXCSUM cleared. With the patch
applied, I toggled RX checksumming on the conduit using ethtool. In
each mode the UDP socket received all three valid IPv4 datagrams and
none of the three with a bad checksum. That checks delivery. I didn't
trace skb->ip_summed before GRO or observe bad data reaching the socket.

For 2/5, mtk_remove() called mtk_stop() even for a down MAC. For an
up MAC, unregister_netdev() could then call it a second time through
ndo_stop. Each call decrements the shared DMA reference count. With
the switch driver unbound, I unbound and rebound the patched Ethernet
driver with the conduit up, then again with it down. There were no
refcount or phylink warnings. After rebinding the switch, all ten
pings through the WAN port succeeded.

I'll make the distinction explicit in the next revision.

Thanks,
Gleb
