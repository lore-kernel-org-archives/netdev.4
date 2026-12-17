Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476599;
	b=FRGtbvHkcRuxm2e0x+fZWYLOnS9MGVyuHeUK2gG33ei+l9FgZCcTsy6nMz+RrKbTC2EB
	 x5UwzU6HiZURoonlYF3zJd1AFikZh1y76nnAN/pGiXvxpyDqpOEedy7fzSQxn3bN6v0Wo
	 /T72yFhsMbGDeFpwxIdtJNXsFliM9gGzsFezXcKHMBvwOguQb4USixlvh1ONZ9Uf/WDFs
	 O/CQWGPgtLcwmeJRY1rgeIG1EEumKW7qq6OGe26uF94zxEu8OCWOmjWre6QmJv8EDHKfS
	 wFkJh4TBZjRy14oz7btmGuBkjMZZRUhPDNJopSDm/Q2v3k0zsUn/5BerDj2BhJB9GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dJl8FJhOi7+ORxnBi8oOboPlgyHY/fGWoRVSCo2viK0=;
	b=2Eb4QW+BZ4T99RJZWbvr/S2nmSfK2kPN0bDEpCthxZc7E+1chkveldIUhZdob8M0Xr3t
	 sIFmrJusLguYpNWxfKsHYvBsVQBrknVriL4lIOYbtPMy/4jqoNU1Ew6o2l5jb8A9kYCye
	 SuVaOSMJD1SQiIvlzlKvGkmc09D80QU2a/gqfpJpqcPtZchYITmGAJm+2Oj7b3i2v69hR
	 3cH7bcw3cU0izXTM4khcvxHlZhkDqxf0CAHVLZpfcXu9m0RaBgAMpXigsNXDoDoJ/GEI2
	 WS6lB5otJ5YwER6K7aimRHMGSCbIqdPjM5Cewnx+FRH30VK8k89QXIcrDxoXp47ikCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p3W399oW;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A9E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p3W399oW
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so64297785a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476598; x=1798081398; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJl8FJhOi7+ORxnBi8oOboPlgyHY/fGWoRVSCo2viK0=;
        b=p3W399oWMgo0VY4ps0CUy5jLAC6rEbv6n7K64lbjAMrVXrpWhOR82gJNbiyvCRbUIm
         OuLshJPdbwK8PoXJ6Ijs2m5baIETgdUe6HnSGqEG+KgkyCHVNc5oSipFB9KlhyMekQhc
         KYMsjpl7hC5WqICwmpOwC3xTSyNkvWYLSasEFJNurHH5Eq4La4qw+xIoXjRFTtj8aZ8Y
         U568a7ClGySNKmtewhshif3L3zPgz/XCnNzeAxi/ypX4gBPWI0GY08OBEACzhLhQ+BZ4
         6QzI8TJpsKwypD6LiHblHuY8ua2U5FYayqI5+tNc8R3X/DNpLsO8YUDV5aG97BxHfAdf
         GfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476598; x=1798081398;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJl8FJhOi7+ORxnBi8oOboPlgyHY/fGWoRVSCo2viK0=;
        b=eOAS81F4+Y3NBF12jvQY/r6MsOXyK62qAAcMz07ltrJN1/EIkEntjmtnx3rFF2j64v
         yTQi1VYxHt/fBeRbMO+NkFq6rtDO1vMKcnO7g6LXHUlJTIKTMBgOWLR1f1pXy+BMwzks
         Zwc7sHisi2rnS1GGKupMhhPFj0Gj/IS42GL1UzFwfQJX9FmbaV658JKh7k1SvMqi4mgO
         fqYOFhNERtRXoVOSA8AqW9ZsKB6eVtMxnZwR4vX8pEkFuvib/GhqIsdZdfSc59lDjCIe
         zjSuFQerKUT+flOGI4R4umMlAx7AHaTS+ZgJaY26134ePh7BgktIzokma/vbDvzLRRhs
         ryqQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ9aJHsGOubUO71zbdZ0ATavjluWZ0wZSrGU+uhmrJ0gzoCBlV9DnjT2++LdCpuvuXpJaxenM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9TFgIpvFFxOF395oCgc1xyH2jzGQiuWZkT3zZP7INamW4AAHc
	IuEcYr1ADS1QYZS+ANWgk+ddjvmhQO1X3q639eISW+KA2RrClIku3Chp0djarRzjVBO6lCf8kqO
	b8RC6PfEKeg==
X-Received: from qkil13.prod.google.com ([2002:a05:620a:c0d:b0:94b:990:47de])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:aa10:b0:94a:7e2d:e0b6
 with SMTP id af79cd13be357-94f11ff9b8cmr50687885a.37.1797476597821; Wed, 16
 Dec 2026 19:03:17 -0800 (PST)
Date: Wed, 16 Dec 2026 22:03:17 -0500
In-Reply-To: <179739371847.2042252.6746823699297904987@mediatek.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179739371847.2042252.6746823699297904987@mediatek.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217030317.757857-1-willemb@google.com>
Subject: Re: [PATCH net] ipv4: protect skb->dev access in ip_mc_output()
From: Willem de Bruijn <willemb@google.com>
To: Qian Hu <qian.hu@mediatek.com>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	srv_heupstream@mediatek.com, chuanbing.xiang@mediatek.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 12:01:58 +0800, Qian Hu wrote:
> In ip_mc_output(), skb->dev is assigned directly from rt->dst.dev without
> holding an RCU read lock. During concurrent device unregistration, the
> route's device pointer can be replaced with blackhole_netdev and its
> reference to the old net_device dropped while ip_mc_output() is still
> using skb->dev.
>
> In the multicast and broadcast loopback paths, ip_mc_finish_output()
> replaces the cloned skb's dst with a loopback route while keeping the
> original skb->dev, and passes the skb to dev_loopback_xmit() -> netif_rx().
> With RPS enabled, get_rps_cpu() then accesses dev->_rx on the stale or
> freed net_device, leading to a kernel panic.
>
> The following NULL pointer dereference at offset 0x48 was observed on a
> 6.1 kernel during concurrent UDP broadcast transmission and AP interface
> unregistration:
>
>   Call trace:
>    get_rps_cpu+0x48/0x244
>    netif_rx_internal+0x13c/0x174
>    netif_rx+0x4c/0x14c
>    dev_loopback_xmit+0x110/0x128
>    ip_mc_finish_output+0x80/0x138
>    ip_mc_output+0x170/0x308
>    ip_send_skb+0x68/0x100
>    udp_send_skb+0x1c4/0x384
>    udp_sendmsg+0x7c0/0x8a8
>    udpv6_sendmsg+0x1e8/0xb74
>    inet6_sendmsg+0x5c/0x7c
>    __sys_sendto+0x178/0x1e8
>    __arm64_sys_sendto+0x28/0x3c
>
> Use skb_dst_dev_rcu() under an RCU read lock covering the synchronous
> loopback and output paths (including the ttl == 0 early return), matching
> the read-side protection added to ip_output() in commit 1dbf1d590d10
> ("net: Add locking to protect skb->dev access in ip_output"), and already
> present for IPv6 multicast loopback via ip6_output().
>
> Signed-off-by: Qian Hu <qian.hu@mediatek.com>

This patch targets the net tree, which is for bug fixes and requires a
Fixes: tag referencing the commit that introduced the issue. Please add
an appropriate Fixes: tag (or retarget to net-next if this is not a bug
fix) and resend as v2.

-- 
pw-bot: cr
