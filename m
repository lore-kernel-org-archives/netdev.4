Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703243;
	b=h0ggvF3/cuaXOiQ3tDqztMp4h+Jq3B3Ma8xPD2gbvEJMLpqAFRvGrX/EmcMJnSMMe+Mx
	 rrMowj1I2Nb0vtm6qCSzwf1bcvQ3mVyAglJ1jKTmabXEPWX8n8TYGHpYNNd8A/kCKvngU
	 igemiXvX1kYIeXa8KUHPqwG2nVV6Qse3R+9bZO0Q34++b1BoiIuD/cKlklsLGccuHU1cQ
	 4/zQltkxk7rC2mPTWiGhgG6G15HvaVBPSgHjgIg62eqtnu4W9VBsK1qucuhTN+Z3qIv0n
	 vYgZi0oHqC1PN9ThxOBYcKLq0TdluvQ2QJaQm4ry9WOSZSvQt6+HTrImTzAUz2Bp1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mv3gvTxJnRN7AEdFF7GKkhR1lhPHp4ULtgu7CIk5bMU=;
	b=lFKiYXR+uKSwo4MmjZynYzteRpX9wrVlpgfdvW3vQ1LyN66jswFEqtlHMbxYlju8CYn0
	 hzIePlaIcEQhjx26D76BtuUTHjX/acR8nzNDW9wmlilJYAWfv+giKomLof5QGgW8yEgQC
	 k8JsQDS4rvkg6IGhY3i1jeFi/wk/X+g1TcrCqVowZaKZ8w+DlvdAqzgjeeALP9wn2UXCg
	 GkO0k4ambtS0BQ6X6/i2CAYxoEUuQbV5S45W7P4zX9rHoTgtjygZQPh4+OeEIHEGwBA6+
	 UHFmVYruANRCaES9tqDbOht3m62bnvY+m8GAfhWdpL0/wDqzv/JJfO4sfcb0XZEVa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd5OJleB;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E06E606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E06E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd5OJleB
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a7d28898so51889675ad.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703242; x=1799308042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mv3gvTxJnRN7AEdFF7GKkhR1lhPHp4ULtgu7CIk5bMU=;
        b=dd5OJleB4sRzVGDZ1ecwo/Axm1P7AdrtQ1plk2tctGdYtm7Zc64ByAdR1oNHUmBb8T
         YtIe6+xT+zARFfijLcncxi1Q5K54aSU+bTdFJsvzI3GBxjSYUkKxShrSuEvovQi9hDXU
         W4NNiZBe/jnKaPvQBJpW4JdXT8t3v+0JcVuGJXm3viHRyDmqCdWbINDeYELklIk9BlU5
         J3ylhg5zvWaOeMlptOGHZifLHs2Kc0o9LVaeNaXFGwWO/HtpZM5FePHCpW8lioKV6aUs
         icPUnn0gSU27/OvFAMOwIZo3xhamXr9sg3QPyuZE5u+yuX18vVC+UDnwr56pxiDZYUnG
         dAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703242; x=1799308042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mv3gvTxJnRN7AEdFF7GKkhR1lhPHp4ULtgu7CIk5bMU=;
        b=h+yT78vvgbq12CHYd9P9LdRX7Dva7eD5bBNph4ABFxBL0GtfPE9juAebU/+9qDNBA2
         KOJ+huIszrw79zHUwk802G4/ekw4T2lkS9zHNZ2fFodjyFuRWJm53tpR5I+H5UD88zl9
         deCEbLB7lFN6f4pObRajwWm6Mmylk5+oCjn+gNGRE5/ntmbzOK3lYLKvjIsWKw0YOSyI
         yO+x4GSiyxf4m/oVVWZt8ow90FRCZtVIWysYPhkoj/Fwmc2KcyfmKoM0QOhNSg/o9BIv
         YPsoP9XqxNPn6Ztfg//MQ62S5mn1iVy+UP6OO6aEdMI65whNo8qmwdy4Ac0w/NOnUf4r
         xWJg==
X-Forwarded-Encrypted: i=1; AL+hErFzgSorBAc9POEO9gtU4C9VcVxtvrgsN2Qlyj3nyuyb0eeJ0Xmb6Fj685gO99HIXKLuLDB7YQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ/JaDDUsrm3b1mkMtTV9DuoeWEPTLJ2F1v+hI04F44B5yGRP4
	84GwCvodExA46wd/BhWhAtmxa+UBT8TSZ0qy1kriuz/QYe1f/GEKRWEt
