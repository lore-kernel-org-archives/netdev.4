Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884725;
	b=e0xVr9y8YpJPqRWk5+DDg4MCnQ+yAINKV7T6Rc6WBNRyWoFknpNeH/LOKWzNAp5jsott
	 0JxHTvBc+CGuuCuY5Qrp8IcA98Dpb72h217K+DmxijWNX74wRUfdDozS63sjvYeoGsa9L
	 uzUPdTbpwfDPe5ZGu/CgexQifbFPC7ek6GHpqg2j1aj4rKLI/H/de0lh4Wvuh2W6RZ6Wt
	 2f6O2Uhvz5AC1hCLw1jcI7G+RdTToOF9c7LnJ99klKalBwM+4XcgaK3SlpEcosj6O6ocp
	 41ZaPhFVC5AHk9ThrP1+OoubQDCLenshf1bx4eL+EjHfpBal0LWa37Wr/raCmRo4N/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uf8OCBpJUXzaamJu8L53KK1p2yCqyh2qHGrrKGhiFoA=;
	b=G5rVDt8yCeGtzLR2gxbUt0yDCDLqbrjq+spo9d/mxO/GEZl87VRcOK/Z2lax0t9JN3N/
	 69prHKh2BXfKhQ/xDRkpBmr53FCejmXqbwPRV9x1OgZd56zHs8b+iwBJgTDA1O+vNAy1n
	 1apc0jOqHdgmdtKGXFVFqoWOj0k2SYUFCKzuwSBOnL4WUeuMPVwPLn2V07TmSk/zHiMXy
	 3nbBaQtjSKMA50mPcRuVZcwCSOhpZCle2v8daUNmJbUJA8Km6lMqMfVOrmxV/cUi39xAh
	 xyKLS9TBH8nzoRvc+RSQhtEi31U6g8UG1KYu0L++aPq/KkVlj0/sVIS6lm+UEF5DO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E7Ctntfb;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF484606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF484606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E7Ctntfb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c511c0e2826so1037474966b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884723; x=1796489523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uf8OCBpJUXzaamJu8L53KK1p2yCqyh2qHGrrKGhiFoA=;
        b=E7Ctntfbs1uDqZ36Qx2DjwzzRjAT3r9mAeYBuQwI26aVM5inZOa+NyZzXA3RzD4wOG
         shtsiv0Y4KOEwrbnXoY+qd5EqYLzxX2gyWkeytQi7RDgidnvkLmlVam0cGUzy3xvQKF4
         ZvSPBaCsW3ovyerV2ik4akkcMiA3YQWquV63ymquXWehZ5wKmb+4NVaxmroRKGQZ1X6m
         QKqMpW+k6LNYlD57pjOrnskt7ITC1i9Kir5gbuyVyaXrzhU1bms7Fd0ocCMhVJ2Dd5mc
         1dyhd6sHeajb9pibSZJeQCnVg+Osx4SmT+cO5R2pUDyhxWgNDeM4hVGUP8HSTq7u/glD
         TPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884723; x=1796489523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uf8OCBpJUXzaamJu8L53KK1p2yCqyh2qHGrrKGhiFoA=;
        b=tDJ83HbN/q6h208Y0WlHUEYHNLqiXYZgo30W9Lzi9m2IyUmaWPCjhPrRhNyu/qOmPS
         1RAHbXoInZTMpXIHj6sbfYbpmlGBBZeshFGkFqmLGQT2kAggqZvzW5yVWMPH2ouyxIFu
         Ic0bOiKHMPYYPwjJGOnfT0hloyK6rneV8rssmyvdsE+aWlQ3PbfryZsWLdDhfF95t41K
         vMu3nCPtzmcqf7Cg7BUVdCl5asvcjRSc2YChfQq8zIPT/FTR/t9ExZMFJvm7Nl8XzMZ4
         mI0KV0eiGHEUdfPWK65lxYSyTxB3nX0+P4BY54YiA3BbLx9B25A80PdV4QntmHm91Kf8
         TGNw==
X-Forwarded-Encrypted: i=1; AL+hErGrRWczKCTORD1pfd4tpEA7LHuQp3znL9Da1bdhNxuBz6oVMOZRl7yuQaIdMxUEnv3yuSUtrS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tLoJPc2LZ4MPI8SurhBL/zcLPEUBCbvSta/T9YCmtCbkPoM/p
	Yy76wN7bz71xaGXeniMiu9JAbyz1rUB05gbcl+69hM1oSHO8fEtGYXqOc0wrsz45tg==
