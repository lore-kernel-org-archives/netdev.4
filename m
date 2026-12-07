Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680662;
	b=2S13BWVXdbNrKWzbGV6SdeqmBZ76G5SqRt1G4Q1Do3a2m3juPkQ+Ss9d8NeR7R6aMUUc
	 k5vaq1zD0CtcDrq8IG9NEqRRt9Yjv/cQRVyM6JvA4csJ/4iXM9bOvLT1vzS1PUN1cyQWz
	 GF6MFkHzPkTY/zqeFa8rPdqQYU0z7J0+O4fG7169x9lBG0LbrUEEPEhgvfN59kBtpFbC/
	 cm9xtubXunfDS9resg5dFp+rSw1GUB1egeJTmRZE/nko4iIJJ8CeNv/jzSJoViYzBoxnf
	 hXFm8hRR1pDyAhHwlhjs+tiVhisCYlkmHNEZKTjt5JWn+N8czbakgfS2bHFa/9NO6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
	b=5JjORqF61xG8seTwGpR+2ZvsOJlMGREfzwbg/M0HCKrusu0pqIjlN57lQNIsGYUBP2pK
	 HXznmKDUBtn26y/YTAt/yRQ+e//HDXsmd4UrwRAx5wCHicGSC5Ux6KVbdCjpkbfNVqN3Q
	 +nCqGvxw+fLgds/J5xVbYupdNHPFPNJfk11E7lCYFpbOt/u3Pg36Dvuy/uv3k2KFv42Bb
	 WMwwXjUWIBCcslfNwKRQh4BRpRxl3Ui2zJB2Ya+JdpOrIHvsgVMkApbdEXHMjI++N1/Xw
	 eBjoV5asrAaCMWX6tIMH2JISCLY6W+40Pzs8U4r1/s7u0ZBVlCftxdh67Zot26KAqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLHcBoKO;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA22B606A689
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA22B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLHcBoKO
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17b9759d2so50424575ad.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680661; x=1797285461; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
        b=MLHcBoKOvFZLN79ldtwOcqsziewic0jRQx4ouRCdxa4Za5l94d+rsOewEOT3ohYa3v
         hj0oHiXrvGRl4JDSGNPeo+8PmCxJ+ETeceJU+JCpxXX8TSmjLnvTM4/+HgobKhtaACOm
         WCtQmrZnK71DqKZ0jFL92j5WWn8qY85lVkcmWdKdNvIF7mG1CWRzU9R4E0L2eqsJ4s+6
         9tbBliOox0kVrKr2Ow9a1p5rt2G497EqEoUwTflquaHuQhMkc+XuHbiwIiXf/vlgSZVS
         bOLYaAAzUfMXpoBc+WLqEeI4/AEz6i3g7fvwmF7vgSuVb4i+jeBrGKz4GDNCRykTbH9d
         9JNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680661; x=1797285461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
        b=jBoVizJheCrlwo63IjE8O3Wu91akNcFNBB4Jtze+Tpdedypi0SDs6OVjyRs5eFV1Qm
         HgvzU8cyDfbaKkqFWu9tFJpVp6qgzJdM3M1kXeypjQhclpdH2Mb0Z0ME89FqSn46+NGE
         Vxut3qUygf8lfWmKyfRptBAuexwT2oWB09/jXDWXqJ9s5MyY1zlzQmPR/YjvuAHf7AyT
         Ik9GdzmGHWvhstF3GMv/jvbQEAm+C7zuAZPXb/xUP+j1U24073kR0lnanR+TbaITuEg/
         jDcXBeuQbu3t0mGFuQ+ktMF3c5lgon0dPXMb1on2QZHJs4Io46PP+J/+jXMUhhuzjso/
         f4sA==
X-Gm-Message-State: AB4q+uEx/iuNNU946hkQ/oSC2PjNcIyzl+Y8kXJ32JHjZcY3maxzEirw
	9l/VX8MpjbXaxMd8AE+yj5yB9vEIM2CXz2myfMJ2v/ZH4r/E0bEZPxU8r0NQ76efzQj3gmRDr55
	FIdc0q7LwPAQgrWrAB+33+uP2YQR8ZnNYCHVOeu9ip6uKz6C1b1DZbgN2y37vJ4Xw082wPhacZe
	QlAdG1eMETKCu32IYryqJ/SsMKhymawKA=
X-Received: from plpd6.prod.google.com ([2002:a17:903:1b66:b0:2f0:6688:a0ac])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2a8b:b0:2df:aed3:2ac0
 with SMTP id d9443c01a7336-2f1ba135b59mr125991745ad.10.1796680660889; Mon, 07
 Dec 2026 13:57:40 -0800 (PST)
Date: Mon,  7 Dec 2026 21:57:38 +0000
In-Reply-To: <20261207215739.3458898-1-tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215739.3458898-3-tavip@google.com>
Subject: [PATCH net v2 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
frag (offset_frag != 0), the loop breaks with zc->recv_skip_hint still
set to skb->len - offset, the entire remaining length of the skb.

For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
number of unmappable bytes: after skipping only the remainder of the
current frag (and any subsequent unmappable frags), the remaining full
page frags in the same skb are mappable. Returning skb->len - offset
causes callers to read() the whole skb instead of realigning to the next
mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
frag boundary when copybuf_len exceeds the remaining bytes of the frag.

When offset_frag is non-zero, compute the remaining bytes in the current
frag and scan subsequent frags with find_next_mappable_frag() directly so
zc->recv_skip_hint covers only the bytes up to the next mappable frag,
avoiding a redundant skb_advance_to_frag() walk.

Discovered by code inspection while investigating low TCP receive
zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
unmodified kernel with the new tcp_zerocopy_receive selftest added in
this series, and tested against it and tcp_mmap.

Fixes: 05255b823a61 ("tcp: add TCP_ZEROCOPY_RECEIVE support for zerocopy receive")
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/ipv4/tcp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index b94d5b2d77daf..83f6596370571 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -2291,8 +2291,20 @@ static int tcp_zerocopy_receive(struct sock *sk,
 			}
 			zc->recv_skip_hint = skb->len - offset;
 			frags = skb_advance_to_frag(skb, offset, &offset_frag);
-			if (!frags || offset_frag)
+			if (!frags)
 				break;
+			if (offset_frag) {
+				u32 remainder, left;
+
+				remainder = skb_frag_size(frags) - offset_frag;
+				if (zc->recv_skip_hint <= remainder)
+					break;
+				left = zc->recv_skip_hint - remainder;
+				zc->recv_skip_hint = remainder +
+					find_next_mappable_frag(frags + 1,
+								left);
+				break;
+			}
 		}
 
 		mappable_offset = find_next_mappable_frag(frags,
-- 
2.56.1.987.g2ec0ab4260-goog