X-Gm-Gg: AZFdTZfjhcSKr3fqAcm0QsMy6FGLJW1rh6cyFAoz4PqpjBlnopuJceWIYxM6Ir5RRKB
	cEhSBNEJzTPMp8elMp4eMJ8VpLibPgIA/+TfoK8Ubz72VMzJa8qh0DFoD7GZbAEB8j0yQC+9shl
	t0Pf9nu2ciAXrd71IR6dzTdTRk/mwR33gcK2GLSiJb0PR14suElGHC0/EheTjnbPLW0kwfu7anP
	zuqyyvGxvZ8ayIKZf2D6WwvM8sXeYK0nsHPQwZ72Qf7emjsJuKoU9Hpnu+SipaO32TclJOQMezl
	W9U3JeeRVSkUXXS815ne5uTkErqiMQm5l5VmZxBTNCRb6yojTBMvztt//SD/2+HNvzswyutSs6x
	ThlXVSyQNPDu8pvxRxZBxcFy7Vw4k6kKMQOjcGrc6CfEbuOiRRV82jfzWvi5QGf9CR59ead6sDU
	2TYOG3dQ6Tlkm70/evHSHLuV5ShNeayLUZwCSKkIi0JrRVIR8WhIGkQsilo+jE779iqKyfq9K92
	rzk+r1T0YnS8cK3r9JUstuCgnjsYC3VcvHjEfAaN7jHf2reABQwEEPtLLhwwFzM/Sh5Sad4Drks
	e2G1x+uocXU0wrnFz0oi2A65pTzi+zfAROMoBeBZx9zcb3CuTCjqWOQ8Abfe7h/7hw==
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr263780455ad.58.1798703241738;
        Wed, 30 Dec 2026 23:47:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm242316955ad.30.2026.12.30.23.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] tipc: orphan packets that arrive from a device
Date: Thu, 31 Dec 2026 16:47:13 +0900
Message-ID: <20261231074714.2001-1-sbfmt06@gmail.com>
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

A packet from a device such as veth or tap can still be charged to the
socket that sent it when it reaches TIPC, for example to an AF_PACKET or a
tun socket. TIPC keeps the reference and tipc_buf_append() then breaks the
accounting of that socket. It adds the truesize of each fragment to the
first one, but the fragments in the frag list stay charged to the socket as
well.

When the message is put in the receive queue of a TIPC socket, the first
fragment is orphaned and uncharges the whole message. If the sending socket
is closed after that, it is freed. The other fragments still point to it.
When the message is read, sock_wfree() writes to sk_wmem_alloc of the freed
socket and calls its sk_write_space():

 BUG: KASAN: slab-use-after-free in sock_wfree (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:400 include/linux/refcount.h:389 include/linux/refcount.h:427 net/core/sock.c:2741)
 Write of size 4 at addr ff11000012244294 by task tipc-frag-uaf/57
 sock_wfree (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:400 include/linux/refcount.h:389 include/linux/refcount.h:427 net/core/sock.c:2741)
 skb_release_head_state (net/core/skbuff.c:1188)
 kfree_skb_list_reason (net/core/skbuff.c:1208 net/core/skbuff.c:1284 net/core/skbuff.c:1306)
 skb_release_data (net/core/skbuff.c:1144)
 sk_skb_reason_drop (net/core/skbuff.c:1210 net/core/skbuff.c:1224 net/core/skbuff.c:1263)
 tsk_advance_rx_queue (include/linux/skbuff.h:1352 include/linux/skbuff.h:1361 net/tipc/socket.c:280)
 tipc_recvmsg (net/tipc/socket.c:1989)
 __sys_recvfrom (net/socket.c:1152 net/socket.c:1174 net/socket.c:2331)

Drop the reference to the sending socket when TIPC gets the packet, as
ip_rcv() does.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2: only the comment and the changelog changed, for the review by Tung and
    Sashiko:
 - Say that packets from tap can be charged too, not only from veth
 - Decode the stack trace
 - Use the Fixes tag that Tung asked for
 - Remove the sentence about unprivileged users
 - Move the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229015223.359-1-sbfmt06@gmail.com/

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested with KASAN in QEMU on x86-64: v2 on net
main, with packets from veth and from tap, and v1 also on 6.18.71. I sent the
reproducer to the maintainers with v1.

 net/tipc/bearer.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
index bad8a513d91..6949ec50241 100644
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -716,6 +716,11 @@ static int tipc_l2_rcv_msg(struct sk_buff *skb, struct net_device *dev,
 		rcu_dereference(orig_dev->tipc_ptr);
 	if (likely(b && test_bit(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
+		/* The packet can still be charged to the socket that sent it,
+		 * e.g. when it comes from veth or tap. Reassembly changes the
+		 * truesize, which would break the accounting of that socket.
+		 */
+		skb_orphan(skb);
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(dev_net(b->pt.dev), skb, b);
-- 
2.43.0

