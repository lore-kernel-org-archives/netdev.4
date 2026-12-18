Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623842;
	b=Ld9iydkVwEZrB9DbtyLThYbeq8qPTxjIyuVmQlIz2+CvXmuUfR8Hf+XJfApMzkQgPMiK
	 Gv4SVLsRyx9yojUCg1Kggo3SsE1OaEocuXgzLLcRK2pCJwz1QILWlCIKJEeMCdiv+SBdg
	 34USMJJhf3oMYRqmyIlzTZiXPQT4MKzV9JYNCo0viOcZfDKNsATk6faEUXbGhVhcW3p53
	 82B0M0z4IavITDRme19HEO88HqzhEXZYzBlmVSj72OdD+9usGlfATIcAU4KgOhKjcGtCs
	 siYA4LaAHEIVhMGoXouzBOuxMTqZca5Th3JsVKR+IQw0WTSwKQpxrBiSdVoLYEnbNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1aMRE6bSG4caulJcHRMwJG076cQbmmDHxQdk28Tm2xY=;
	b=XJV63wn0p7VQ1D8T1n3WNTPAg18c3aJ/7q9fGG/9ogtSdeDe9BpnFXK8/ql/WQq7JLU4
	 wy4L0XjD9aYGHdZUIfUnOdVuqalZi880fLLcEbie23wMPdK92KeqV51qGOzH8SrWqFwBw
	 3T7ZmiRE5x/e9H3a9CKAgtV1YkNS3toNqCjciNipK18cMqebEelef74LYqU8V3KzfeOyp
	 gtIQy0YmDESFxj1GuZCgw9YYdJbE5PG3COXjRRbXtIwQlmc1GeImFmLdTS7kuZ9VKqvjz
	 CJm8cqV6aRq/rRL8VMSSGwbPm3ZWkIOU1qb/8599jZ7pS/3fOsr/vnb8Bwvsab2/iWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QMVJnnjd;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AB6606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QMVJnnjd
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so370941166b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797623840; x=1798228640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aMRE6bSG4caulJcHRMwJG076cQbmmDHxQdk28Tm2xY=;
        b=QMVJnnjd7iJddw9Q2j4yYE6HNpYwy1hLvRFu43zHyaj30NU4J9/aPZYSJ4EFS+ZY9q
         T/ZtkmAMeq8DkqpXzls9XU8iTwl7hOb5bZVSfGwn/SWYKozDs2D7mXYXp1L3z8h9cOfo
         ZccW7Zl1dgJVPPfMBg3BSZ9y29AabY0jG/b1LrUzrcyd3ng8Dd9qms2htJ2iTYlRFLan
         /EX2akJrNmu++JsvuF9uhcAZ7f2uS8KYC3o3XMt1sJ7gJipJOZObfCeMg48l5Jce2FN3
         nhrAEw0ut7TEodjEHhPAQM9S+8KAnVuLVqYNPtmiaeyA8f1X2LF/lP0rfUVoVTvNlFJ8
         jxVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623840; x=1798228640;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1aMRE6bSG4caulJcHRMwJG076cQbmmDHxQdk28Tm2xY=;
        b=H4BwIk0uunuBKYOwc0WtGWq1wVY7OtAhqTY1nTdT56uygYCv/awDQG5TANraXFdJB0
         WlXLnp8tS0dJi5zJweMJ029J5kSqeFReWKA7r4xdpuEJ4kj5uFGuaDP6oks8kFmbw4zH
         6gUAxpbDdI7e2CrpPKdNrWGl1KTatyXG6P+h7WTRtlVvyXFKl85acSU45EGqiDVcYIJx
         Db2fauLL4oU1/ehBll7PWCjtvlIaiEByzbiZSG52QQWHpVNukP+n89gmIrxuN35T9pQq
         DSZuqbogxGaNLMYjCpZQsdOESYxkaF0f4n0VZTezIXXWqOr9Hq9xpBW7kL6gONnDomsz
         lKeg==
X-Gm-Message-State: AB4q+uHvfSUyPdODpPMf/lXip2qNWkB4XQ7QHZfIPWN6RIFKZ05ZEMPI
	JBbK0zjpwpQAY9Uil626svkC4wDQqlFtMNf0zYtkOMDdaDJZ5qEn/QUMIuaSdUBkbA==
X-Gm-Gg: AZFdTZc+0hP89fZypHuugKDVBz82AbvG+MBNpi7+YGcKwnE+euv3Bnt2LRUNYN9/D3i
	b7ka7Xrn9uyrdEXapKpiSDOFTi8Vv4/WN9QFLYKPyDPGiUSFMffnTf5cATFobv7ZKwhvppvtr8Q
	Es7QhMVPRCFAHG3bsQDTxCTJ/BMIXkZm5Dks9x9Iohv6KfX18XgJY+PPNSKYpVWOlNFpzWWT6O2
	ql75TW228RsEHk2VpiefXnOctweKSqblJSUpo5N0Nw/olbzzwsA1vLepcWraf1MJMt74HqUhGZ1
	9sR/idRcYqjT0TtZEKa5lnjsfhAQ9d8HaD10YYGO2OfUOPbvOeLdBuy9g03eQqfj/ZeEca3ieUV
	UFwWlo9x2/r0fkibCeS7ZraFGk9gD2jR+BJMkNDB7MNAdxIaobLn0LnqKhBJCT6xuIs/2rfFOwQ
	fasnk94imC3iyHWUVvget+xKhpiqKsGf/uAM2x0cMOPHjkgvuIJcuCyH8whAvoqboBVQmk1Tm5D
	5OvJCHNbYZkKsQL3s1fS4xI4c9QwDNle1xmHo9zsMCJXH58jQKG1Gl4ucKbRg3QAdhfzHN/wMm+
	jmIBa8HhJGvn3/fZfz4BPCiCLmOGaMjF+rOcRnMsWFwtTl8bg7/TqmEuRpgPL8es+QP3EvH2bv7
	9RuZHGdEmVoLIuzC+uyNx/cwpNeUlJVCNnLXEs1GFLLASUtkHuMVw8GqR7OvXPkDrnYCLL1WdU3
	1ks13aCe3DAdoScX/dQ4JiWQVnP/kpkMgYc1h6Bi5vat8vz1LJBUcgtEwL1iaaUeB5gCRpF9PSC
	Gs/GTvOJdY/zxd4LOgNX4A9KJM7ifydcjP99RUMa3+/H2uZB5FWodP2aYla7EZ6c33FszLJAm0+
	BQkSAwyrRdTKoUfcX9pc7KgAntgVlLbz1L18
