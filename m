Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142570;
	b=b+zOYqWVdrtqPJb9FoNrwjWfr0qdZ5ILq4ZXWPsPKsShkCk13Hd1mtArSsHAKwhRIvtz
	 GInxo/wKCvNjMywwsoqWAkDiWsfX+WJnLfmOKOyQLM0Nmu65zCBvDXWK4dUd9HTEdPycF
	 UYCbp59Jk0hrHe0T78LuFdVGNUj0Nm+GP6BKp2AklFvBWQ4TkZTgh1l9r8nm3dcbUHXBo
	 CQc2TuDy7gfkPoeYjksvJ1oGDcWsCa5W9evPzgNhP5H6wXJXC83vtB5zX3cnSq5QcjIgi
	 DrPXiC32L2riKUKK0ajj8XLndUltmgKRQD8geFb0Ku+exkXzQkC39O3BzHsEUZ8GTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
	b=OFmhMH0MT+vRzDVe/RrYK83Def8qna1TJ7aefM1ZLPza2HKdB22smmlZGekUfize+Z4G
	 WfzppWOpsPW6Z8AB9cIP3Eg0oBZEyFunXyK+AY9hrTZFPV1tErPTHodaIljd9LJhsTteD
	 IPUvDI9N1rDGYXxmbclmPxSx/1sKeCarjb3ptz/fsKdHK85eOIHPpvs3+rJjBlcHSfzGX
	 En3pZ9Ci7MVNTIsgREiQTDwY9dcHAnNp2a1n8WvzGMdUYGG5mQBS1ZN0VZVWwMKPH3qEs
	 exY5DaOQHjUg7dzzNunXyEVNXTqjms/juAqhyXuQ9B2bG0dJdo37guBqCS/VI3fhjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BB1606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso6210698eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798142569; x=1798747369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=CxhBGso3+cV1eXGkzDadKU9vvYDs4CRYr1DzmAHA5DhcF0CQrjjYrW42ZA+Wr5wLuO
         dyQPMUWX8mNG5N8EuGu3PA4Z96bfL5o361H1vNkaV1DEfdHXo08TNkB1mO1id+VYqiun
         YoSqdRhb2UEGmQv3a2CSEmqm9mEbPQd/MSJaypVc4ESBFklsX6IMS1qbbJRq2aSgK9Of
         3zY7UWrc1z6dTcehRsqMctGOf1mG7STCDNKbyUT92EmZguIXTTIF760eOcdYvDEd4q+f
         9peEXhDFFZtZNFCjj/9JXvSw1mwg99CH1EMTgfMPtIOjjfp5hWapN1cnhYHtk8uh/4VQ
         4skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142569; x=1798747369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=ttoNwzRRoZn/qac4tNTAIlk8T2jYGAIPW5FJAO5dQR0ZG9swIctriTDhnxgmgYRUOO
         vXF5U0QzYqqq2Bc5onSJSC+VyOhpOLq9YUDkn2OP2GaCKSOawgLjwSqbZP0xxf7JH5Za
         9uh+xeI+2B384/upJfYCS0dMr4Ee0LW8hEuItcucHmau5LvOxB8DqdwCiPZLC+W+sY5C
         izvQEYQ2o6K9/xJKDS0LT8NiP4kz88X7olAgzLwHUdXoxPW2MVl5lHsVybMHwH8inIbC
         ZygDhDTa4G10jlgwAvtqKSMFO/XGuj6N73P8fyLi7EX2FRxgrQ4qFLcDba1XFF+dErOd
         qgow==
X-Gm-Message-State: AB4q+uFL3bKm1YUTF/XnUFRXXE7AGrXC/NEwVE/pD5jqjNf16fg5+bEY
	Je7AAg0Qw58Xydz92hx3D0JWXFi1DTJHco2RKsz9A2EsAnCqFkwn5OQnJIKROCDatA==
X-Gm-Gg: AZFdTZcGcYDlia8WjRWJCEBm3mkOLz7H0pXsWRpQR7RHOZJIDk+/uQpAHb7IRsu38Ij
	kOwtmXHjKJMTXIKYon3JX+xsjt42RsJZsvjTX18s6hmW49iLkMPbiUG0/pT37kflYKTT9mVStmf
	ryY5irwIyhIDgpVtjDgG0RWQmJaSJATrL6I1oUM4GH+5J7G7sbJXn5uDqWDfiUvso2cgDoN5Kye
	u6UcyiWQCieM4MNJI4KyyJEQbE28FtEz8CTqd5O2H/Lf9JVYRT8mbphWjA6iFfneWSnTkaex+aW
	RBSHNqvy2aKgOlIWGCH+pG+E15ZRXHUhwMYUcml6gNUQiLrc9tudxOdQ3zwcqrx/cIchV9k4M9T
	A+ZNXhJdN0yGkksMV86eWBst7P9O3gl4SZlCe0MISeSnT49qAxTeB0k/Ayqi78WX7av0KGrt2aH
	sZrQQ95TKrgQEqldMnyN3LJM3TpKv2uPIoEwSFooLfHjySufbwRH48mNbPNd6EcQyqSM08+AADt
	Xh1P8rgklz8Xtd1S5F/KkdpsQIcQoO4AFURd9ziTX8QZNwqO9Ct7c0dpD+5UM8jvoy7ee7vS484
	Kp/n0PReYEf/twsx1selLEe4d6zsrku02SEMBWUuYHlRnmOA5lFwQi8dK67aYThtsyqphLUGplj
	B0zKYItAZ5C0=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr12119990eec.17.1798142569454;
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm18668934eec.23.2026.12.24.12.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	co+b15c0f113eb02dc8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bound the header offset growth in __skb_vlan_pop()
Date: Thu, 24 Dec 2026 13:02:47 -0700
Message-ID: <20261224200247.3827792-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

