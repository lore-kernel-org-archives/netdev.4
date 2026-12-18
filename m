Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584401;
	b=FQaG12m0MX2YGvLgXzmyJ8lPYDpUERWvOzBD/uab9lAaMTAxnIHU2Z/smhf3/SfktWFe
	 e9pLVbdg+ZeAL9nGkBozT44Pwp5uybxMTKXGJjfeI8tu3/QUIMStzsfZJjKeeGw+Y92CN
	 gpHGWe33cwXLo723hs5ugaGhD97A9tMPgqu6ikF70ihOifIuudyRmX4vuJyAY6qbS5qfA
	 Qcf2wcb/5f8vPhTa+arBO15WEzZksCoSVh6cxKtRqclA6OkQS7RuQsaxnfv6d9EDIeKLn
	 FvbOkcV7vXYXGoF/g+HqkBek8KcFxgQLZGTyBL7UFzqzTa+WsJv8w7bRBx8evMlHkew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qatoxQGhgCX7oz4hrjXRAVRF5NHkqi7UunuqvW5KkCQ=;
	b=qcBbsA4Rk+pDrWFoXMC84WSqmBGFw2byDtyiwO7e1gtzYH1zgrqTbztlVZ+pNgY8SR/W
	 IHHDRHdbfAbQG2ZXjTYtqKEhDUAOfgOgCkknRPRVMkATwA2Wemldzr/XbFAVjmgW8FyGl
	 hf+Mrr07GFBzdBhVj4szy07wZX2L5uZoKd3UJtHwaN+EuKoQGomkt8oycneBmvO+Peuj9
	 nPB3TDAR7Ex5cRF4mDmpVRdCODq52mV0KQbyrbqAFSKqCp+24BDo4DJYDOwY6uHPcbjRW
	 6YeX1wxKbCpPQMdgMa6dJSaf/y1JzbqBf5RZ1ZsOu8AGLTJqZ4jXhWp61JJwuPpkgwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jvLnLduf;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80987606A338
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80987606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jvLnLduf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55abbe80d3so274946766b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797584400; x=1798189200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qatoxQGhgCX7oz4hrjXRAVRF5NHkqi7UunuqvW5KkCQ=;
        b=jvLnLdufJMRyTLroj8R5O2x7hmgxe4/GzfphAuu3Mt8f/fUQwsqTFBGuk8aKB+9PU/
         foEPBpECxIEKrRoGyQBz4Yvl64fwBEvTE4GwuQ7ulEzuFAMplRJyXzyP3p5zEdpLTl5i
         7+eb6FxGXSdbscHGFeRaWCbzoALYs/7lQycPCBc2ST0IOjorJtxGaog7cPyUfzqh7xlv
         cM2pakmwH9YQMqf4Jn6hd3/0EQG579m9yRsF98hp5OAjbg0sDvS92Vim1NwzVL6mm9mg
         KCP3ojTLTHs4iWbcJKhhM58hORriWUEEiOQU1u8g1Ul3V8lPhghorxnQThDzoo9vK/sU
         ZvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584400; x=1798189200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qatoxQGhgCX7oz4hrjXRAVRF5NHkqi7UunuqvW5KkCQ=;
        b=F53acbk4rUDO53JTcGUZzSVJ1tdeHZ/9G3QM3sds0SFZZSGpZAKY4jEjxWZ4KKa929
         zl0jluxSQoJRejNJheJTgkoI8ol9I6cLIEzviqtnxCVZ1xxGPzzGheVqcCX2yjXvR8bh
         I8zrgevNwBVwTwYjM+3L98/63dcZOfg3MMNruQQR6/Pu1OATsWKWya38G1+/j2xkS+AT
         l4AJmwWwfN5q1W09vq3Hq/7KA7oilSoF5ziEzM6QBSq1x34izLTs5/fNtJRFjvnx9Uws
         yIySbozn3NivUFCYFpZqS8YUXQccmePH0LE5XdMY6hAwAMPbi5n2xtJjEFikYUdYPdam
         cs1Q==
