Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877853;
	b=k6NRp17Hi1fx9TL+se+4K5QA75981G+ZrzNLDzAZ3JbEQXqAHcUY1+EtH9VJUWYXnGj/
	 9segj49wuoRmCoG/FT/sQKhu4vrfVdqKpGBltwf46mYIQfRNscQRVxcqbknGzBRsq5iBq
	 liPWCtz37VXUU9zdp1msMVSvKFOZgAdOSwG7AwjH0cakJaIueIjKb0c9hsGTU7/JJLMOm
	 AL1vZ0qof3G7iSnUrSMPvrF8hczdQy4K5rZCNvlUKKrdg9GgrdIb01eHYiA9/pNQESP9M
	 m3z/Ge84XAhXfSRkiDBkk+eFXs7Bl0RY5OFu5rpPIRJFHMFLyF/9NwL026Ut5qUWY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ah69R/NP2JsOpqjXI37aPzy9iat+hUS9I1Iajb56cOY=;
	b=ItjjoeNUuFcA+8C+y6oW57stkzxZLeX6R58uBkC2nFNShm93cW2hKIepsevZEoVMO0l1
	 fdyWUswWLV9w1qs+SIbwkFJZXnZGOmOk6t+ZUuhQP5FFL2ZGctpyMQl4ISej+1pS7KTlb
	 3kegUiAFuxkIovrjFvePyyumYlgv6VbtlxDhOY/a42r+lhQTQPf1lOq9SYh6FYGsIXJT1
	 O8Ax/fHOgcPZ3e4gqQwm2x58hKx2wWyyK5oz1bUy6IEgpUX/WVYvQUaJDOv1vp147qbf+
	 yU9gy3NUuvDO92guBvZwIrQMVvH+VqZJZQJkzZoOhIItYDJJ7Y9r70g6ApC97cn7oRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A6EV/o8m";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9FA606CB76
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9FA606CB76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6EV/o8m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so472112eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877852; x=1798482652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ah69R/NP2JsOpqjXI37aPzy9iat+hUS9I1Iajb56cOY=;
        b=A6EV/o8mkimJG5vQXUpkyvM2SKZCmHmX3gQxFUIH8D5F5cEEPynw44KXumAqF81zMw
         aSxbx0pkffJFM2oDfADU/jC5KIQVOfhhKU8+QObsjOE+YEDvCVTzJUWcfz9q9fQJB2Tv
         AHr51Tf7PAa94iPXUGrtzpmP9y9stnZTkFMR4xb2dZTTKnKBMCahnqHRZrmNKLlLsNwE
         QUzKofbD1tJRwnntqSI3/bPYalU/ke7HTLjQJuku00pdkj9t+tZZv1m1iRHTVZ5jP8Hq
         Mak3qWVoo8MsRsb8NAI3pdmaXQ5bq46gUn0f2nASvdZ8IH04YUIvLQA6YgnTKJkAcLJ3
         TvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877852; x=1798482652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ah69R/NP2JsOpqjXI37aPzy9iat+hUS9I1Iajb56cOY=;
        b=T5mY9LwxzyXuV7hJBOzYeZlxxM45OUJ6YHtex7iRcgPFh4zpUivewmfEiW4VVNbuKG
         OW7W8OuywTMnn1OMa80jqHbw/b50iLchKc6DSaHTRKNLuMGb8oEpZkVph/tsqYlKXvNf
         9lqx9eifr5LW4Wx4a6hUnTXmnM7v+x+3Ov+eU9+cd5FJo08uFCEoqlEm3JXNppvBzirR
         4XVsmbQ35E1Pv2uiA8K426cLOxsQqqMX+oWMODW3osivitziitXAde07Vp2YIER3z2Rr
         Yg9bCf0uqDh9mVAxS2Q+eC6KzYTI5mzwUFR+cXEcgtO0Q7VbjHytmRxBu4rXU/QGL+HW
         Hxjg==
X-Gm-Message-State: AB4q+uHfGisxsyLx3G1AG51gCo4tMXHxoRSMEORMB1BsxLhwHdLY9fPU
	I+mXwp0rZF3N/f8okZXT9WhAqP5s8bR371Dgs32MlacF0JVbxtViO5t2
X-Gm-Gg: AZFdTZe+fAimDzaCvYY0EhS4zzJnJvKVeoDLDV1Z5ZvLM0ahsvufh1RdI+fDEpml8RX
	WVLuv+DVYiGu/4mbPZdjhUtcJaiOMoBw32TUMhppI6Yu2VLLGe0FCfIv/3TzASLVKhXLQbRLMLB
	uBrJWcFsq6759hZXfqij1xy4ibbEE0bxJvsU/9bSsm4ViJn3P73CG2ZjDcFEpvmp7iutqc96RCC
	RQa0XPX2Mk9xL16CkbprnWqK4dLUWLNs0WXNFCiLXZafm4ZwgYD5VcUorhqt2YVkHA2ASdTxr2a
	9Gy9UUOz6DtmSVhACxBrSXCJW1oyDWbP+/jUbuZUwOPH2bzcMoWg3zoZ/+zitl+cgpCoJJdAUVs
	V5Hkz/s3+Le/yG2lCcVsyNhi/qptE+v6AqgAm6PGn/QtWCrm2nZjcmqQnV/tu3a6XPOK4xZD3z3
	+pSrIIIxfIXeenOxnEY1lZXh6/2kD1LjPh4fz3Ut+SqnYoIjn3CvQWPrircG+nTwyMArfouIOgE
	xNn/O+cciYA4iqyE0r4vDQKZUp4+ur9gsQcKz+XKHZs9r8eEQNj4P4nb4QHxhtpXo/7TMcDWVfc
	f3lNAKV26DGaVDeMIQdZ1I0Cxru+REB5CleRfC4BWoM/gFIV4qsFMX6en95tc0npxwZjKEdR+Kj
	NuKD5hSpmJqKoHmqyxZWzvZ0=
