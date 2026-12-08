Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696922;
	b=ko0o6MK6u7k2h1Np6ui+m0njt9IHBPm8hBNptYoIycRcxoKgPeXfO6C/ga3zmlyb260A
	 Yv7ChQ69waNCC7ra4jXVLELBqLMMGtVqlvNLOcCluvzrkQDKLp9RJYN/hv5jothl2Z457
	 vlaoKL4iCUP0pYErtcnNKHTymuh20bLkTGcVOOXP+BQKWshoVaNFtedYEn0qjy6Cprhdc
	 WnfJyC/YbLgt/W3F+1dqjyLW3Fg6U/oqaJ46fBwpw91wOCZv7RlMNLm9uDgO8Xdv4WSVO
	 qp+/GqdQE+C+B2ivbaWIYN+INctg7oaEc1X3v/qD1IbVzfcrGGCRqDNdDluTvAUzk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rlvhxi+6YGJxgE79dY8XLI91ainNsqQfv9//BiPuA3M=;
	b=RJZAZTr/MpWBGI4jjIIA40RoayTKaTEPC4exyI6PEBJdaYciZqtvmxmEdWoFp08DTt1R
	 F/O0U+x4aQNpPTalpBscK749ezfEcV1btHog96BnugI/PBZEZT6J5j5d273Xb9ahFy8UN
	 oLC2IcYB0DAFKXpMNWzYd0B6tjLJp2ykC4AauOH3+4hWmq2xeTeD7qeg7m8C3UF5BTqcO
	 v8tVBl7ibSnT1Y3jrLKVjMKMhOnvyRU7SjrSl0nWX0TISMxl8ZxmmoZo+F7Ld1iy+6Nk3
	 gEAcrtBn3PfeIUSpw/0id/sGTFQFOYC2hGU9OS2KAXCmZ7L8Kjo5sMI+HzNym2NmPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=waDkIW7o;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA065606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA065606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=waDkIW7o
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1881124a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696921; x=1797301721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlvhxi+6YGJxgE79dY8XLI91ainNsqQfv9//BiPuA3M=;
        b=waDkIW7o+f2dZ3Vsu2dEbiD+1L83EosCIborFxz+wOONNSFjJhybRiOae/nPDWJsVX
         i3tNr4L6RwIG7twYf8U5WZV/RslIDw0cpyXX8y60wvnvzLrtBvgB6yEnLQtvkrAR7qim
         5UpdTxNikeH627HkvquGopR9WmGDpHcxAq5x1XWhEuzT7gQYejG/nA9V+Z3I1sD73ZmD
         oUL4ZGdy4s61hkedTp7IaAzgLsR/fOxYwhVdUL1qxOY2QWnynZxUilte1iAd3BQAwnHE
         Db3n+y5qWYiVdC9hOG/oWQSe77m5DJ8XELtVPNivaUbFit7xkB030RfTBshBgpsIo1TZ
         vzLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696921; x=1797301721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlvhxi+6YGJxgE79dY8XLI91ainNsqQfv9//BiPuA3M=;
        b=FZJAXET+QVsoX0PwAd7ULIjVy4/zo7VZ8VvH1Lhlup+jBOEX4j2TciemXsX4/4dv3x
         FbJ6VOKSTetPeYpYB+L1pFFz//wl9jfNtXw7+LitnYfJjfGhE3ifMMnIzbRdEfiiLIN7
         7MQdwUVcCz4s2+5GJz9tn/ghZKUX5YY6prVKaIiAZE35fgasiivdQILnCmKsKtRrYWAz
         TCzbgrmPRw192hIVAAXTDpbbmuA3e1CE4Qinu7IVjyfjWEYHKN/9hsnkA2JhZ2juNhI4
         +Uv0f6Zbs5LvTzAYzPreoogs+sTONIA5E980RRjpX/ob+EEqwAM1+jzvRRWRaCygcCxQ
         nDdw==
X-Forwarded-Encrypted: i=1; AL+hErGgWgV/cVXccsUz+DFNbBonyk2yH7Fvspfte+qMR4UUSkXZFya1Lx9nEA1v4pK1/L6K79N+++M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3V2+L4ccy27FSb/e8X14E1/CJXCzGw7tvcr6US70398iDKG/Z
	Wm2iyX6cddhOlz/MahEc8JBc+7UMLlI0s/oEOantM7VmRhr4TrnFj/Kq
X-Gm-Gg: AZFdTZff9B5F5vGhR/wNjh2t2IUjDLLa7J1STB4/QidSiOpUXXEvHN5S8D/kyehkkIm
	PPGPKmTL7ZZoTUpX0novXuAPceaZlb0Os6Ag6WIkd/5EtGBaWN0Lr5hfLgHdvbmDA3hXjFoJg9G
	/jH6Ex7xt8wrmGWAq8JQCr8wLtgW+sX/EWHmHN2IZ3dTB0jUVXJfXEfPGqnyxWabg5rjDMmowet
	T7wmXbh4b7wPEAWMwmocmxb1B6UjwZ4JrACHCiZrw6EoQzKZkHra9nETmTX9uoRM86hSNaTdKgI
	4yoGFYvAhFull56IQhP39slH3lnnJoHTiEeX97naVjfroQ6kH5scIOyjVfl1+NuvTbOm8bIS9+7
	IMGxLJvchamXN1vfkjDYvPM7yOlgfd+AptCS4WDcyQ5blnDXGYm9F43Kl6JGULwFaPDNr9bGSl+
	8H6LZQRyAuo04ReK1juoVupKIkReA5S90S/9QM85iBiyrqLqy/cX+F7RnEipNIugc588OcIxP0B
	LvyJP78kHbiYsfKKsYHBSftj6DJt+iSdf6ARo6rejqfhrOibEyaQwqAKOwSaMgq/ctMf4Jx2t6R
	eabYK1VPHp7RQZpX0Fsbhf1x9QhcnLANiZrj+FSxAUWCd5pmCi5RYJODBZDzFQ86a9C0T7wFRA=
	=
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr11283955a91.0.1796696920892;
        Mon, 07 Dec 2026 18:28:40 -0800 (PST)
