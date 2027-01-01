Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766431;
	b=x0gbgdoFRnJeDdqJguX/I4Q3Sua15+HHdvhH9JZOXZA4+KWUTMro6i8lhp2a2Ueu7BWR
	 b82vReXMnQ3uIrJOUhgn1WwcWNepoBIR0RxtLqCfD0lWbId9PzKGO3WHun8lgglSrW2J/
	 uXWAAfrjSLNod5afnUln2UsflSSMC/7ZhdZ/OVRo3CuLskoMQat39tmqm4bSz/Ro1e6MH
	 dYReBgW8t1mf9Mg1dF9xz4xS75+KL38FGvFjPncsJUcbHzMBFTVQlYuhtj9LsW1hN76MU
	 7fot4VLamSkDCBI2k10zC9OwX7MDWEvRfSJqvJrYA6WWQUfF0Tj6zdoEssPfu1kmIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
	b=O6/LE2pQTDU5QS2IOo4Cl7SeEFjCZGT8jPlB2iOENWYQ3WnW4F7rhO1Vj23R6EPpqKvP
	 Y1nfLzVDnJKjsQXEd9EPPS0YevCMpR8uBiYBEbwB8P7zi0o4rvkCEzY2/fBKnJwx6ynAx
	 Y/6HpOkoHIGm+iGlu9U5ZG2Ko+laqYwuxZaDO/p0DDfTZgb2CPNHa8qw8aSlwcXJSovy5
	 XObWuzmfspgEK2GFlPI8DJE4JkM4GZRd1jAtUTIXMX9/GEwN18O/x1hTGz5K4U/PZ514S
	 SYfipySNy0wqPnfKzxV2ypK8mSC4PhArkPtSguB8otZV8M/2qjvWSILyhSfn2fwZ5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwxeBkQj;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9CA606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 01:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9CA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwxeBkQj
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59f770a06so48145635ad.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766430; x=1799371230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
        b=BwxeBkQjhlYuIIsb4Lgj1t3Gqpgk0AT/LYhhXJhMFsg0icsiE9ZdkruLDTYIoy+g0y
         emuDA3FL3c6BW9zviIfM7fhM//MtKd+W8Vnr8xsrfM1akKg01hjDTDBsRWxUKto3ysaZ
         ej+ogZeDXBgkNBcfDod+F5dLqCxYQT9z7Ft/uKWws1SQPt+Ay7LMt9jWFnlhf46CgPQS
         HwFO/EXVQIBXaGpBaKVtthU/r4asNomYtJ6mRs3OXYMpwrDNcyheyQHmNn0uqC9iNx9K
         7bz93q23nFW/5MWmqK7uZHN++Z9D47e8q3R5ov2y8UFrF/7OLJ1+PMSFm8zx5jLGFFg1
         0RrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766430; x=1799371230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
        b=cpQKrev/ZP+dxLOcZKtoWTY1wI3AOX07IOa8/tn9I5POxjD3vuV0aA3szxcIWYT/22
         MxzHFUoq7OvUjEXlV0Ugxjwclnh5/lYgt4zW02yXD2Y/o4efits9aNRDe+CTxFNcZo5T
         OIWCq+Y0SWnLcj1kERxvM+ONHFX7eZRmI+QLRwt8FfTGFZq4cGZEFUu3hnVjE3D/Drp8
         ehL6BQTnhM1r9XR+NhVK+7mAfSLo5O73ZK+6VbwYHJv6p6ISaru+t/FdZw+n8Unl3DJV
         AL6bUuEq2dzOUWgg81aW7Pa6cEnp2d2MQRHoG9IiTt8JF/7074cwwy6g/eQRl8LH1BJH
         nSrQ==
X-Forwarded-Encrypted: i=1; AL+hErExXc/FU6YH0i758MvHfLPnTnVrHsjpFNAKdkFPk+rpGjspeDbL0j7raP9WmdSgtAtiBEmgN+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYnAUjzo/Szzzunoao/8ImFPrSvq6Py+HN6sCsOcWoKw4ZcTns
	H/BHe/xwf18iXXtdcTIuje1tjeKJOb2jlTTKvqprx5yApTg8ohj/N0NE
