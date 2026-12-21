Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843671;
	b=D/lQ2mBMhemVnFUZig5u6eIw3tecDTOwMepM+flbguKG/Qv81rYGD0lij8W8oNyQezDE
	 JFfe34dVZzCUsWFl6bLurd+Zs5JUcAK4duxkSf8ReOneI6Ukmu7FgYuOKJeIsXKKD0pu/
	 B7cQ6dzem4uPGCqUrr+4n/x2E1FHo8OuLWeDg/I6mr75CbDPWmzqhALZ+jE+dVdRPHLOZ
	 qohssvzr1t2SsfoIvXZIvxfoD5yJmsL/rEyQcijSRxXGepDKNbsbhg4GheSeGPeyg5ReM
	 ig51POEXd16AXLYhJLMDOmx9M+HK32RAXNcmvBTzjAgVklZRBBc4YXVYKsJuI51BztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
	b=K6A10CVRieQGvQMtzLJNhyIqDSxvLsLmT7pxtutl2a2OQrCaayan2kS1f9xsQjBjG7/Q
	 ogAsUfoSIROsRj+UZqaC+jXaPdqP+FhzyX3ys5g2zDGok5bxcBmWQsA1HT7ZP6lWvNWr6
	 nBMdJ7iJFWErVVm+ZQQURWYAyckwLPaGNz0RWPqvQ4EZpJs2+InjqKJ/4ens/M7uMMZG7
	 00N37BNAxPjntG21NupXAgTb2LcL7SkHTLfw63WKY03GvMWO/DQmuQS1MitX4Xgp24ueY
	 ot4X6J4NhPbTfe9JBFFkgRFSimYki+D9QpY+hrnao/Zhj19gsLyc/ERHxa9i1CjHV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/4L4r/B";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75625606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75625606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/4L4r/B
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f738ca2c22so3296095ad.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843671; x=1798448471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
        b=Q/4L4r/BYOjlY4Ds6n0OXwDEnIY+TLhsB/QWfpUQ0iAGvrA7L41EmoS6Kypmr/xtaM
         wT653SUCjErth5nxe5xXN5CKf2cUcLE1SFA6gdxYPRDAP93l+zoPEOEzMQrWCB8hYo0o
         roZWIKqISp6HRMNB5gt42MmLBU6lTiLK/SWG/rmf9rNRks0P0lnt4CmidXnDuh90Hiiz
         Vm+lMVyIcNeVQRHt11QMnQljs9YLQ0L0jZ/shXg/qcLV3W5RJ39hv7nz4qzhSrliihxP
         CLRlOECHpzsjyALTc9PTSSS71NI3Q1/4UmjCuUaJPNKi/AWuRtC+EqQwEcdrdxB58/OV
         5bmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843671; x=1798448471;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
        b=mGyId726DThTau4srtSvhWjtqbvyAQhr5TS3M4AkSFeCaN4YvYPgDQ3ZJ/6myWCbRt
         dXb1zEtJAtujUqDLtg0T4V8KhbJy25ENqyRubjbg5vcX4YR9LJGCl9Hlg5Bgl1laUDw/
         +NnkNGGaxjDgdhzpxpRei/2CpawCKHEvg7FPJ7LgzrijSRVV4+VbJK+Ylta03ZV/4qfc
         oxv2RxSCe8HisbO3X7+dNMkUtXdf2xXqsLVpjBGOcsDhYeeyCsLsOZ/peW+eh6WD+DO/
         LEFB4X+xbO/iSmXpVb0IN68sLfWFMt9g7VpEMd8qa4w+FbDCwfinKhgWoasJYPkb3N/V
         eSNQ==
X-Gm-Message-State: AB4q+uGq/xuUpnO2giMhi/jlJRh2Q3kF769nFzXqLvhfDqnAjYJJ5dcu
	+QhPWGmJGT3Zk0msy47iDeSF0XoXGriJ1cfTXQl6dQKOPDoHztojLRbDqbkQNgHax9s=
X-Gm-Gg: AZFdTZe55wMIJp+cAAnyn11y0K2hRmysuppA+fTjkGSAlE4h3PJVNDwl2l9PvG3jcub
	lV4MwfWY4AeYL60vabmR3jVMwD2EKJyjtP3NtlgDZx4rJ3+1sgzU+wl7/PlssgIrZf2brsfVocT
	XCmRDAtgCaxjFXLLyMnYOxe16wnZOPpnVLgODpTLeW05SbMO5xriud/71OJklJeQo5YlAswBqMZ
	Ulvd32C84HzFhlyv3QKHwmmQs5Bri+RCNlM+aIm5qfys0utJ4JtuiE5Vk7YQHmWohxq2e2uoZFu
	e+ZhWgHwBTpHd7SQExiu+TNs3Bc64j2H+dMsRGnPOrdTQevEjF8M64dMFGeQ3MbKKIsWhrENdTl
	rrO8wSp0pI9UK3G538P631NrsBR+/eMGxFQaflgY7J3gYRevAICbHaW0pCSDvQEneAiHgXCUT2w
	HoZTBKMnLqXojf4b66R7PZZutLLBBu5KwoiZiy8mrcfRrPYXgPWgJ6GOlV87Z/FpgKG50MUaxer
	phiY2cgE97wRYVQuOemwk+M2MFHN2zarxAJqvF+Vol2RtaydTltmm/+NgWHURmrwgbVJhecGHWg
	suyT+mRtVUc3LemhKM2DVSRRe6Z/hHB5otPi/ir1x+3cS36xDH8=
