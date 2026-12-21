Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843286;
	b=uyABXCU5YCVpJW+hyf5a3XFBQ+VR4CmYHYZo+R6LKcaF5SixqG770YWqm3rsZvXYl9y/
	 pXpNuH4GnKFmd6auNZCtU3h76+FbQ9C48lRNSJ7HL6FB3DE499txSgNsj+GGjEfxmNXlK
	 wdPsgikhZOLnIhcnK5ZyjQdwIGpLB+MNffTv8J3nDqn+14PNbNQZokA8ALtuTSCEZ/o/Q
	 LwZDHnrAi0ljovIlPZYbAibm8AtAZ6Rd0FBiHj3TAWNH9/kwanUkAVSka0A5IXhMjZaSP
	 0cdQy0KkLuHywp7apMa7sIwAPFXL8U+iWzMoyjyfkMqBUeMFJ0ZAmJeDbHUhIgr2DUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
	b=wM6GktnLYwTzKrXf35Ul5n4J01duw0A278TCsMbnDOjd/QUFTA2gc9zAhbGAEPr9/t8G
	 KsFPqo443RN2NxgF5t9zdRHCmz0mkguGhKTrdrBwSQ/G8hD1fzk2deQ8nuUtIzqs6GjXL
	 qi2CNXDviDopDnTu0+wna5Um72LayIntDrhubf6uPUFnnZC16Ro/dSsM7AGrD4HUHkBOk
	 NiflGPn4Uw0dOEZwyow6gyBmAwceN+Jg8PzRoBneN1cl8Zy1twj5HGysgO6KgPV42WCzK
	 1NkK/7tWQIKQzlplNulMgxOPenHvgxTB7m/qAqjxPZfUzfziB+puHx3Rx8qm2j/E+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/ftWEFy";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A3C606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A3C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/ftWEFy
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2267245a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843286; x=1798448086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=C/ftWEFynJquIkThuZNJIPawTEigCEOhzw2gsIUXgSw7CPoYMRBkdllTrcf5aI+lld
         fY0i3vjV+RJUFZ4Rtefl79dc7zGepTGBGFcoZ6nZ+Vdsiyj9+YerJ7qdBZ6xK0P0FiCc
         13vKfAOWKyrCk58s6o7cK8USSFhhR5LE4ocdvu3nW33vp5gMmlBgSd+g5wdvHGtDHdm3
         uKcBrx6DTddi1aVRP5dO1gw/PsNVQl57S+IDMurT5wPXgjSmfK3o62zJSWqVwOK+S4SM
         Io2916ASPU0S+DiAPqJAV9A6c2bYZ9M94W2ciq5ElVxK1c79ZGhBahfAS6p7DuNsuD1F
         PpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843286; x=1798448086;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=tTxWCr+La+Q23uEUKXiT0FXphaCEuwUEVmji+esVSv2GpBIgwfS7rsXK6LIFEeXf5/
         sLgkItJC8077NCjqu/JJHiraRxOUP0LyTMRmtR3hLMZ56ainJluFVp4oeWwsZvwzAgII
         xfggdjyrjVM5DFk1ZfF1dIYlYFjJeZufmN1547g7uB1ZM3IH0CUHjzl5yxrFXsRsmIvC
         +d3V8qeHAXo0h0PqVBayQuVg40EaDBa6JWlmD1+AlSxaGihe9VWvGVToqSGYuEPARgra
         qHMDZfWrohy65ZbFoYXCCzPxHjYdQUkFSIy5LAy0zXo0J9tno6bEqc09Hhrm03sFbtNk
         otSg==
X-Gm-Message-State: AB4q+uHde/tnFNcpGaMWDaDZ75H998BJqtRDSFNMbKcDllyEkokOjm93
	5blcFWc2VZgrLLrUFyb7VEnG0JhrwTZs0svFEnNlvePUs0exv99B8BRzYRjcDHZTmfqO5w==