Received: from JIAPENGLIN-MC0.tencent.com ([43.132.141.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f885c18sm523419a91.4.2026.12.07.18.28.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 18:28:40 -0800 (PST)
From: Lin Jiapeng <ljp1205831794@gmail.com>
To: aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	steffen.klassert@secunet.com,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Cc: Lin Jiapeng <jiapenglin@tencent.com>,
	TencentOS Corvus AI <corvus@tencent.com>
Subject: [PATCH net] openvswitch: unlink GSO segments before freeing them
Date: Tue,  8 Dec 2026 10:26:26 +0800
Message-ID: <20261208022724.7530-1-ljp1205831794@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Lin Jiapeng <jiapenglin@tencent.com>

queue_gso_packets() segments a GSO skb for userspace upcalls and releases
the segment list before later actions continue with the original skb.
Commit ee01b2f2d7d0 ("net: gso: fix ownership in __udp_gso_segment")
repaired socket ownership on this path but did not cover segment-list
links. TencentOS Corvus AI found this remaining lifetime problem and
reproduced a KASAN slab-use-after-free in dev_hard_start_xmit().

For fraglist GSO, skb_segment_list() links the original head to its
segments, takes another head reference, and returns the original head.
Consuming every returned segment drops that extra reference but frees the
remaining segments, so the surviving original head still points at freed
memory. A later output action then walks that stale list. Clearing the
links in skb_segment_list() is not an option because the linked list is
its return contract. The unpatched kernel produced this report:

  [   84.780079] BUG: KASAN: slab-use-after-free in dev_hard_start_xmit+0x55d/0x650
  [   84.780603] Read of size 8 at addr ff1100010ce18c80 by task swapper/1/0
  [   84.781144] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.4.0-rc6 #1 PREEMPT(lazy) 
  [   84.781500] Call Trace:
  [   84.782334]  dev_hard_start_xmit+0x55d/0x650
  [   84.782436]  __dev_queue_xmit+0x1871/0x3a50
  [   84.782992]  ovs_vport_send+0x28b/0x720
  [   84.783081]  do_output+0x1f7/0x5c0
  [   84.783225]  do_execute_actions+0x5fc0/0x79f0
  [   84.783541]  ovs_execute_actions+0xdd/0x420
  [   84.783823]  ovs_dp_process_packet+0x23b/0x570
  [   84.784133]  ovs_vport_receive+0x249/0x3b0
  [   84.785172]  __netif_receive_skb_core.constprop.0+0x57d/0x2f70
  [   84.791006] Allocated by task 449:
  [   84.791324]  __kasan_slab_alloc+0x63/0x80
  [   84.791395]  kmem_cache_alloc_node_noprof+0x1ea/0x520
  [   84.791480]  __alloc_skb+0xfe/0x650
  [   84.791534]  alloc_skb_with_frags+0x91/0x6e0
  [   84.791604]  sock_alloc_send_pskb+0x975/0xb40
  [   84.791659]  packet_sendmsg+0x1a73/0x4dd0
  [   84.791952] Freed by task 0:
  [   84.792254]  __kasan_slab_free+0x57/0x80
  [   84.792324]  kmem_cache_free+0xed/0x4e0
  [   84.792376]  kfree_skbmem+0x16f/0x1f0
  [   84.792422]  consume_skb+0x10e/0x2e0
  [   84.792491]  queue_gso_packets+0x27d/0x410
  [   84.792557]  ovs_dp_upcall+0x12b/0x4e0
  [   84.792628]  do_execute_actions+0x235f/0x79f0
  [   84.793814] The buggy address belongs to the object at ff1100010ce18c80
  [   84.793814]  which belongs to the cache skbuff_head_cache of size 240
  [   84.793900] The buggy address is located 0 bytes inside of
  [   84.793900]  freed 240-byte region [ff1100010ce18c80, ff1100010ce18d70)
  [   84.796554] Kernel panic - not syncing: KASAN: panic_on_warn set ...

Unlink each segment in queue_gso_packets()'s release loop before consuming
or freeing it. The safe iterator has already saved the next segment, so
all segments are still released after successful and failed upcalls while
the original head is left detached for later actions. This matches the
existing per-segment transmit loops and leaves upcall contents unchanged.

To reproduce this issue with CONFIG_OPENVSWITCH, CONFIG_VETH,
CONFIG_USER_NS, CONFIG_NET_NS, and KASAN enabled, use a process with
CAP_NET_ADMIN in a new user/network namespace to enable veth GRO and
install an OVS flow that sends packets to userspace before output. A
burst of UDP frames forms fraglist GRO without a race. The unpatched kernel
emitted the report above; the patched kernel delivered all 17 segment
upcalls and two output heads without a KASAN report.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
---
 net/openvswitch/datapath.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..bcff6ac0f2f5 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -403,6 +403,7 @@ static int queue_gso_packets(struct datapath *dp, struct sk_buff *skb,
 
 	/* Free all of the segments. */
 	skb_list_walk_safe(segs, skb, nskb) {
+		skb_mark_not_on_list(skb);
 		if (err)
 			kfree_skb(skb);
 		else

-- 
2.55.0