X-Gm-Message-State: AB4q+uH2QpKTYlYXDb803Vwp7zoJxlAoqA0M3Cqbrg+yOZZRBr0kiLQn
	7YHU4MGh1zxSNGnghw1YMWz0X0UFxZvLcX7AdckleeyBf4A2YTSyHMw/XYCqtzTZ5Q==
X-Gm-Gg: AZFdTZc2uhckK3XMLxyMM25+i+wSEQjSYDKKUBUoDdFA9iZBG8ejSdoUuV88cuh9GRd
	unwP/UC5YYH5h/VQOScBMp/keI3NNdH9jBA9e+BDQI3iomt6nM5QIqh9FqBKqFviSAEYzgqFCIy
	aGUIM5W0NMrStFyi6I17ocBZKv/P7jmylo3gehmRKP4fcITZbfrhmOO03+Vq3jVYp96Q9DKvkI4
	4b+gD/7qz6TDJyxw0+Y4GekSNYCuy1EevwYbS3rChGvyq5lYdyuO7vmv7p0ZN6H8wtJlVoirq8j
	2bdmYNHs0aAhh52f2Vs3Ih8nZkaA9k85fZFkolA/TRy90Pi+Rzl5UtQsGmaVQmcgjdspwNsg6mC
	xrXXCgu/HpdI4WrYR+AvRK2FgsEycmnHT658tcNL93CZghIH4V8fQ/hL4HxWUlloHjVTJ7WGRhT
	DGtUmLgNAWj/qgT4o9pNEh+gn+c3sMeKMSoQsV5b+2q+VLLYo0kNZRyfzjfVv0VqsuLymVfyS+D
	3HrIJZmiPW/6eTZ6HqY4XUlo2IymTw0a8fptan/gPuR1MTCggk5ckm84KY+O3mKawNlCjMgW8yS
	m+T9xdS72s0NaHdo+fgpAZfp/Tyo1mcBaUHC51CyER0HxVHYxx60HF1SlP7AKoKeje2iUtv7juY
	lvnOZEmSoXTkeA2s4ZSY5dSjWD23FjuW7RYr40ViditGemiHB0Nlun1n6AhMwuf9ayy5Ir+VpOt
	072Z5QiJP2FQVjeaeBLTQOfzd97wutSIqiJ+aaJZEtG0GcDeuf5+dy5U6xfvA8v13onZmYQo2SD
	fuQBM5Y4QV1+o06zFO9KygAy9vl0eraDLvr6IpbjYmh+A4fsEuCcLaxUYbnSqoDOsKeIPnTVvHw
	AL2Knhswza3SPIxnT+cULLf+lRGzEPUFWYxYEXVov4wUmw/Fc5WyErcdoszS+mYA
X-Received: by 2002:a17:907:7b82:b0:c56:8cdc:84d1 with SMTP id a640c23a62f3a-c56a326f9f3mr328447566b.2.1797584399572;
        Fri, 18 Dec 2026 00:59:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3836972a12.29.2026.12.18.00.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v2 2/2] net/sched: sch_cake: charge an SCTP GSO packet by its own segments
Date: Fri, 18 Dec 2026 09:59:52 +0100
Message-ID: <20261218085957.1308631-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
References: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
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

cake_overhead() charges a GSO skb the overhead of each segment it will
be sent as, taking every segment but the last as gso_size plus the
headers. SCTP builds its GSO skbs with gso_size set to GSO_BY_FRAGS
(0xFFFF), and each skb on the frag list is one packet. For those,
every segment but the last is charged as 65535 bytes plus headers, and
the length of the last one wraps and is charged the mpu, so a
two-packet SCTP skb of 3 kB costs the shaper and the flow's deficit
about 65 kB. Every flow on the qdisc then loses link time to a local
SCTP sender, and the adjusted-size statistics are wrong. CAKE computes
this for every GSO skb it does not split at enqueue, as with
no-split-gso.

Charge a GSO_BY_FRAGS skb per skb on its frag list, each as the
headers in the head plus its own length: the packets SCTP built. That
split holds only while the head carries the headers alone. A tc program
or action that makes part or all of the skb writable pulls packet data
into the head, or the whole frag list, and leaves gso_size and gso_segs
as they were. Such an skb cannot be split into the packets SCTP built
and is charged as the one buffer it is.