X-Received: by 2002:a17:902:d505:b0:2f7:294a:5ee with SMTP id d9443c01a7336-2f7294a0e64mr24572845ad.58.1797843670460;
        Mon, 21 Dec 2026 01:01:10 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm4898764b3a.7.2026.12.21.01.01.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:10 -0800 (PST)
Message-ID: <06cdc54d-9c78-4f3b-b53b-da5c8582cc1e@gmail.com>
Date: Mon, 21 Dec 2026 18:01:01 +0900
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
Subject: [PATCH net v3 2/4] vxlan: fix NULL deref when joining a group without
 a socket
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
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

vxlan_nl2conf() and vxlan_dev_configure() allow combining
IFLA_VXLAN_COLLECT_METADATA with an IPv6 multicast group (e.g.
"external group ff05::1"), even without vnifilter. Before commit
d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter"),
vxlan_sock_add() failed with -EAFNOSUPPORT under ipv6.disable=1 before
vxlan_open() could join the group. Since then, vxlan_sock_add() ignores
-EAFNOSUPPORT on the IPv6 socket, creates the IPv4 socket, and returns 0
with vn6_sock NULL; vxlan_open() then proceeds to vxlan_multicast_join()
-> vxlan_igmp_join() and dereferences vn6_sock.

The same crash is also reached on an external vnifilter device when
adding an IPv6 multicast group while the device is up:

  BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
  Read of size 8 at addr 0000000000000010 by task bridge/729
  Call trace:
   show_stack+0x18/0x24 (C)
   dump_stack_lvl+0x78/0x90
   print_report+0x468/0x5cc
   kasan_report+0xa4/0xf0
   __asan_load8+0x7c/0xd0
   vxlan_igmp_join+0xb8/0x18c
   vxlan_vni_update_group+0x2b4/0x390
   vxlan_process_vni_filter+0xfe0/0x1750
   vxlan_vnifilter_process+0x218/0x270
   rtnetlink_rcv_msg+0x1ec/0x514
   netlink_rcv_skb+0xc0/0x1f0
   rtnetlink_rcv+0x18/0x24
   netlink_unicast+0x4b8/0x558
   netlink_sendmsg+0x2b8/0x584
   ...

Return -EAFNOSUPPORT from vxlan_igmp_join() and 0 from
vxlan_igmp_leave() when the family socket is NULL, since no membership
can exist without a socket.

Also reject IPv6 multicast groups upfront in vxlan_config_validate()
when IPv6 is disabled or an up device has no vn6_sock, so
vxlan_newlink() and vxlan_changelink() fail before committing device
config or default FDB state.

Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c      | 11 +++++++++++
 drivers/net/vxlan/vxlan_multicast.c | 12 ++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..0ee8e5c3773c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -3905,6 +3905,17 @@ static int vxlan_config_validate(struct net *src_net, struct vxlan_config *conf,
 		use_ipv6 = true;
 		conf->flags |= VXLAN_F_IPV6;

+#if IS_ENABLED(CONFIG_IPV6)
+		if (vxlan_addr_multicast(&conf->remote_ip) &&
+		    (!ipv6_mod_enabled() ||
+		     (old && (old->dev->flags & IFF_UP) &&
+		      !rtnl_dereference(old->vn6_sock)))) {
+			NL_SET_ERR_MSG(extack,
+				       "IPv6 multicast group requires IPv6 support");
+			return -EAFNOSUPPORT;
+		}
+#endif
+
 		if (!(conf->flags & VXLAN_F_COLLECT_METADATA)) {
 			int local_type =
 				ipv6_addr_type(&conf->saddr.sin6.sin6_addr);
diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
index fc43f14afd97..3e9bdaa88226 100644
--- a/drivers/net/vxlan/vxlan_multicast.c
+++ b/drivers/net/vxlan/vxlan_multicast.c
@@ -30,6 +30,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 			.imr_ifindex		= ifindex,
 		};

+		if (!sock4)
+			return -EAFNOSUPPORT;
+
 		sk = sock4->sk;
 		lock_sock(sk);
 		ret = ip_mc_join_group(sk, &mreq);
@@ -38,6 +41,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);

+		if (!sock6)
+			return -EAFNOSUPPORT;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);
@@ -64,6 +70,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 			.imr_ifindex		= ifindex,
 		};

+		if (!sock4)
+			return 0;
+
 		sk = sock4->sk;
 		lock_sock(sk);
 		ret = ip_mc_leave_group(sk, &mreq);
@@ -72,6 +81,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);

+		if (!sock6)
+			return 0;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_drop(sk, ifindex, &ip->sin6.sin6_addr);