X-Received: by 2002:a17:906:4792:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c56a328a15cmr491599766b.3.1797623839972;
        Fri, 18 Dec 2026 11:57:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm66110866b.47.2026.12.18.11.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:57:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	=?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v4 0/4] net/sched: sch_cake: per-packet cost of a shaping CAKE
Date: Fri, 18 Dec 2026 20:57:14 +0100
Message-ID: <20261218195718.2840290-1-julius@bairaktaris.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches cut the work a shaping CAKE does per packet. With one
CAKE per direction shaping PPPoE at 320/168 Mbit/s on a Xiaomi AX3600
(IPQ807x, 4x Cortex-A53), the timer slack of patch 2 cuts the times
the shaper throttles (1.28-1.33 instead of 2.68-2.74 million down,
0.78-0.80 instead of 1.33-1.35 million up) and the box uses 17.0-20.0
instead of 20.5-21.9 % CPU down and 11.0-13.7 instead of 14.0-15.4 % up,
at the same throughput (3 runs each).

Patch 1 is new: cake_mq_change() writes the configuration that all
cake_mq sub-qdiscs share with only RTNL held, while each sub-qdisc reads
it under its own lock, and it resets the sub-qdiscs' length statistics
outside that lock. Patch 1 reads the shared fields with READ_ONCE() and
resets the statistics under the sub-qdisc lock; patch 2 adds readers of
the same fields. Patch 2 lets the shaper's watchdog fire up to four
packet times late, bounded by an eighth of the smallest tin target and
by 100 us, and keeps it exact where one packet time, as the shaper
charges it, is longer than that bound. Patch 3 draws the dither of the
flow quantum from a per-tin prandom state instead of get_random_u16().
Patch 4 skips the flow dissection and the host hashes for a packet whose
flow already holds an active queue.

The numbers above are with v3 on OpenWrt's 7.3.8 kernel, the slack
against the same module with the slack set to 0 (one CAKE, 50 bytes
overhead, so a full frame takes 38.8 and 73.8 us and the slack is 100
us; 8 TCP streams to a server). Throughput was 298.5-298.7 and
298.6-298.7 Mbit/s down and 157.4-157.6 up in both, the p99 latency
under load was at most 0.4 ms above idle in both, and the drops and the
bulk tin's delay differ by less than the spread between runs; the notes
of patch 2 have the details. With cake_mq on four queues at the same
rates (diffserv4, nat), each queue shapes at 80 or 42 Mbit/s, where the
slack is 0; there v3 against the kernel without it gave the same
throughput (297.4 vs 295.7 Mbit/s down, 157.4 vs 157.6 up), and the CPU
of the box (21.5 vs 20.6 % down, 14.3 vs 13.0 % up) and of the busiest
core (29.0 vs 26.5 %, 19.6 vs 17.1 %) differed by less than the spread
between runs.

On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE at
the default settings, Jonas Köppeler measured [2] that v2's slack patch
took 10-18 % fewer busy cycles per packet with 1 or 4 NIC queues and
5-8 % with 32, and that with 128 flows on 32 queues get_random_u16(),
which patch 3 replaces, took 12-13 % of the busy cycles without the
series.

The series applies to net-next on its own. Jamal's "net/sched: cap the
accounted backlog before it can wrap" [1] rewrites cake_hash(), which
patch 4 changes, so whichever lands second is rebased onto the other.

Changes in v4:
- New patch 1: READ_ONCE() for the reads of the shared cake_mq
  configuration and the statistics reset under the sub-qdisc lock
  (Sashiko's review of v3 1/3 named the reads that patch adds).
- Patch 2: its new reads use READ_ONCE(); the notes give router numbers
  with the slack on (Sashiko).
- Rebased onto net-next b4853ec057b3.
- v3: https://lore.kernel.org/all/20261212165936.4080290-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu.com/
[2] https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de/

Julius Bairaktaris (4):
  net/sched: sch_cake: annotate the reads of the shared cake_mq config
  net/sched: sch_cake: give the shaper timer slack
  net/sched: sch_cake: dither the flow quantum from a per-tin generator
  net/sched: sch_cake: skip the dissection for a packet of an active
    flow

 net/sched/sch_cake.c | 281 ++++++++++++++++++++++++++++++-------------
 1 file changed, 197 insertions(+), 84 deletions(-)


base-commit: b4853ec057b3ca0a5e63e585eaf4f46b9b653e47
-- 
2.53.0

