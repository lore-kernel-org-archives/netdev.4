Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894255;
	b=3efI617Dcyc4pJ2MG4i3YJEAFzKu3RVY/t5JvrgliN6WFsnzq7XRfH9pBFB8je+3mobA
	 hH/7DSdqZANjuCNDZivlGPzCYQu6r60GPzaOkNXxEGTmehTBTgcKpgtZvlv8gAIhWoYvp
	 EOvMS65VL1rFinfHXs6wusWPpb8IqgU5yh0n13fvlmNrf+kHnabZUmzBzyHlYTEqnzwyu
	 7W8UJTfwaNACdHSSPCAzgXbRuVnBDneXP0QQIhIyaPXV2zs3F+a728G/a2qTTiV5Tb+AO
	 FbGidLrIGkS7B2waAvFLO3YsvFJz4a2fqvxicPu27rQbsrySIjnGYid/UMWkmkYmJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
	b=frcsL9wYcj3/wwVtfQQ1eysjK3XL75oa+0mqfArTs/H+JJ0AZWb1uN9VxLXtr5F8u970
	 NcXtKcFALT5X5XCZEULH0dvaKi7pFLt7g7Gfj6jZJju9/O18Q0SL1NyyFt8Yiyk7L/usd
	 V8m0snMwzIBdipNKq7yYXdgvznNWQYtdXxfcZXf9bnuDjcbvaYagCMO6mwz3EEjZr5OG3
	 FtbuJhBJKZaorwFgQ9jXqjD5d60KZ421xbXMvfxb8MmR+pGo6aixJXfwrVY1isLPVv5wy
	 OpswXwIpqsEBsvhxFB8ucn07lrvABTEPLhI02/9TYsIbIvrlJl1uhzsAEzZFP1eddPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=aT92Zc7e;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A73606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=aT92Zc7e
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so505310eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894254; x=1797499054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
        b=aT92Zc7e2S54etXwKav7ZCACgNOtHrXPW4UYYNnisNWluIY/kRKOmmTeagpbZYA454
         oE/+y6ouNXWczqNQHw98KBEYWrEeLKO+QfLzyGqQOzm20FWXjz0vbNHNzbkrHiDN4LEv
         Dy2+J7R4Rde6XrXMHNYCoB4CzacqGoggQVLoGFdn3IJCDhkjRU2Y2n2JCCkvUQCr6yY0
         qkh7oU34cktoy3oEKtqo8dqcJoEOOLsrKVWX+O0K6O8YHpoNiWJIcxpXoCMIKFhAlV99
         3nh783/Fh4NZBRUnQqGS9UNcPbP3a51wJbc39Y0hOTBya79AkFVfXjqqlpjYXl7Hd+T+
         S9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894254; x=1797499054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
        b=rDUEwZTRP+2v4ojXm6ddUkcdolhzwSHm1lKUM4fm5s5k7dvSu0whtehL7rU1oalCGN
         /QHlaemV5oZQqDNvGCEl+V2sBQw/0eXp4gy8zUc+Rid66wl7pR3eD9BR2LuqmbdrRJdH
         Lv6R5Ulx9dv/biaw16ypdk+Vkecok2OGyh+cuQZd9zVt6HeVQZwn551er6ZGV4YrSPuV
         HoPkcUOFPWeSCffJwfwnV+U1ixX0uQxtqBkkWIhPhH+y8cEwk95yYkbKj8d+N9PZFwef
         8ZeWcc54/kI6big/sKMuthnV3b2wo3PmTp2JqyzPr8I5Q0/fqwc6vqgIa1+d8HqDBFDN
         jw2Q==
X-Gm-Message-State: AB4q+uFDX6aOembSK9iEB2rmS9wKe+0yLBjYjwnOlTXv4NVdz0MwhaCk
	0sO9feN8d1MDgY04MkBUU7uyT51rAE8PvaPM5iLzHkco+IakZg7oprwIePQtkiaH+AY=
