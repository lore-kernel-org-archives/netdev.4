Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916932;
	b=W1IY04KKl85qeGQrheyJFKZdnwn+i6i5AH0xOmLrjYcX+l0rQ7RFvNmGGzOM8uBbORAe
	 J3V6dXkfBIMjok1KRdjjemk2/gmByr0K0S3rslg6ppVQjEHsH+LeMyLvpj14f/K8mi0TN
	 F6gUTjc6msg9MFambdr5ZvU6cpWodjeIM9EkZ8mfRZIp4aKfQPrY4cbGblTJvjWNqlBdS
	 ekNKZ9y0YGjYChY975KSbGjGcLZ9noumc+xZqp+wrIRzmLWSydoJW2S2A3L+kditVMaiH
	 L03ZSvL/+iKiw8FJcaAuDfsONcoZLiPHmXVkEbid/y06pEFjne2VKLZrly0MwuG3nVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
	b=Mwxb2OfxklJjtHt/46kO8XTXQfkVkgvHBPRXjxXWML2Zl8kZQKS7redkNDukTwC3LAoz
	 BY2IUy7VX5JXA/wQ514xdAXc2lX7mQAtDZuPoLKJYB7i1LNKEkpIk6jYIXX2Tig2s/MTt
	 FxcK7Rp6aWPKWL9ZhqUUd+qtVuK+KwQFHKBKzXR2DvDS8nfjElPJk8GhWhJjCBknu3UIL
	 aGVXKoGjMkGdE10ir8kZp4/SiThLiUUHG3s2/BelgemNymKmMjIziSecKsjIcyzNQBN7N
	 PjDGzW1BsMqzTr+70oDdQjN7tzTDlM/3TTQtqnEAxv008fYyDxo4E8AIztYEhoSWs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="gh/68HR/";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E923C606A33D
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E923C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=gh/68HR/
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15dd124bbe7so14784988c88.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795916931; x=1796521731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
        b=gh/68HR/HU6jvD7WABWGjIwRPHdbX1U67jEQk/RdSBSHuMbK/zwQK6yli0zYCRRIeN
         ZrSgjLeztANTC4hSg1/krHmBFyB1OEoDW+EFsJawnNCiJZDDW5vzMu0sV1JxYCWF1SCi
         7+buCLAriyENTRjbFFd8G8Evyv7E4HLSIbrSQvpCTiny/GGC9KFWbGemP4hkLSjnLOXK
         6R1MU4OMeMSLyFerELoDIGP6FPff25sAYvjQiKuavLf+R/rffDkQY8ZuWxKeiizOeIG0
         Kx9sgi+mLOe2WbiS7DfSpOu9lNL5IrpmE3ETcUnQoKwNajM4waZJJmVN+t/XTu5Csngp
         wKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916931; x=1796521731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
        b=vxUtr8muOg3iwBPi42DGNBK/03mDIZsZQu3z2vTVVm4iJ9cHB5BkDRWYmP7Pe1tvDU
         L1iocXfMpw5GdZK3TValz4Og77BQ3E9vAJx2uQWeZ81WxQS33dWZraUZt1TAGVMRIINk
         QPxQelWjntp9w9S5RHA+DT9GNVhu5fcBX0hvGiGHcicLiAapRHLIPaNyqI4rupvkjWpb
         f2+HCjxSuFLEromY58LRo4CvKaFr/tpYqDEFoNatU6LrAVtsJsHAsPaDSTD3ZgNF4gB8
         m9uA6qZIF7sed9X4a3F35YfJU7Qcg/mrOejCkhlMUtOC3g4Wbk7azlmegK6+GtTnaxYs
         TfIA==
X-Gm-Message-State: APuU4Z+uxdQWI1M19GJ5lZjGfJHRWWQKCFqb68EabgsElHqV+V+++WSa
	GbyLV3upgP6ov81crUU9N5J+Hms/oocSY36CGx4YLMpPeKsd1skcvM0emTqaowlv8A==
