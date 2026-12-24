Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071798;
	b=xOXR4guYIbEKYpQ+2KEDZJb2X8J1L740ALyNxzpSa6VpLj3IT3K9JmyAnc2HVSmc7b5N
	 OOArDk6Fb4FoBLJTnsWZPTHb1xhiTfDn9cAhp1t6HS/ri/xU4ia1AWNtNxSNUNDyUgJwJ
	 LFJ+DabrY2iIZ/H0UwVJLNZS0IVl5HD5CWhsclyy9c/w06+TSxDeiubJEzRIsebx7gUAD
	 bsQZIC8l3/Rsj7pyyt0QP3ME3/2mWIOHveTanYW/al0QfwSawgjyhWq+f0Yn56Sx8aYEm
	 l2Fhv+O6cLqzrfZh4sbjNBDiIiTvFPz+qd69uXvX9ZtWXCCiiQZmkNDIOtlTBeN5LuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
	b=FByGwADcBjQJxrqltckpyvagyS13wXx7K+gfwF+16oi1w3yI00lRDe+qqXpPzY+QBCbx
	 rZBHj002gg9MU6ne9S6EBUyFiyhKlwjuQtyuFIAvLTh0O1m67AiWsvBQS//vxmynwN7Ij
	 U+zpUss0x3G6X5gNhOlj3J4xt4iE3+CUZAvA00k4gtaocryw3M0WaYIXHplj8T63zo2rG
	 Kb6VohYzt/ycqDUCJLOT2D6vQP/8itkRNEUTBwrphQuFdL0ldzTW6Qd6wiCsdisjBfZqA
	 Dcs3ofkRQ+QmJKv4GftldPCipyCm4kD5Ugpg+9bDnOE/HtkIhOpkERMeAUwiHViV9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="b61AmD/Q";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A72C606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A72C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=b61AmD/Q
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so1385153eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798071796; x=1798676596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
        b=b61AmD/QnKVK5TX1st5VPt6nzFxu6ZGAqCKGtLMrc+N6hzj79zYgcYDSjXoOW5LZA3
         tMzgVAcZvgJnNsWoIi5SGmqLrwF5kr/sS9x3Fjppn0TD95Be4NixyOe0d0ai11j3+w2V
         QjhQ45JVTCTsq1zt5wxhly5ycII7mPYUxjBYw/11CSSRbNpmZxhXLj1ros4HHVqWrx87
         Q3/Lix3w5WrAimgFCz/U9Tc/+zUD1t1jt6KmS2J8tmg8+V6wfecxWqJU3gATAyv1TB7x
         kMe/aDdlnKuKY0Z9MaoJ7ZAewaHwWh4ee3WNj3KNXZ2iLiKgTJJX40HGHngGH4UNdl4E
         neGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071796; x=1798676596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
        b=RvAMyGjhuqzcXFjXhpnsHk7qZWdeLM128g+zEXuRiHuDbyQ/6ndst0uoHlAbIHm3Np
         j3sBXALQKFDnqaCvLcfE/nwrC6gtwN/rN6bEy9NTpZL1p9MEimMjGDvAndNTj5ljvuV9
         JLLDTZxqMYwuUcalmWPXbLDR1czk9F135kMEl9w3F/63/XwCJLPzlDNs0jwgCc9qJbWC
         Evr0AwFG4QNvrELrQoIyf+IiX4fxveGzvITGW1BB8EpSuL6GnbVK0uIp//ZcQZF22QZa
         HlABQvQzelwEGMJzn6ZR4s92JHu+gwWdZkfBISRt8/ftQRPItAw8V6jSEceQJhR4nfvj
         dl5Q==
X-Forwarded-Encrypted: i=1; AL+hErE2ktqxxBKTn+ctINLU6VPjfraTs5bk+tVjuZSIgsOt/U9JixGK6ZPbzmdOapk9QCcL8QIra0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzHzcgfceJmRIS8JR55gygXAQUO8HFk0GYHS4MS9Q/uBCh+Z/9
	7pfWjKNBEFcaKjylzj5CCvmKapQJagyndyhcsGshpomQMyFu2KslbsaZM+K6d713mw==
X-Gm-Gg: AZFdTZdDH3NqhqStYnOM7Ub5qUvS0PyvGTmxKUOfJOPvZB3Bo/dDzP/fFJ25ItEgNj+
	9EgzrShZWa3LYmCxCNohiIDLswqQkwyQ6yy7CsjMY1umO/7oPomEDkM0gdYOskUMRiNUP5ROLUS
	mYuN5gshGevUg+2VBhq7cjUAPqJyZvQCLtfm6u8FfW7cQBrnrt+hrQBuLb/iORajbDWpryz0+55
	39dpxaA6AsKaaL+AA2jjq1jQGDodKzSOhyOUTnEjVodgAdJ/DyxBMmEwn/yFzoGVsIKQTwI+f+6
	rpO/jI7tI524xQBq57P9zUF/FXDCIkaTmXrK4fPpdK2P9Fj7w9EiNRLHsQG4GzQIkUI4PbiBopr
	zCcXe/mlL98ZyZz6FvCgpuGDvgmomBBY0G30mpyhBpwkcmO7Uo9Vx6FBjYa5+7ElDsS+VdIiIN/
	cBZ8gt/8gTNwXH0weJPHgwq4NfzN281seJXXXt7yh1mwyYdsTwqx+TV/5S+i2g6sYBUaGWZ3hp3
	IvHUHhJ58/pMQ3i1hlMDaT19bnDbF1pZvwnH17MJDTq4tJEIxJEyowDkTE1DjUF13SK2olS4faA
	XSmDd1AS0vMvlHL5/Wt2dkqQXdHLBYpqGYENmKygeE3aY3wp4MW32gaoqhtx2ljjDANnx2fm9XM
	bUG0oI8iTpTw=
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr9981639eec.30.1798071796321;
        Wed, 23 Dec 2026 16:23:16 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm44100988c88.3.2026.12.23.16.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:23:16 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+827bbd373380a2af@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