X-Gm-Gg: AZFdTZe6C08wzdBatjqIYrOghTK7l6H/IU4m3K4H4mETMQtqX6ynAynFwf6BI18Ubrw
	A0FiDyZlBHLC4yX5Pm+vRk+84/McalRC0ita3nRKrU0YMCGzS9oc4o1/5Pyy+XhGPPxRfCdzxnU
	OnS9sBKPp3KQ8NCZJ542RgWM+VSrb82zhsAylUzE9hIUPYAvY7WCemPh8PBdNUgMzHSHMqyR+d1
	mjI4ooEVK0U5a7Ozz5TuLb5j335C6f+QaxovJBYlVJeOGDgynY3ASHPmXhqGg8qRKzfE7dxO2HM
	Bip2ch7TF3YYnW8FQA7H8nPzsyUdJCWFJhzIJKS2f/ouISJQon7oEnfrSg/CgxbXTLxRve8NnJU
	q8z3FMfJna2PHsG10CGs3ZAcpmDoAiicV14NPDNUN8s1KpzjqDBeDTmra1JlrdZslXLlI2YvB5w
	sxjHvVoWZ3MZcDvLcZhy7Ueh7rb1Vu3CGOWRH3RmOc4DNAVeuG9AYuVy5p6cIh/TGwa9dXXhfBC
	kPQ2+Yb8NPrRl6NAawVqjoKIdry7ucY1jm3SNZNdDeUOu/ldUK8k0KzuI9QEkBiafYpn0ihJdBe
	K4g0rIJwPqqpSMn1lLW8Ln0acjNvpKw0CsL5rG0LVk8J0eA0Uiv+y8Cgmy7/dxknUacTJJlmD8u
	a4/HwigJbxHVx4g9y/m1T/LoYh9hL
X-Received: by 2002:a05:7300:fb10:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389bc57feb2mr5590486eec.21.1796894254209;
        Thu, 10 Dec 2026 01:17:34 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:33 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v6 0/3] amt: configurable per-tunnel limits, with bounded report work
Date: Thu, 10 Dec 2026 09:17:29 +0000
Message-ID: <20261210091732.4091243-1-omar@blockcast.net>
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

A relay caps one gateway tunnel at 32 group and 128 source records, both
compile-time constants. v2 made them configurable [1]. Sashiko and Paolo
pointed out that at the new ceilings a single Membership Update can
livelock the host: records are applied under tunnel->lock in softirq,
and only the packet length bounds them [2].

This series keeps the processing in the RX path and bounds it instead:

1/3 makes the A-B case of amt_lookup_act_srcs() linear. It used to
    compare every source in the group with every source in the record.
2/3 charges every group record for the passes it makes over its group
    and stops applying records once a report exceeds twice the cost of
    refreshing the tunnel's whole state. A record for a group the
    tunnel has no room for is charged only for the group lookup, so on a
    1500-byte link a host joined to more groups than max_groups keeps its
    refreshes.
3/3 is v2 with the group ceiling lowered from 1024 to 512. The hashes
    keep their 256 buckets, so one tunnel at the ceilings holds about
    2.75 MiB [estimated, from pahole sizes]. Since twice a full refresh
    grows with the limits, it also caps the budget of 2/3 at what one
    report as large as the device's MTU can cost: a host splits its
    report to the MTU, so a report names at most mtu / 8 groups and
    mtu / 4 sources.