X-Gm-Gg: AZFdTZfQ2SU34sm16/bL/jaFqI2lr0p00d10B7JCk8+Dpk5BvQFAgA2oLbgAeMrzcXn
	ag7T3KxwsQHacFftxnHueV/Pe5CNAJKmDAtg41oTN8aFj2pX3UH83fmWLV/FFQaiu6Dkv0mdLxj
	KBExbhreja71UP86WyLKcjm9TyowMiipsTAj4mgCCNnEef9eEUmmlbvOm9+e4OpxB4nvxvYXTYI
	wqI5+bvwxnH8FOjvT4wlgna4sP8XVj9JFYwe1MRDbAGKeS56znNp5GPPWlLIXs7bCp5QYeX2sz5
	xAkHwwR2eYXSLAc1F5CIyEYUT/VOjLDJrck9uN0+apyV7ohsNALrkMF3mOWu/MC19tMqYiGVf71
	vshXvIWqP8OVzWqbcYtcHv2Tykvux2lYWJUV67LwhFLlb40jOu02GZf5Gnylb5VnnukLWI9rM2N
	NvfrfvOe0d3yzXHc9ht/W87qV95tPKS4wmE8bPiP+rSFZ1Os6e2pX2/G9HzWXI9E2TXqkmCNZ7J
	QcF1KG68HL00+gpluh4FCT+xKGAMuxWkKxwxgXYG3bJ/EPZHxKUP8kwIq13y4dC2AXe/TrUNtbw
	xa51hJ/1/E/YfrsJaijsv4F+yGtwlWz//5JPIT2ghJZEtLmaSw==
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr4159448a91.20.1797843285584;
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm5396446a91.17.2026.12.21.00.54.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Message-ID: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Date: Mon, 21 Dec 2026 17:54:33 +0900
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
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 0/4] vxlan: fix NULL socket deref and IPv6 multicast
 group handling
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Under ipv6.disable=1, vxlan_sock_add() ignores -EAFNOSUPPORT on the IPv6
socket for collect-metadata devices, leaving vn6_sock NULL. Joining an
IPv6 multicast group on such a device dereferences vn6_sock in
vxlan_igmp_join().

Failing those joins only inside vxlan_igmp_join() also exposes rollback
bugs in vxlan_multicast_join_vnigrp() and leaves partially committed
state when configuring unsupported IPv6 multicast groups.

This series fixes multicast rollback and group-used checks, prevents
NULL socket dereferences, and validates IPv6 groups upfront.

Patch 1 fixes vxlan_group_used() and multicast join rollback.

Patch 2 guards NULL sockets in vxlan_igmp_{join,leave}() and rejects
unsupported IPv6 multicast groups in vxlan_config_validate().

Patch 3 zero-initializes group and rejects VXLAN_VNIFILTER_ENTRY_GROUP6
when CONFIG_IPV6 is disabled.

Patch 4 rejects unsupported IPv6 multicast groups upfront on
RTM_NEWTUNNEL in vxlan_process_vni_filter().
---
Changes:
v3:
  Patch 1 (new):
  - Fix vxlan_group_used() family/NULL-socket checks and guard multicast
    join rollback with vgood, vxlan_group_used(), and default-group
    cleanup. (Sashiko.)

  Patch 2:
  - Reject IPv6 multicast groups upfront in vxlan_config_validate() when
    IPv6 is disabled or an up device has no vn6_sock. (Sashiko.)
  - Drop the vgood-is-NULL rollback justification from the commit message
    and do not carry forward v2 review/ack tags due to the code change.

  Patch 3 (new):
  - Zero-initialize group and reject VXLAN_VNIFILTER_ENTRY_GROUP6 when
    CONFIG_IPV6 is disabled.

  Patch 4 (new):
  - Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
    vxlan_process_vni_filter() when IPv6 is disabled or an up device has
    no vn6_sock. (Sashiko.)

v2: https://lore.kernel.org/all/57fbe990-2291-4680-8434-0aa6900062da@gmail.com/
  - Return 0 instead of -EAFNOSUPPORT from vxlan_igmp_leave() when the
    socket is missing so callers do not abort when there is no membership
    to drop.
  - Document the rollback and failed-update paths that reach
    vxlan_igmp_leave() with vn6_sock NULL. (Fernando Fernandez Mancera.)
  - Rewrite the commit message around the vxlan_open() bring-up path to
    clarify why d074bf960044 is the introducing commit. (Jiri Benc.)

v1: https://lore.kernel.org/all/b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com/

Wentao Luo (4):
  vxlan: fix multicast join rollback and group-used checks
  vxlan: fix NULL deref when joining a group without a socket
  vxlan: vnifilter: reject IPv6 group when CONFIG_IPV6 is disabled
  vxlan: vnifilter: reject IPv6 multicast groups without IPv6 support

 drivers/net/vxlan/vxlan_core.c      | 11 ++++++
 drivers/net/vxlan/vxlan_multicast.c | 58 ++++++++++++++++++++---------
 drivers/net/vxlan/vxlan_vnifilter.c | 32 ++++++++++++----
 3 files changed, 77 insertions(+), 24 deletions(-)