Date: Wed, 23 Dec 2026 17:23:14 -0700
Message-ID: <20261224002314.3266624-1-xmei5@asu.edu>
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

For a CHECKSUM_PARTIAL skb, csum_start is whatever the source put
there: skb_partial_csum_set() accepts any value that fits the linear
area, so it need not point at the transport header, which is the
contract the rest of the stack assumes.  skb_segment_list() copies it
from the head skb onto every frag_list member and rebases it only by
the headroom delta, so a member shorter than the head is left with a
csum_start past the end of its own skb head.  lco_csum() then
dereferences csum_start + csum_offset and walks from the transport
header to csum_start, out of bounds.

Both GSO entry points test for this, and both skip the test on the
fraglist path: __udp_gso_segment() exempts SKB_GSO_FRAGLIST from its
skb_checksum_start() == skb_transport_header() test, while
tcp4_gso_segment() and tcp6_gso_segment() return
__tcp*_gso_segment_list() before reaching the equivalent test in
tcp_gso_segment().  The UDP exemption assumed csum_start is unset on
the fraglist GRO path, but it is unset only when the skb is not
CHECKSUM_PARTIAL, where those bytes hold skb->csum.

Test it in skb_gso_fraglist_ok() rather than in each segmentation
function: it is the single gate in front of skb_segment_list(), so one
test covers the UDP arm and both TCP arms, and it is where
commit ab5b219a7340 ("net: gso: fall back to skb_segment when fraglist
cannot satisfy checksum") put the sibling CHECKSUM_PARTIAL test.
Returning false rather than -EINVAL keeps the packet: every fallback
path re-derives csum_start before anything reads it - udp_offload.c
after __skb_linearize(), tcp_offload.c and tcpv6_offload.c through
__tcp_v{4,6}_send_check().  Gating on CHECKSUM_PARTIAL leaves the case
commit b128ed5ab273 ("udp: fix receiving fraglist GSO packets") fixed
working, since a csum_start that already points at the transport header
compares equal.

  BUG: KASAN: slab-out-of-bounds in __gre_xmit (skbuff.h:5415 gre.h:135)
  Read of size 2 at addr ffff888021c44600 by task napi/tun0-0/207
  Call Trace:
   __gre_xmit (skbuff.h:5415 gre.h:135 ...)
   ipgre_xmit (net/ipv4/ip_gre.c:694)
   dev_hard_start_xmit (net/core/dev.c:4072 net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:314 net/ipv4/ip_output.c:296)
   ip_finish_output (net/ipv4/ip_output.c:324)
   ip_output (net/ipv4/ip_output.c:437)
   ip_forward_finish (net/ipv4/ip_forward.c:80)
   ip_forward (net/ipv4/ip_forward.c:162)
   ip_sublist_rcv_finish (net/ipv4/ip_input.c:629)
   ip_sublist_rcv (net/ipv4/ip_input.c:681 net/ipv4/ip_input.c:689)
   tun_napi_poll (drivers/net/tun.c:263 drivers/net/tun.c:274)
   __napi_poll (net/core/dev.c:8022)
   napi_threaded_poll_loop (net/core/dev.c:8142)
   napi_threaded_poll (net/core/dev.c:8197)
   kthread (kernel/kthread.c:436)
   ret_from_fork (arch/x86/kernel/process.c:158)
   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
  The buggy address is located 0 bytes to the right of
   allocated 704-byte region [ffff888021c44340, ffff888021c44600)

Cc: stable@vger.kernel.org
Fixes: 89add40066f9 ("net: drop bad gso csum_start and offset in virtio_net_hdr")
Fixes: b128ed5ab273 ("udp: fix receiving fraglist GSO packets")
Reported-by: co+827bbd373380a2af@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the crash on a stock latest upstream kernel.

 include/net/gso.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/net/gso.h b/include/net/gso.h
index 6cf6a6dee234..df7f20e0af92 100644
--- a/include/net/gso.h
+++ b/include/net/gso.h
@@ -69,6 +69,10 @@ static inline bool skb_gso_fraglist_ok(const struct sk_buff *skb,
 	    !can_checksum_protocol(features, proto))
 		return false;
 
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    skb_checksum_start(skb) != skb_transport_header(skb))
+		return false;
+
 	return true;
 }
 
-- 
2.43.0

