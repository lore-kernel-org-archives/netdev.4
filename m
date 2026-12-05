Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483525;
	b=EQ4auWTxqeDjHJhzZClGMwl6InXVAK/sWfzIAIjjS29bSrh+ns+dT7rZ9JiUmDZSsCXn
	 yZ6hLhebWsC5nfwByBKbyfuIU2fT7hdEgC8e19RRz1Q5SmD/XxOdyoLx4VU0p2L4teE85
	 gM0E66fmP9HXHE+nLLngNGmajdAlRvlvoHOlZpMD+hRh7ho7xDNjpcNeu2cvxyqZvgE9u
	 7amBvsSdcwtr7gif5MWdn6DvJRrEzKEgaA9nXnQONiyFItiGW+5JBoBfC7BCtrOf7ze03
	 U/kY60aexndLGtuHI0WZLBJqVRlSOS6EaCnfTMjYM4/wQorlgicSe5uxG7MBFt0SnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9RTnN0OHyOKOwMcq7die+AREfUt/cQUl1u3ap3uZxc=;
	b=XHQnrqwwKfJvPIUW0vcbMA156HgA3vmVp/vHEqm6s5UpPr2qJ4mtBaQgbGDD14Wc4cUs
	 It2yjPWF1DtklND4pZ9gzzZVMVlQEMXaYU8Rs7J/hrpP1K/AXGTNtd25/xRwzBPxf83J2
	 bWug0k2IKVEXjKMzsUVcFdQccP8Z9c1SwiIrXKqF4pDdYd2F06ZG3aTXZEveQnGzNydq8
	 VqFjFHfsMhT4xooPsTA/AFRE/nNGd8Lqo1fsRlb4TGDKKriKIbttRYZQN5BcleXklDIMm
	 YM4TsQ7bGtOh6ayERZKaOSsypBt5Ba13wmV6sITOiZQy5d7sGJi1Khr2kLkBfN/zp0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zrRJBRjT;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1DF606A686
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1DF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zrRJBRjT
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2333501a12.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483523; x=1797088323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9RTnN0OHyOKOwMcq7die+AREfUt/cQUl1u3ap3uZxc=;
        b=zrRJBRjTOzFHhF10JTETqvTp+ULh7t/qlf4f2XoeW7tnVKk+h5rvvI7NPnsowHu2dF
         mH/AMp+6ybblg0NPW88PWoGQGL5xdc1ERumb5AciG/5M3yF1uf8d5g0SwE3Gg3tDtkq5
         RGSZXubPY+B/sxVXKnotMSzPa7dolM6FrI/hZlBbNhHULDbn4DTSAJrrwc9Vsy1WcISl
         99aYYPhP635ihAHSBXHzzXHxMRsBhieEs5k24jilz5MuSEyA3LH5jp0gRWXM7yF200Og
         xKmYcPv3sqbcWR/J/dUNGprVc5nL/W9RFdefH8QoGhQdIjig57VTP34KHVP4dvR2Bm08
         v8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483523; x=1797088323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9RTnN0OHyOKOwMcq7die+AREfUt/cQUl1u3ap3uZxc=;
        b=lCxOzs8+z9Dqm02XQ878Vt9CPhgidApYio0QqHG6uceVuU87PCGBlzS/Nwhyod3WZa
         IZ5//7i0V7T6os9U+BkUJhIVQl/fk8AyYDVsDHXBeEk1Tx1eE+ns4qPQrvNEamSy06ma
         +3JQxT/Y1Mw42ywAYirRg0BrbOHZM3v+HwA266KQ2WmvJ2GUz5ROeOQUC4LVJez4sNXd
         IY7EDpU4ZkDn+I1ao/eZ1z6FapfvcdQQRbY6GiVQSS1JRjKylkxqTEyfn6npCe3JitGB
         vz3Ul0xlxfVTZy5YEK9TYpWA4aDen7rF7r4V5h8WJ6KPL39bAI8+sELUEhHa4zvbOCth
         TyVQ==
X-Gm-Message-State: AB4q+uES1RIeTWIKvfHNoUlUEtTy0cg6XH+bnHDi04NKA3VKcjbqQIFg
	/C1xyQ/JiaJhOPrqkE/fElEDYCxvIJLbqmAaBRnqILVGqNRKZ7JvYu2wN5H3vqZYTA==
