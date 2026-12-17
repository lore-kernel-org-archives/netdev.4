Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499941;
	b=uHgtv5ZX/bKkxCCNKLcGvooB7fC/8P8Xh7ojnPrX8rSlBraRga8OYgPbhocxj3LSBMrg
	 WIPrkBDtbtW+/1SX1STnxPntjF1vONJHKy/9FcRH5jCS9csrsJfQsx9Exu9QlDeBgsibp
	 wZdYE7TrCogH9YEKHV2Qo3zqnnVFJ39H7F2g2vavM8yyJ9Cv+2/DMtI6eyOX1etLSdmjw
	 w1sfqZGiNF3kszYEEgHKJRC+d12MoEQ16YvsZzturJ42SYObM1WmimH5AqWpFgQDO/lp3
	 +YncXsZeC29U3osr9N5K7MVOVfZ3jmNX3FdD1jgZQGLD56+54/NLX0fV2QtsBYRRy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
	b=Jhwvlzkt/vFsVYuPwP6or02IoTCcno/qLcVeLdwl0YJLl09h069T+MyNFjWDa0dIw70u
	 PCDr7rq425hsgZc7ByfNjo7BnwORZP++itDftV0Jun/LzIFKBgBkhT67frF+CBL9lgMUX
	 1Z8zi503RbPP1qi+hFlewpNWkN5h0rZBW+PW8eyQ6+CZOHGPCFkvqSTFvufsKkrecr5l9
	 0vPoR0tvsKHOHxyhlsdofjuXnLwKEU1UfpZYfXT2G7WV3k2ngB79fbNdKYtZO66fjD7Ri
	 VnCARfDBT7zcqbOBlgfeuVOwpv0yEJQrCzbh48hL3aUaRjCjAu9wbjP+Af1QnpG+zGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=XhqWYAmq;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A12F606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A12F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=XhqWYAmq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f533bc59c2so3559095ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797499940; x=1798104740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
        b=XhqWYAmqkjJb+ei5O+kjARLU62FTlb4wcySlCDE2fm+arKEXmFKmnuwVagFsa73qUQ
         ccrIHKkeYeN6qyJFN7cqSqwm4KC3VYFtFUYcUWdrc/ulzcgAM0rhQPNotDMK6A5EN/O5
         edE5e5naGWxBU0tRZYYkGkf7hJJIcw9lz3Gxwec4DhpP5RSQKtrKn/8FV24AyuIHMlA7
         N3GMoJK5fcZZh63Yie8LyX8RVtuVSuqySSDVHwxQX+5FbNOR0awX7xOBLP4y5EFKDcaG
         6PfVdgA3sCEIE8/DAbQXEZ4r2yLF1Q0JKmlbIw5haPYQPV7VSDaNbSmvzQvZobymHF8t
         pWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499940; x=1798104740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
        b=N/hlAu0+6y+K8Lo27Ti3q3/i582aX8n1FyJO1ydRmIHx5yvya3aOrqmpKhbo00A3R2
         hGIP2Z3KeQIZ7uFQ2Avq2/fuQdRSXZt3JvxTlMuLaexPvx0rdvlxuALsd9S9Zg0A0vdF
         LkA+42A3ll3DvfUWw3B5Ab6V/X6d2y1FR/8sralhPlgVimnen0Isg4eDmG/rHzkJjYiG
         24Lham3SEvIBymjf2dv8UItQ9uKL27dqswh/zZm+1lf+aJ+wfZ7yR5IxXkTlWRDVuQwt
         3vce9CbvFOSBi55LWXtufsLNz0OYonb/q8xSwvr1pRcnzYwMFVpj0lama3/Ma38qq81B
         aidQ==
X-Forwarded-Encrypted: i=1; AL+hErGwJY9jXFiFQ8mUIKfJudWpzSjGBKUVqb1fu6SrVK0TfGJXdH5HTF7EolKs7NVl+GOEGlVS8bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNYWHbfVYMnhol6CG9SKmruRDcWpq3Fxi0qu2NDt723lOkGQLp
	qrnMxtRmpBeaywEMBym13XHdtla0VgTlPjnT0jh80MiMWbPiXtDIx1DWJ6Johi4xN7PV