X-Received: by 2002:a05:7300:8bac:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38ad46ab608mr1066197eec.4.1797877851482;
        Mon, 21 Dec 2026 10:30:51 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm28425452eec.12.2026.12.21.10.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:30:51 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	co+e2314469e27fe82e@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
Date: Mon, 21 Dec 2026 10:08:57 -0800
Message-ID: <20261221180854.2398402-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

gre_gso_segment() computes outer_hlen via skb_tnl_header_len(skb) after
skb_mac_gso_segment() returns, measuring from SKB_GSO_CB(skb)->mac_offset
to the parent skb's current mac_header. When GRE is stacked with
nsh_gso_segment() (ETH_P_NSH), inner NSH leaves the parent
skb->mac_header advanced past the NSH header while restoring only the
segments, and outer NSH keeps SKB_GSO_CB(skb)->mac_offset at the
outermost frame start while advancing skb->mac_header to GRE's outer
header. In either direction outer_hlen double-counts the NSH layer; when
that excess exceeds outer headroom, __skb_push() moves skb->data below
skb->head, skb_reset_mac_header() truncates the negative delta into the
16-bit skb->mac_header, and the outer L3 GSO caller writes out of bounds:

  BUG: KASAN: slab-out-of-bounds in inet_gso_segment (net/ipv4/af_inet.c:1447)
  Write of size 2 at addr ffff888024b8a640 by task exploit/196
  Call Trace:
   inet_gso_segment (net/ipv4/af_inet.c:1447)
   skb_mac_gso_segment (net/core/gso.c:53)
   __skb_gso_segment (net/core/gso.c:129)
   validate_xmit_skb (net/core/dev.c:4240)
   __dev_queue_xmit (net/core/dev.c:5089)
   ip_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour.h:538 include/net/neighbour.h:552 net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:258 net/ipv4/ip_output.c:309)
   ip_finish_output (net/ipv4/ip_output.c:326)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_local_out (include/net/dst.h:471 net/ipv4/ip_output.c:131)
   iptunnel_xmit (net/ipv4/ip_tunnel_core.c:97)
   ip_tunnel_xmit (net/ipv4/ip_tunnel.c:854)
   __gre_xmit (net/ipv4/ip_gre.c:488)
   gre_tap_xmit (net/ipv4/ip_gre.c:783)
   ...
   __tcp_transmit_skb (net/ipv4/tcp_output.c:1772)
   tcp_write_xmit (net/ipv4/tcp_output.c:3126)
   __tcp_push_pending_frames (net/ipv4/tcp_output.c:3309)
   tcp_sendmsg_locked (net/ipv4/tcp.c:1408)
   tcp_sendmsg (net/ipv4/tcp.c:1467)
   inet6_sendmsg (net/ipv6/af_inet6.c:638)
   __sock_sendmsg (net/socket.c:800 net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2290)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Compute outer_hlen as skb->mac_header - mac_offset (and gre_offset from
it) before skb_mac_gso_segment(), pushing only GRE's own outer headers
while preserving SKB_GSO_CB(skb)->mac_offset for skb_segment() and
udp6_ufo_fragment(). 

Prepared with AI coding assistant support and
compile-tested with W=1 (prior QEMU reproduction verified on v7.4-rc5).

Fixes: c411ed854584 ("nsh: add GSO support")
Cc: stable@vger.kernel.org
Reported-by: <co+e2314469e27fe82e@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/ipv4/gre_offload.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
index c8129782d39d..327262285219 100644
--- a/net/ipv4/gre_offload.c
+++ b/net/ipv4/gre_offload.c
@@ -54,6 +54,9 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
 	offload_csum = !!(need_csum && !need_ipsec &&
 			  (skb->dev->features & NETIF_F_HW_CSUM));
 
+	outer_hlen = skb->mac_header - mac_offset;
+	gre_offset = outer_hlen - tnl_hlen;
+
 	/* segment inner packet. */
 	segs = skb_mac_gso_segment(skb, features);
 	if (IS_ERR_OR_NULL(segs)) {
@@ -64,8 +67,6 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
 
 	gso_partial = !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
 
-	outer_hlen = skb_tnl_header_len(skb);
-	gre_offset = outer_hlen - tnl_hlen;
 	skb = segs;
 	do {
 		struct gre_base_hdr *greh;

-- 
2.56.1