Each __skb_vlan_pop() advances skb->mac_header by VLAN_HLEN, and nothing
bounds the number of pops on one skb: ovs_nla_copy_actions() tracks the
MPLS label count and rejects an OVS_ACTION_ATTR_POP_MPLS once it hits
zero, but it keeps no such state for OVS_ACTION_ATTR_POP_VLAN.
mac_header is 16-bit, so at 65536 it wraps to 0 while skb->data still
sits 65536 bytes past skb->head. key_extract() then stores the truncated
offset and pushes skb->data back to skb->head, so skb->len covers the
uninitialised headroom and an OVS_ACTION_ATTR_USERSPACE upcall copies it
to userspace.

Commit b10c986f1769 ("net: prevent receive header offset overflow
during decapsulation") bounds this where packets enter the receive path,
but internal_dev_xmit() calls ovs_vport_receive() from the transmit side
and OVS_ACTION_ATTR_RECIRC takes no netdev hop, so neither reaches that
gate.  Bound it at the producer, which also covers act_vlan and
bpf_skb_vlan_pop().  SKB_MAX_RX_HEADROOM rather than U16_MAX is the
limit the receive path already settled on, leaving the stack room to
pull headers without overflowing the offsets.  All three callers just
propagate the error without interpreting it, so -ERANGE needs no caller
change.

A 65526-byte frame with 16368 pops wraps the offset, and the upcall then
reports a length 64 bytes (NET_SKB_PAD) past the frame, carrying heap
content in front of it:

  ntag=16368  frame=65526  d=65536  EXECUTE=ok  OVS_PACKET_ATTR_PACKET=2048
  OVS_PACKET_ATTR_LEN (true skb->len) = 65590
  head+0000: 60 fd c0 21 80 88 ff ff 00 00 00 00 00 00 00 00
  head+0010: ec ff 00 00 00 00 00 00 ec ff 00 00 04 00 05 00
  head+0020: 04 00 05 00 04 00 05 00 04 00 05 00 04 00 05 00

head+0 is a direct-map pointer (0xffff888021c0fd60) and the repeating
04 00 05 00 is nlattr {nla_len=4, nla_type=OVS_ACTION_ATTR_POP_VLAN}
from a freed sw_flow_actions, not frame data.  One more pop on the
wrapped skb trips the WARN_ONCE() at the head of __skb_vlan_pop():

__skb_vlan_pop got skb with skb->data not at mac header (offset 65536)
WARNING: net/core/skbuff.c:6921 at __skb_vlan_pop+0x79e/0x960, CPU#0: exploit/200
CPU: 0 UID: 1000 PID: 200 Comm: exploit Not tainted 7.4.0+ #32 PREEMPT(lazy)
RIP: 0010:__skb_vlan_pop (net/core/skbuff.c:6921)
Call Trace:
 skb_vlan_pop (net/core/skbuff.c:6970)
 do_execute_actions (net/openvswitch/actions.c:187 ...)
 ovs_execute_actions (net/openvswitch/actions.c:1630)
 ovs_packet_cmd_execute (net/openvswitch/datapath.c:705)
 genl_family_rcv_msg_doit (net/netlink/genetlink.c:1116)
 genl_rcv_msg (net/netlink/genetlink.c:1196 ...)
 netlink_rcv_skb (net/netlink/af_netlink.c:2591)
 genl_rcv (net/netlink/genetlink.c:1220)
 netlink_unicast (net/netlink/af_netlink.c:1342 ...)
 netlink_sendmsg (net/netlink/af_netlink.c:1927)
 __sock_sendmsg (net/socket.c:798 ...)
 ____sys_sendmsg (net/socket.c:2711)
 ___sys_sendmsg (net/socket.c:2768)
 __sys_sendmsg (net/socket.c:2800)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
 entry_SYSCALL_64_after_hwframe+0x76/0x7e

With the fix the pop is refused with -ERANGE and the upcall carries the
54-byte frame.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+b15c0f113eb02dc8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the leak on a stock latest upstream kernel.

1a37e412a022 predates __skb_vlan_pop(), but the same unbounded mac_header
advance was already in openvswitch's __pop_vlan_tci() when that commit
narrowed the field to 16 bits, so the overflow dates from there.


 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..3d014312c376 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6924,6 +6924,9 @@ int __skb_vlan_pop(struct sk_buff *skb, u16 *vlan_tci)
 		return -EINVAL;
 	}
 
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM - VLAN_HLEN))
+		return -ERANGE;
+
 	err = skb_ensure_writable(skb, VLAN_ETH_HLEN);
 	if (unlikely(err))
 		return err;
-- 
2.43.0