A GSO skb that holds only its headers and has gso_segs 0 is charged
nothing, whatever its gso_size: the per-segment sum takes segs - 1 as
-1 and its two terms cancel.
xen-netback sets gso_segs from the payload of a guest's frame and does
not mark it SKB_GSO_DODGY, so a frame that holds only its headers
arrives with gso_segs 0. Charge an skb of at most one segment as one
packet, of its whole length when gso_segs is 0, since qdisc_pkt_len()
has left its headers out then.

Fixes: a729b7f0bd5b ("sch_cake: Add overhead compensation support to the rate shaper")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- Split the charge per frag-list skb only while the head holds just
  the headers ((inner) transport offset plus the SCTP header);
  otherwise charge one packet of skb->len. A tc program or action that
  pulls the whole frag list into the head left gso_segs > 1 and nothing
  to walk, and v1 charged 0 (Sashiko); one that pulls part of it left
  payload in the head, which v1 charged once per segment. skb->len, not
  qdisc_pkt_len(), which adds headers for segments that are not sent.
- Charge an skb of at most one segment as one packet, and one with
  gso_segs 0 as skb->len; the per-segment sum charged it 0 (Willem de
  Bruijn, Sashiko).
- Under QEMU (KVM), CAKE besteffort no-split-gso, 3 runs each:
  with a tc egress BPF program that makes each SCTP GSO skb writable
  over its whole length, a lone SCTP sender under a 100mbit shaper got
  797 to 868 Mbit/s with v1 and 90 to 96 Mbit/s with v2. Pulling the
  headers and 100 payload bytes instead, a kretprobe on cake_overhead()
  showed each pulled skb charged len + (segs - 1) * 146 bytes with v1
  and len with v2. Header-only TCP GSO skbs with gso_segs 0 (gso_size
  1448 and 65535, 20 each) were charged 0 by v1 and 54 bytes, their
  length, by v2.

 net/sched/sch_cake.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 5a0199486f6b1..3cc83314a7a33 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -66,6 +66,7 @@
 #include <linux/u64_stats_sync.h>
 #include <net/netlink.h>
 #include <linux/if_vlan.h>
+#include <linux/sctp.h>
 #include <net/gso.h>
 #include <net/pkt_sched.h>
 #include <net/sch_priv.h>
@@ -1423,8 +1424,35 @@ static u32 cake_overhead(struct cake_sched_data *q, const struct sk_buff *skb)
 
 	WRITE_ONCE(q->avg_netoff, cake_ewma(q->avg_netoff, off << 16, 8));
 
-	if (segs == 1)
-		return cake_calc_overhead(q, len, off);
+	/* One packet. A GSO skb that holds only its headers can have
+	 * gso_segs 0, and qdisc_pkt_len() then leaves those headers out.
+	 */
+	if (segs <= 1)
+		return cake_calc_overhead(q, segs ? len : skb->len, off);
+
+	/* SCTP: each skb on the frag list is one packet, sent behind the
+	 * headers in the head. An skb whose head holds more than those
+	 * headers, or that has no frag list, cannot be split into those
+	 * packets and is charged as the one buffer it is.
+	 */
+	if (shinfo->gso_size == GSO_BY_FRAGS) {
+		const struct sk_buff *frag;
+		u32 hdr = skb->len, adjlen = 0;
+
+		if (skb->encapsulation)
+			hdr_len = skb_inner_transport_offset(skb);
+		else
+			hdr_len = skb_transport_offset(skb);
+		hdr_len += sizeof(struct sctphdr);
+		skb_walk_frags(skb, frag)
+			hdr -= frag->len;
+		if (!skb_has_frag_list(skb) || hdr != hdr_len)
+			return cake_calc_overhead(q, skb->len, off);
+
+		skb_walk_frags(skb, frag)
+			adjlen += cake_calc_overhead(q, hdr + frag->len, off);
+		return adjlen;
+	}
 
 	/* borrowed from qdisc_pkt_len_segs_init() */
 	if (!skb->encapsulation)
-- 
2.53.0