X-Gm-Gg: AZFdTZdcmET9UeHwHNjfYL6dhDaUymchwcOV4YKaTGYrg2r8eloJiJPcGbPDVbp8RhK
	7jfLGkYXzKFxWYiQiKYPp8TNrasIygzvC9/W7UyFkSWzbPZaazQ4n7z/+Zsk7ZaRkpfk5EIBErX
	qCgRQHk9Fne4YntdvFXsdlkYRVCVUh9HbMOl5PongpVe3M+n2iA5uPIr6EZcy78P07SM71aPgLW
	XQp5LxaDlsf+G3mFggEkVfmSPufWgOrJeW0UCtLQAlQap1SKB6dFWBBLEj0YLU24Bgn+f2J/1lj
	UBZScdqjiz+g4Kd7wK3MZKrXd3s24gmQKeXxmsZszCay3py6cDyzu/Ah6VghT4HdD7nwqyGH+vh
	RL8r19oSLmrs4Z86nJVc2uSHEAQU1SPTzgu3sA4Dn9bg83Ltk8UH1h0aIdOW5gCMI1YbYNswYsO
	T/YkRCQ4dptvZ1LKIDm7sSd3pRXA+oBq8ycvUaWgxUJyhLlvQY2qFFm/BLWae/XRmMHSDhW/Z5Y
	cohxsQbAxygALZUh++NCGItiD7WDvpHm8v6A8NmT0+n+15JOIrYQyMeJfDfyfCcunBLDvnYQM5o
	8JOC/scNDGnaJr4uE9Legx+lhiFDF1mfuokTVOPeijTBOw==
X-Received: by 2002:a17:902:dad0:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f548b4fc24mr11578215ad.38.1797499940440;
        Thu, 17 Dec 2026 01:32:20 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm31688705ad.25.2026.12.17.01.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:20 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Sabrina Dubroca <sd@queasysnail.net>
Subject: [PATCH net] net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
Date: Thu, 17 Dec 2026 09:32:04 +0000
Message-ID: <20261217093204.1095823-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

When a stream message starts in an skb that has a frag_list, such as a
TCP segment reassembled from IP fragments, strparser wraps that skb in
a new empty one from alloc_skb_for_msg().  __copy_skb_header() gives
the wrapper the header offsets of the first skb, but they are offsets
from skb->head, and the wrapper's head does not hold those headers.

espintcp then pulls the message into the wrapper and hands it to
xfrm4_rcv_encap(), so the "IPv4 header" that xfrm finds there is
stream data from the TCP peer.  It is used for the SA lookup, and when
its ihl is larger than the room before skb->data, esp_input_done2()
wraps the transport header and xfrm4_transport_input() calls memmove()
with a length of -65476:

  BUG: KASAN: out-of-bounds in xfrm_input+0x3035/0x4090
  Read of size 18446744073709486140 at addr ff1100004c414d10
   xfrm4_transport_input (net/xfrm/xfrm_input.c:401)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   handle_esp (net/xfrm/espintcp.c:56)
   strp_recv (net/strparser/strparser.c:301)

A user in a user namespace can trigger this over loopback.  Without
KASAN the memmove() overwrites the memory after the skb until it
faults, and the machine goes down.

Copy the first skb's headroom into the wrapper, so that the copied offsets
lead to the same headers.  ESP-in-TCP messages that start in such an skb
are then also decrypted with their real addresses; today they are dropped.

Fix it here rather than in espintcp, which cannot tell the wrapper from
strparser's usual clone of the first skb.  The other strparser users,
KCM, sockmap and ovpn, do not read these headers; for them the copy is
a small cost, paid only when a message starts in such an skb.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested with KASAN on net/main 57f37cc793dc and Linus' master
db76e4b3b62c: our fuzzer's program (IP-fragmented TCP over loopback, a
fake IPv4 header with ihl 15 in an IKE message ahead of the ESP one)
reported in 14 of 14 runs before the fix, 4 as uid 65534 with no
capabilities, and in none of 22 after.  A message that fits in one
segment is decrypted on both kernels.  Reproducer available on request.

 net/core/skbuff.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..9891b22769d0 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1642,12 +1642,20 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
  */
 struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
 {
+	unsigned int headroom = skb_headroom(first);
 	struct sk_buff *n;
 
-	n = alloc_skb(0, GFP_ATOMIC);
+	n = alloc_skb(headroom, GFP_ATOMIC);
 	if (!n)
 		return NULL;
 
+	/* __copy_skb_header() copies the header offsets of @first, which
+	 * point into its headroom.  Copy the headroom as well, so that the
+	 * offsets still lead to its headers.
+	 */
+	skb_reserve(n, headroom);
+	memcpy(n->head, first->head, headroom);
+
 	n->len = first->len;
 	n->data_len = first->len;
 	n->truesize = first->truesize;
-- 
2.53.0

