Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844001;
	b=sw4nz65CRcJe50CYYRZBy8XDyTzUFCTI/QPQl4a0RFH2Yb6DQsPLQYpPb1MBHH8jWW7d
	 G0laTbcSjyvRKU5FNazzbh8fxgUO44+LJ6RXkIfJkvUtVh20KRgIyoM6FoPSowVk3MUaq
	 Huxkh+HAjX7VsoCsvDKWduBBbnCtEZcThBpYOyUgoCTqCbYsMJ2ZM43HYQ5w5B8dxw85X
	 aDijB1b0Zes5888/X53tI3Qj4kd54rvscXpDx3WT06hTZjM3sBRJMYENdYoM0eY195oxx
	 ttsy59AeE8NCBqDup8Bq/uLLhMJqZE4HbLs5d7C+D6ehJdGU6poroSYELIy6JB8cXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NqgCFJRg/lm6b4K6keuF5CDwZoP+0Rbm/yRNynTE2XQ=;
	b=1LPMr9m1f1W+r2hg8WaMZb6c/fcYmXlG6wUXkn8m+iZ/0kZSg8IKFvZEfupjRvCKhBnM
	 Wk70oFrtJsVcQAPea4cgYexQz1QzuweNKsK2mWcD7eKEMgQRQgoyOn86nAtgSwfcyLiRM
	 7SxivhnbtK9nS8KSUgIdtW8g3ftmycYJphjZcQn7nZPc/ukzsYXsARsadRlURkIe6Zklo
	 mrPTGOZft/zj0A6HmCUGqmLejh2w9LyfatyXP8YfDAXlg8FjLyp2jgvdyuU0cJTuadxxi
	 zks91CMe0ctDVuJScT+dWEe2PMzKvx6f2Csndidfg98Q+MEz1tCDSFnB77C/vKT1Atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/F9Fb2/";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3118606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3118606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/F9Fb2/
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1759559a91.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844000; x=1798448800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NqgCFJRg/lm6b4K6keuF5CDwZoP+0Rbm/yRNynTE2XQ=;
        b=S/F9Fb2/L9jJfszltwAWeEEMy1k+xDte6+rVShtqv7BGGbX3OBRSl5jeTyKpa1Q6Ow
         UyBTfX070tcIrXgOYBWF5bDsNoMn4HYzdA3neasc2p9AXYfPuQHWb4BHLAvENVTMH6VS
         kY3JX0opn/fIy06aSKDzaQurPzEqxTtxjrvzGu558P2SGtt8pMbaHRo04gy7LPZM2YVs
         KN1x9dWexaZbEv/kZLAPy9g3vSUoCMBHAJtPHW7H2M7a2GnoQU9s14I8EpyAwfsY/rUr
         LpR0URhIIMmgJlrM4CdKHv+9nrZguD30sDsCucmC44y7zVrcRNV0LncCjxtLVWWnU0yP
         Hy6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844000; x=1798448800;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NqgCFJRg/lm6b4K6keuF5CDwZoP+0Rbm/yRNynTE2XQ=;
        b=elx7Mv50hq5/QFT+QX3ac6ZNWwaiu7NwkameAAABCXBnOw2zgyVHW5PQJtUe8+6z7o
         9q0TCfnWSI8Onm2jGrjzJE728eJvhBpq+gthZ/IQ7TNfHJxKSrr9gPFLmBuPEhqsjZgW
         aG21v0apJCpnx42vjgnR3Ds4dE1crCce/fqmYX7ysqorbjaiuhZyguGethhTRHHPsbdQ
         ofN+kvlJ291yCu28xcBJcJbSwMiyQMAMRHmWXxLVVW6yzvOgZhMt1XhD0rGY8y00IGBC
         +ONJhokKPM9vVxjYQCeuoSoC+upd41MxL89LjOgxN/75/5cOCYenpxmzuGUXyNJrIDLJ
         km5g==
X-Gm-Message-State: AB4q+uHEi36idS7yE0tUHdiCDz/av8gb+dTukPjF8aGwLfKg/UnXCG0m
	J6k76W+e4ktuOolUW9MUSaRCTUh9hTm0oj5ofQIO6+tXJCPsVJ4xCckeiAJ/0g==