X-Gm-Gg: AZFdTZdXm+jThT4TIC9Si8yod4HM8yR+FRvoYJqQW9Y8NTkhuwXJ0qQsZWQlDy6CNcA
	dF2ZIhlwVmoHWreHb/42OrDGUn78wMXUOZAfARO9Gwv/Tcw8J5oiLPh7K/G8HVB/mZyEKaFs9zT
	WcUJH2lfHES/9lSCn+02GixKHiXhBYCz+IKTj50w8ce/SKUmRZbIO8FGx7rVREFwh1LY+NBAZbc
	Jm0XCCspmqCxs++0dyEldy2hyxDHb8pOwEcXnRb7quGrnapOulZuTPlPaybrHdNFj7KLZ+MmwTH
	fRLzpVwDj29QxeFRrtBCkS7dtlenNXdAMUi0U6YjhZDWuDSUu/6BuKl0L0KB2DpoYK6UUkVf8Uv
	RdDF5hrqB+jd+BvQLIVJcqKBNXLYFQxKrhIaA6HqJUbQMP3mivgAV1lfbs/fVVYeOv0pZ7hg6vH
	YHX2CgM9ywX8QcMkwnFX8BiGa6/L/3AV/QHvwISUiaOci8cfM9TDCjqO4kyH1OiGF7WMBzxZm4y
	EKohghhMhGdzQ81FJiOw5n7HYmtAJ2vEX+kPngZOBQMj3MB0HICnvdJ+Za4Uhf2EVxlKbYFsmwM
	088Dfok1PCMeWqm/9cqZ82mTgWm7/Y36uwALNvE0J8xSAwyvAUxvQhdRhT5U8mBOit0eqivdIFz
	g59xVOcdjLSPuY3HhJqhYtwbFyrNfWgD2Y53tXLw0c+kz9Y21ffpDBpQ0h4w+zPQRTCKQ8OuNup
	MHbVlfdrirtWiZWz6CClPRdjHyga1KOmHldzV7uzXYVGWV22zXaZlWVTrHG/AHSA4g9RReFzlku
	2PpU7JBZkpjRvsQZz06gu10y6yth0Vltmjdub0vFEBWU4x+M5sp8Skx6bUjjbY1+uVUEHOOmlEx
	byOv8+I+0HhFNBUC1+OI2bfpZXi3dJ0qYuEholdHJA==
X-Received: by 2002:a05:6402:5d2:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6bcc1837d03mr3210939a12.17.1796483523065;
        Sat, 05 Dec 2026 07:12:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc01c4c0sm1788520a12.37.2026.12.05.07.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:12:02 -0800 (PST)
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
Subject: [PATCH net 2/2] net/sched: sch_cake: charge an SCTP GSO packet by its own segments
Date: Sat,  5 Dec 2026 16:12:01 +0100
Message-ID: <20261205151201.2705110-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205151201.2705110-1-julius@bairaktaris.de>
References: <20261205151201.2705110-1-julius@bairaktaris.de>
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

Charge a GSO_BY_FRAGS skb per skb on its frag list, each as the head's
headers plus its own length, which is the packet skb_segment() makes of
it.

Fixes: a729b7f0bd5b ("sch_cake: Add overhead compensation support to the rate shaper")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/sched/sch_cake.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 8448559e8fa8..9722d1ce170e 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1426,6 +1426,20 @@ static u32 cake_overhead(struct cake_sched_data *q, const struct sk_buff *skb)
 	if (segs == 1)
 		return cake_calc_overhead(q, len, off);
 
+	/* SCTP: each skb on the frag list is one packet, sent behind the
+	 * headers of the head
+	 */
+	if (shinfo->gso_size == GSO_BY_FRAGS) {
+		const struct sk_buff *frag;
+		u32 hdr = skb->len, adjlen = 0;
+
+		skb_walk_frags(skb, frag)
+			hdr -= frag->len;
+		skb_walk_frags(skb, frag)
+			adjlen += cake_calc_overhead(q, hdr + frag->len, off);
+		return adjlen;
+	}
+
 	/* borrowed from qdisc_pkt_len_segs_init() */
 	if (!skb->encapsulation)
 		hdr_len = skb_transport_offset(skb);
-- 
2.53.0