X-Gm-Gg: AZFdTZf4RzO6zm/kTe8yQGr8sTuyuZLWyyOHyE8rCZbnzsZvYYSlfTlcE8MtEcdcbgj
	ri9YyYC/JLznRfAc+RMBFw8szF8Gw6gVg61h6BEzdgRMtA9OXYpN6R7A7SXDhq6eIILYu7i/dV4
	TVqXECkKv/Es3AYq5X3u2Wvm3wYuGFJDvYliwdaDDNLDdvxEwd9ZIGe23ALJmEwvNViZ23kIHaQ
	53LW3tgTNu/kmIkXeEzqs8wk47SfcVJ5G5VIxkgFzWd8sUPt32edCzwOsTANgn4bqE9iYdapdpJ
	6gkrerg4/de8OyIkwMl2mUq7clmDDmqnGDFU3Kx/tYkCaoWVR8BSYKKqZYD0XCbuM6mEkXjzWB8
	6m6x6RqL5Y6N6KkJnKpUEyqV9UC6aJ77AOXHxPcV/b4J/WjwNbmdSgTwwtCwXtxzNSBA+bWVUwd
	U7LJgLbvyu+T7x6jVGxlH6LThVFs2fcogLPqz3ajnYelO7LgzkaftzeBYpVvFhXuWx3f/CjR9fU
	Ew2c0bW9Z951DBbpYLiyvUsuc7YqfK3lptAB4wIl/wniIUwXEr93PEZbg9rIVZisf6VOwmMlhZw
	DUDAOzYlSbJaxjRHtWE/semPRREOXOZ2Jgy8WqXOW9cZACcla4dJWaV7Y5JO6mD+w2C0
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288325eec.26.1795916931009;
        Sat, 28 Nov 2026 17:48:51 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm78104349eec.29.2026.11.28.17.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:50 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+24977a105aa177de@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] udp: unlink GSO segments before per-segment receive
Date: Sat, 28 Nov 2026 18:48:48 -0700
Message-ID: <20261129014848.3203646-1-xmei5@asu.edu>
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

udp_queue_rcv_skb() and udpv6_queue_rcv_skb() split a GSO packet into
segments and pass them on one by one, but each segment still points to
the next one via skb->next.  If the receiver sends the skb back out (the
GTP echo responder does), the transmit path sends the whole chain, and
the loop then uses segments it no longer owns:

  Oops: general protection fault, ... address 0xdffffc0000000021: ...
  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:__xfrm_policy_check2.constprop.0 (./include/net/xfrm.h:1311)
  Call Trace:
   <IRQ>
   udpv6_queue_rcv_one_skb (./include/net/xfrm.h:1353 net/ipv6/udp.c:820)
   udpv6_queue_rcv_skb (net/ipv6/udp.c:899 net/ipv6/udp.c:885)
   udp6_unicast_rcv_skb (net/ipv6/udp.c:1037)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:538)
   ip6_input (... net/ipv6/ip6_input.c:549)
   ipv6_rcv (... net/ipv6/ip6_input.c:351)
   __netif_receive_skb_one_core (net/core/dev.c:6451)
   process_backlog (net/core/dev.c:6564 net/core/dev.c:6915)
   __napi_poll (net/core/dev.c:8001)
   net_rx_action (net/core/dev.c:8064 net/core/dev.c:8221)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   ...
   __local_bh_enable_ip (kernel/softirq.c:561 kernel/softirq.c:473)
   __dev_queue_xmit (... net/core/dev.c:5135)
   packet_sendmsg (net/packet/af_packet.c:3177 net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:800 net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2290 net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Clear skb->next before passing each segment on, as the similar segment
loops in ip_finish_output_gso() and ip6_finish_output_gso_slowpath_drop()
already do.

Cc: stable@vger.kernel.org
Fixes: cf329aa42b66 ("udp: cope with UDP GRO packet misdirection")
Reported-by: co+24977a105aa177de@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/ipv4/udp.c | 1 +
 net/ipv6/udp.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 2e5562f353f8..a4cd085e3855 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2476,6 +2476,7 @@ static int udp_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, true);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index a6886a0432f9..fabd097f6a32 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -893,6 +893,7 @@ static int udpv6_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, false);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
-- 
2.43.0