X-Gm-Gg: AZFdTZeujBSG7cVQ1peST1OVGU74r/B1mhdrgJZXzWH0i7IqIrHY27rCdbP4xFCx0W8
	II4vg8Ei3LkhssZU6/CgFbc/83IUtKLvdQero7ChhXSbyErTK5YoXPGwnAAuvAyMjXbbL9Kahmj
	Rc/frRBKEgKYgRjca/vUwqj251HU+4w4oKkLnheXEk8NzEzBkkysGsHnYtRtJpm4O1EBBb0ggqq
	wrh/tyu8yn4G10qve9Z7MAsC1PBeJACzHLMSgkXtFdzhycuWInOyfo2FACnP8mZBCzikfvCMCtl
	+p92gBfvEBD3CqClS3UGJM2FiP00ZWWOr5GICBj1XR4EW9jcXCmlOjDfyyUzwiIod6ZlorOcBcW
	1S/50rq0JA/ZdRTShqG6HAUap4BOsSV+8fZCccdnM4uEd4GYyMbvEWdlff56/1m6JXH6FPp5Nux
	oCYszchmYLWxf0az88PGNUwn/hjePZ2pFJN5Z2NwCEp7ZEmGSuxs3uGnBNPb6PPsZkUy62q8uYp
	xPktcLv6TSTKUZ3+WySG3y6du1Liz/7UepROFu3NCSLnV/vcJbVRl7tG0uBNCdqaCl3rFXJrBuI
	/Fa47Jh3HXYox0g5XmDrpbL7aunp/UfxU8jCT7CvYLxjlKmE9XalAf+TZ7XahfJ5CQ==
X-Received: by 2002:a17:903:1c9:b0:2f7:13f7:529c with SMTP id d9443c01a7336-2f771d44308mr265016105ad.2.1798766429930;
        Thu, 31 Dec 2026 17:20:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm237094345ad.57.2026.12.31.17.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:20:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Xiang Mei <xmei5@asu.edu>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: limit the headroom that bridges take from their ports
Date: Fri,  1 Jan 2027 10:20:23 +0900
Message-ID: <20270101012023.660-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

An unprivileged user can raise needed_headroom of a network device to about
64 KiB in a user and network namespace:

 - VLAN, macsec and batman-adv devices add their own header to the
   needed_headroom of the device below.
 - A bridge takes the largest needed_headroom of its ports for itself, and
   passes it to netdev_set_rx_headroom() for all ports.
 - veth copies this value to needed_headroom of the peer.

If a VLAN device is on top of the peer v1 of a bridge port v0, and is
itself a port of that bridge, v1 gets the headroom of the VLAN device. A
second VLAN device on v1 starts from there, and the first one can be
deleted. The nesting limit does not stop this, because the two ends of a
veth pair are not upper and lower devices of each other.

This also works without veth. A bridge keeps the headroom of a port that
has lowered its own value before it leaves. The bridge can then be the
slave of a bond, a VLAN device on this bond the port of a second bridge,
and so on.

When needed_headroom reaches 65520, LL_RESERVED_SPACE() is 65536. The 16 bit
header offsets of an skb with this headroom wrap around to 0. The neighbour
code then calls __skb_pull() with a negative skb_network_offset(), which
moves skb->data forward by almost 4 GiB, and eth_header() writes there:

  BUG: unable to handle page fault for address: ...
  #PF: supervisor write access in kernel mode
  RIP: 0010:eth_header+0x3c/0xb0
   neigh_resolve_output
   ip_finish_output2

This takes 1260 rounds with batman-adv, about 4100 with macsec, and 16380
with VLAN.

Commit d41c79e10ccb ("vxlan: cap the headroom inherited from the lower
device") has fixed this for VXLAN, and IP tunnels were limited before, see
commit 5ae1e9922bbd ("net: ip_tunnel: prevent perpetual headroom growth").
For the other devices, limit it in netdev_get_fwd_headroom(), where bridges
and Open vSwitch read the headroom of their ports. This limits the headroom
that they keep and the one that they pass on. Use 1024, like netkit does for
its configured headroom since commit a9187d012cab ("netkit: limit
IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy"). The headroom is only a hint:
a packet that needs more is reallocated.

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v3:
 - Use 1024 instead of 512, like netkit (Nikolay)
 - Move the note about the AI assistant below the ---
v2: https://lore.kernel.org/netdev/20261230225000.966-1-sbfmt06@gmail.com/
 - Limit the value where it is read from the ports, instead of in
   netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
   itself, and the loop worked without veth (Sashiko)
 - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
   xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/

The reproducers are not posted, I can send them to the maintainers.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, also with KASAN: with
the loops above needed_headroom now stops at 1024, and pings and TCP transfers
over veth, bridge, VLAN and VXLAN work as before.

 include/linux/netdevice.h | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab..f412add01c3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2788,12 +2788,22 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
 					 struct sk_buff *skb,
 					 struct net_device *sb_dev);
 
+/* The headroom is only a hint that saves reallocations. A master device passes
+ * it on to its other ports, and devices on top of these add to it. Limit it, so
+ * that it does not grow every time it is passed on, until the 16 bit header
+ * offsets in struct sk_buff overflow.
+ */
+#define NETDEV_MAX_FWD_HEADROOM	1024
+
 /* returns the headroom that the master device needs to take in account
  * when forwarding to this dev
  */
 static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
 {
-	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
+	if (dev->priv_flags & IFF_PHONY_HEADROOM)
+		return 0;
+
+	return min(dev->needed_headroom, NETDEV_MAX_FWD_HEADROOM);
 }
 
 static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
-- 
2.43.0