X-Gm-Gg: AZFdTZeavsnlWy38rNH3QXnvTLuKkgLJjrF8yjAzW9gKjyzRr7TUc/jvmhUtyA9WvUK
	xN+SnjP5taQEygpR9vV4mssbk6fnXUwaNs/EWfC3AxxI0NjADSJI1nl8mJib/jR+Z3q8nOSuohf
	7qlpoXrmaQktgWHxp/Rri153F2YJCbFB67vjDg9e4pnQwf31xUtfWSWfEiBgG32AEOpXzQLtiVY
	lUHsQukuYm14bU4HwXprKOGWQnJChjpMGYUXnDAsj00ZwZg6bMuP9i7BeEnE4XHGL0EtRR+/+A1
	icGyophZQMtD/CF/xGBedpLBk1g+1FoxmAXCyMnSJOqIxUg2lXhWLbyR9XZjsxjyyeiNbI0Ykf9
	NbmAeg1dY8Q22v2SySrc8zXOfJyM6JWxjylUi2k7HmjVhTsBeFh0DgadSxNTU3fvx+Ufo2GlwbX
	CLLcJIS7LRtc4v9kPOccYMWep29LRQ/aWgEedXcLid2gQROLs2c+pZH0nAzVjHhJKma+8RVmXjO
	4KN2qZOMVezNoAC87rY1VuXbDOyE2Ny4NaBNDMdTn8BaVq4s0+UPyB702Elvi0KbwbfswsFjyNW
	JI7o14JS+XKH45kWDaP9G6CMeK4gyBlNDRn6OWaLrYjS6fz2Dw==
X-Received: by 2002:a17:90a:38a6:b0:3bb:721d:d69e with SMTP id 98e67ed59e1d1-3bb721dd6f9mr1941168a91.45.1797844000169;
        Mon, 21 Dec 2026 01:06:40 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm4892373b3a.40.2026.12.21.01.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:06:39 -0800 (PST)
Message-ID: <ca31d880-7ad0-4432-9a6f-ce6e4c1dac0e@gmail.com>
Date: Mon, 21 Dec 2026 18:06:35 +0900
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
Subject: Re: [PATCH net] vxlan: fix NULL vn6_sock dereference in igmp
 join/leave
To: Dust Li <dust.li@linux.alibaba.com>, Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jiri Benc <jbenc@redhat.com>, Fernando Fernandez Mancera <fmancera@suse.de>
References: <20261218115225.320275-1-dust.li@linux.alibaba.com>
From: Wentao Luo <luowentao077@gmail.com>
In-Reply-To: <20261218115225.320275-1-dust.li@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/18 at 20:52 Dust Li wrote:
> When the kernel is booted with ipv6.disable=1, AF_INET6 socket creation
> fails with -EAFNOSUPPORT. Since commit d074bf960044 ("vxlan: correctly
> handle ipv6.disable module parameter"), vxlan_sock_add() tolerates this
> error for collect-metadata devices and falls back to an IPv4-only
> socket, leaving vxlan->vn6_sock NULL.
> 
> Such a device can still be configured with an IPv6 multicast group, and
> vni-filtering devices can have IPv6 remotes per VNI. Bringing the device
> up then dereferences the NULL vn6_sock in vxlan_igmp_join():
> 
>   # ip link add veth0 type veth peer name veth1
>   # ip link set veth0 up
>   # ip link add vxlan0 type vxlan external local 2002:fee1::1 \
> 	group ff07::1 dev veth0 dstport 4789
>   # ip link set vxlan0 up
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000010
>   RIP: 0010:vxlan_igmp_join+0x41/0xe0
>   Call Trace:
>    <TASK>
>    vxlan_multicast_join+0x72/0x200
>    vxlan_open+0x9d/0x100
>    __dev_open+0x117/0x220
>    __dev_change_flags+0x182/0x1d0
>    netif_change_flags+0x20/0x60
>    do_setlink.constprop.0+0x314/0x1280
>    rtnl_newlink+0x89c/0xc90
>    ...
> 
> vxlan_igmp_leave() has the same problem. The transmit path already
> handles a NULL vn6_sock gracefully; make the multicast join/leave paths
> do the same: fail the join with -EAFNOSUPPORT so that bringing the
> device up (or adding a VNI with an IPv6 remote to a running device)
> fails cleanly, and treat leave as a no-op since no group could have
> been joined without an IPv6 socket.

This overlaps with an ongoing series (v2 [1] took the same approach,
and I just posted v3 [2] with you and Hangbin on Cc).

Failing only inside vxlan_igmp_join() leaves two issues:

1. In vxlan_multicast_join_vnigrp(), when the first multicast VNI join
   fails, vgood stays NULL so the rollback loop iterates over the whole
   list and calls vxlan_igmp_leave() without vxlan_group_used(), which
   can drop active memberships on a shared socket. vxlan_multicast_join()
   also leaks cfg->remote_ip on vnigrp failure.

2. Rejecting only in vxlan_igmp_join() lets newlink/changelink install
   an unusable IPv6 group, and on RTM_NEWTUNNEL leaves partially
   committed VNI/FDB/remote_ip state (while vxlan_vni_add() still emits
   RTM_NEWTUNNEL).

v3 addresses those alongside the NULL socket checks. Could you take a
look at [2] instead?

[1] https://lore.kernel.org/netdev/57fbe990-2291-4680-8434-0aa6900062da@gmail.com/
[2] https://lore.kernel.org/netdev/7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com/

Thanks!