Changes in v6 (Paolo [4], netdev's Sashiko review of v5 [5]):
 - 2/3: the charge block the IGMPv3 and MLDv2 handlers each repeated is
   amt_rec_cost(); declarations are in reverse Christmas tree order.
 - 3/3 (Medium): the MTU bound took its group count from the relay's raw
   MTU and its source count from the Ethernet-floored one. Both use the
   floored one now, so at the defaults the bound is 120,320 at every MTU
   (v5: 60,160 to 119,296 below 528 bytes). The bounds at the ceilings
   are unchanged.
 - 3/3 (Low): the amt_report_cost() comment names the units it charges.
 - Messages and comments shortened.

The work one Membership Update may cause, in bucket, source and
chain-entry visits [estimated, from the code], at 32 groups / 128
sources and at the ceilings of 512 groups / 4096 sources:

                          defaults    ceilings
  v3                       120,320   3,850,240
  v6                       120,320     440,448 (1500-byte stream link)

Measured cost of one Membership Update under tunnel->lock, in a UML
guest (KASAN off, so slower than native; compare the columns only), with
the relay at the ceilings. v3 and this version were built from the same
base and booted alternately on one machine, five rounds each
[measured]:

  one Update, relay at the ceilings         v3, ms        v6, ms
  attack, stream MTU 1500 (64 KiB of empty
  records naming one 4,096-source group)    5.8 - 6.2     1.3 - 1.4
    records applied before the budget stops 119           14
  the same attack, stream MTU 65535         5.9 - 6.4     5.6 - 6.5
    records applied                         119           98
  refresh of 512 groups x 8 sources in
  1,400-byte reports, slowest report        0.15 - 0.25   0.12 - 0.15
  the same refresh in one 64 KiB report     1.6 - 1.7     1.2 - 1.7

At a relay MTU of 65535 this version does not bound the attack below
v3's: the first bound, twice a refresh, counts lookups by chain length
and is about 3.0 million there. Without 2/3 (v2), the attack report held
tunnel->lock for about two seconds (measured for v3's cover letter, on
another machine).

Deferring report processing to a per-tunnel work item would also take
the work out of softirq. I have not done that here: with the work
bounded, the deferral would add a queue and its own limits without
changing the worst case much. Happy to do it if you prefer.

This depends on the net series "amt: relay tunnel lifetime, validation
and request-path hardening" [3], which is in net-next; this is based on
ccb81d5e317b, which carries it.

Testing: tools/testing/selftests/net/amt.sh, unmodified, on net-next
24630ff92eff (drivers/net/amt.c, include/net/amt.h, include/uapi/linux/amt.h
and amt.sh are identical to ccb81d5e317b) with this series applied, x86_64
under virtme-ng/KVM (4 vCPUs, 4 GiB) with generic KASAN (inline),
PROVE_LOCKING, PROVE_RCU and AMT=y: all six tests pass, amt.sh exits 0, and
no KASAN, lockdep or WARNING report appeared. amt.sh does not reach the new
limits, so this covers the normal paths only; the budget is covered by the
measurements above and by a userspace sweep of the kernel's own charge
functions against v5's: no difference in the per-record charge over the
sampled inputs, and the budget differs only for relay MTUs below 1500 with
max_groups below 187, where it is larger. Each patch builds with W=1 C=1,
with IPv6=y and IPv6=n, with no warnings in amt. The struct layouts are
unchanged from v4: pahole gave 200 bytes for amt_group_node and 168 for
amt_tunnel_list, so with 256 bucket heads both stay within 4 KiB.

[1] https://lore.kernel.org/netdev/20261015231825.2852054-1-omar@blockcast.net/
[2] https://lore.kernel.org/netdev/361bbccf-6ce7-4b1f-bd55-4d8270423320@redhat.com/
[3] https://lore.kernel.org/netdev/20261110210538.217936-1-omar@blockcast.net/
[4] https://lore.kernel.org/netdev/9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com/
[5] https://lore.kernel.org/netdev/179611882597.3146.3123004918131302457@kernel.org/

Omar Ramadan (3):
  amt: make the A-B source walk linear
  amt: bound the source-state work of one Membership Update
  amt: make the per-tunnel group and source limits configurable

 drivers/net/amt.c        | 138 ++++++++++++++++++++++++++++++++-------
 include/net/amt.h        |  21 ++++++
 include/uapi/linux/amt.h |   8 +++
 3 files changed, 144 insertions(+), 23 deletions(-)


base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