X-Gm-Gg: AZFdTZcmg/VtdfltvIJ+O1XPo4rhaCSmeYV7uQgluL7KePmky5kcX+o4u7Tj9JNOkcA
	+/gX3sgdqCzz9yUs5Eh+I8e0NbJ1z1rupyqUWWIrX4VXYeX//Y76qryzdz+90FoZQa5Y72KXskq
	df73txUnAb+FhNZZZZ+b0GSJc+dSPzxYsnRTfeMkWrvrVmy9MS4dQWJ5/yA0bSU0yX07gDo+Q+i
	cMKAgfBZZLaApLFtO2uAgF9pdsycEqIgshYamQ6RQJCcqCxbOR2cfiplzR96IUDC7d0r+VbwETf
	pqu96RcoD1/FU71LVSdU4gq0K7nBrfM5vHbdy2YUyNAshzbh6rgFDgMsGRm0bHiMTi2GoU/55we
	p984zoqreY8WLcRxzteintgAgpaedkIkdompYzldoy21Y+31Z/bO5cQQpqBoNQlW+I0BiAkGt7/
	EFhZsCzV+zVZq1MGvkYKO02gHEAERp3GPtpQtIDvf/dPV0kNhQ9xmNxu6eEFAV5w4ITgjxhgbAM
	AzXvRjJ0pAhDNJJQwEpdDooqvE3NBt1V5b9xQy+02rgyYROO1IBOp4Ix3xIRWPx8hwn44j2ywpb
	oXmeD/8uVn3Ck+iHnz7kHwRm7N/g7Jiw1Rkps6JDoPCC89/e/7kBn1kmkl8dKNtOhyGjA7D1gBV
	lE3y8wR5aNQhXQ7qNsH9yHgLbUenxOVLO6MGt2+tOSqs6BGf4yWKMN7yGt1yeH7MNFG4tlLl8Lx
	DWU+lmJuVoKrlsmDxLne7e8WAFCWRfvNvB5Qxzg56U8afGnJgzLe+ixyRsodR+t6SH6XwOj7rTL
	IEaQeWec95wlhNGFDUv+bcWlDx/5UECO3qpX2LDZhmXexQyBu/TDR3tpK+t/fnEbuYS68t9gbQK
	22azo8GEwHx4qAI=
X-Received: by 2002:a17:907:a890:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c513ab0efcbmr2400469266b.31.1795884723080;
        Sat, 28 Nov 2026 08:52:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/6] net: dsa: offload_fwd_mark on unbridged ports, bridge numbers across switches
Date: Sat, 28 Nov 2026 17:51:59 +0100
Message-ID: <20261128165206.3248835-1-julius@bairaktaris.de>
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

Patches 1-3 are about a frame with offload_fwd_mark that reaches the
xmit of a port which is not in a bridge. Patches 4-6 are about bridge
numbers, which DSA hands out across all trees.

1-2. vsc73xx-8021q and sja1105: a frame received on a bridged port keeps
offload_fwd_mark through a tc mirred redirect or mirror, or an nft
netdev fwd or dup, to a standalone port of the same switch, and the
tagger calls br_vlan_enabled() on the standalone port's bridge, which is
NULL.
- Trigger: a local administrator (CAP_NET_ADMIN) adds such a redirect;
  then every frame that a remote host sends to the bridged port and that
  the rule matches oopses the kernel in softirq. Less often, a port
  leaving its bridge while a frame the bridge marked is queued for it.
- Reachability: vsc73xx-8021q or sja1105/sja1110 with
  CONFIG_BRIDGE_VLAN_FILTERING=y.
- Impact: kernel oops (NULL pointer dereference); with the race, also a
  read of a freed struct dsa_bridge.
- CVSS 3.1: 4.4 AV:L/AC:L/PR:H/UI:N/S:U/C:N/I:N/A:H (the redirect).
- Workaround: no redirect, mirror or netdev fwd from a bridged port to a
  standalone port of the same switch; nothing short of the fix closes
  the race.
- Patch 1 frees struct dsa_bridge after an RCU grace period and reads
  dp->bridge once wherever the datapath reads it; patch 2 makes the two
  taggers send such a frame in the port's standalone VLAN.

3. tag_dsa: the same redirect makes mv88e6xxx's tagger send the frame as
FORWARD on behalf of bridge 0, i.e. from switch device dst->last_switch,
port 0, instead of FROM_CPU to the port.
- Trigger, reachability (mv88e6xxx with dsa or edsa tagging) and
  workaround as for 1-2; impact: the frame goes where the switch sends a
  FORWARD frame of that device instead of out of the port; no crash.
- CVSS 3.1: 2.3 AV:L/AC:L/PR:H/UI:N/S:U/C:N/I:L/A:N.

4. A switch gets a bridge number above its own max_num_bridges when
another switch, with a larger limit, numbered the bridge first: an
mv88e6xxx (up to 31) or mxl862xx (48) tree beside a sja1105 or vsc73xx
tree (7) and eight or more offloaded bridges give the tag_8021q switch
bridge 9 in the VLAN of bridge 1, so two bridges share a broadcast domain
in that switch.
5. On 32-bit, an mxl862xx switch can take bridge number 32, past the end
of the one unsigned long that tracks them, and set_bit() writes past it.
6. A bridge spanning two trees loses its number when its last port in one
tree leaves, while the other tree still uses it; the next bridge then
gets the same number, with the same sharing as in 4.
- Trigger (4-6): a local administrator creating bridges with ports of
  those switches; reachability: the switch combinations named; impact:
  frames of one bridge reach the ports of another (4, 6), memory
  corruption of the adjacent variable (5).
- CVSS 3.1: 3.4 AV:L/AC:L/PR:H/UI:N/S:U/C:L/I:L/A:N (4, 6);
  4.4 AV:L/AC:L/PR:H/UI:N/S:U/C:N/I:N/A:H (5).
- Workaround: fewer offloaded bridges than the smallest limit (4, 5);
  do not remove the last port of one tree from a bridge that spans two
  (6).

All six were found by an LLM review (Claude). 1-4 and 6 were reproduced
in QEMU (x86_64, KASAN and lockdep) with dsa_loop given the tag_8021q
ops, a second switch in a second tree and per-switch bridge limits (a
test-only change, not part of this series), on veth conduits, one run
each:
- redirect: tc ingress matchall mirred redirect from a port of a
  vsc73xx-8021q bridge to a standalone port, one frame sent in the
  bridge's tag_8021q VLAN: on net 28a371228 "Oops: general protection
  fault ... KASAN: null-ptr-deref" in br_vlan_enabled() from
  vsc73xx_xmit() and tcf_mirred_act(); with the series the frame leaves
  in the standalone port's VLAN;
- leave: two ports with a 400 ms netem delay leave the bridge with 20
  broadcasts queued: on net "BUG: KASAN: null-ptr-deref in
  br_vlan_enabled"; with the series 18
  of the 20 leave in a standalone VLAN and dmesg is clean;
- edsa, the same redirect: on net the frame leaves with a FORWARD tag
  (first tag byte 0xc0); with the series FROM_CPU to the port (0x40,
  port 2);
- two trees with limits 31 and 1: on net the second is handed bridge
  number 2; with the series its port is bridged in software with "Range
  of offloadable bridges exceeded";
- a bridge with one port in each tree, the port of the first tree taken
  out, a new bridge created there: on net the new bridge gets the number
  the second tree still uses; with the series the next free one.
5 is from reading: dsa_loop has too few ports to reach 32 bridges.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  net: dsa: free struct dsa_bridge after an RCU grace period
  net: dsa: tag_sja1105, tag_vsc73xx_8021q: read the bridge once in xmit
  net: dsa: tag_dsa: send a marked frame of an unbridged port from the
    CPU
  net: dsa: do not hand a switch a bridge number above its limit
  net: dsa: do not take a bridge number past the end of the bitmap
  net: dsa: keep a bridge number while another tree uses it

 include/net/dsa.h           | 14 ++++++++++++--
 net/dsa/dsa.c               | 17 +++++++++++++----
 net/dsa/port.c              | 21 +++++++++++++++++----
 net/dsa/tag.h               |  4 ++--
 net/dsa/tag_8021q.c         |  6 ++++--
 net/dsa/tag_dsa.c           | 14 ++++++++------
 net/dsa/tag_sja1105.c       | 21 ++++++++++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 14 +++++++++-----
 8 files changed, 79 insertions(+), 32 deletions(-)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

