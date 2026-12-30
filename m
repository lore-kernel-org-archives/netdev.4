Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637862;
	b=FXfJ2RxhAdd/9u5uIharH5kFlYU/i7FzNZE844kUX2Mz9BtbLVJhIeyJNTed+lsQ9Ep7
	 rkDGm8SspDAhqw8sSN3vllMo7I/YkMCMnUbuC6qaPLZ15SSuufGyeqrZTgvr9N3IlsmaJ
	 bceTIjK0usJUuA7KQXl9Or6dkyBV/qz9yHG2QQLO9Jbw28HZHlWZ/obzkGyT/ChtGhxks
	 j2zYlJKLRilW9gm6vkIXnSkYlhXFN8xl86VivGFFvtM5lbq7pss2hoWZNVuDjVGYcSkdi
	 dmp7pD9AlR61emOgRjczqNAUUKHq9mJ36qEIGspkNnB/PIs868xwSV3wvg+KmIKKJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
	b=DINIOdFaZ9eJDwND9/P8KRQmu0MGhKO8DBNHLlB6NAi7lHF+lnHJGdB1ixX1BC1oeN9h
	 RHkHEizpeV4Mo+OCMQu4oCnWUMx9PH+osta1EGH6BECX6dpf9HNb2YPRqz6KFBPfwxTbP
	 UAxVU+lO0uYwwLEhEfXOewbUTl3J794vdl9fW8N1mdizmz1XFqRIk2y3fosNASpufyx6o
	 DNYZTp+Lw0HC2IsbcnsfWnyAKBxRBIvAHpE8MVQx3Y2QS8MiNl+WWLdZtgPA1PN61Dfxq
	 UaZ3lewLFGACWXLnEn6d2dRHxXKdMuUPr3mACS98uFZktKMBeo8icPXG34+hOtDXPwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh17fSnI;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A4E606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A4E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh17fSnI
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso3185631a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637861; x=1799242661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
        b=Zh17fSnIP6gRT1A0/IM7ae6H+Opp/e5F6JTq0IsC69IElXyBHlfsfjg0vqRz1Et+kN
         xlg01ud2vKkE0ri7KvsQqNM9llm1ulKnx099dQv9HURPSZ44z4j3xHDgev6/Ne7CtynH
         yhZ/7gDU4cv/zZeF97gYkMY11xj5YGe/kwnY1LT45zXTnMMZ7x64heFb49wMmkCO4iTG
         /+puS87I7kdDEq+KNjcnvlM6KQL9OqeyCI7dU/FDEioCpD+QtG8FfapBK4ixHm5qA6R/
         5h1Uqk4e8KyrXl2nSAZPk3UU9MSOSUVe94eaOygSGtzshQ70uWo9MELvpdIvQ65t3cjV
         JQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637861; x=1799242661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpUHpTriUegMmWPjh6IvLEN3ualACDIveYwsVOerz+g=;
        b=TpWHvzpPGsarTtNHfGR3OFi2DFTIobjDK01kBrGkBCNo9WAMAnUfcEgLitWIsLnnTb
         kKZMQ0LCCGygbe7ZHg0/7kHxNLnkqtO5Paz5MQerlS7jqCBFs0STZm90WRqMf/P7j4zV
         z8+ugnEbNifd9XpyRImDKDbnJa3TPIb+K83tzRjhd9cha9oqDDb9KpzWM0lG0mpsNU5y
         BeVuzULULwkf2tu6q/6gJQWSDcl/fEJUpcY4i8LNHARarlad5vJJn8alJFX60f3KqI+Y
         rMMYQ072CZhXoXFlRCBn4dYZZ5C+78Hvaw9my8ZOtdtbJXUQVk1CEZ5zmrdwZt43gZuh
         ICoA==
X-Gm-Message-State: AB4q+uGJw7qKFLpV7dyZfhdmpFcbgEqXY7890EYtv4MficR4BvnXAwRx
	p+TjIo0SAzBchVGH41GTa677jRVhtrgTcTSp4uhac69LIDttsjaVh8ErIV9kmm2rfDw=
X-Gm-Gg: AZFdTZcZqTzJXB+WwzlDNXN/lewKvsO/di4nziZL+T+kGZ2c954L+sTZIBuA4xR0+CZ
	16gYRDvzS7CMUYdLt2yGS6RKB0/DdafZqEE+9Froq6q5x3YW6ssI2dzjPCUFB7xvyII05iku0jm
	japA0bN+uPpyEtoJP2zvMDYw4pvawS6OwZx7FuaekcgSjlmY8QYEySmTyRE4AUzUIUp3rwliJd3
	BPt/c9mYycz7JsiKb7gQnZ2tZ8Zh8fHMweSRDHK4EPAFIHovWatnnqmvwkBrM9BIoBlSDeBVX9M
	7lnc5ijuLwSpZ9gS2rKpI4FoLnNJ0ZUuw10uLm3adzHUB63zQWgY5CXVoGXPcp7CCkjHH5Ps4DB
	5CS3lv0aiyHslpYe28b4XYWibXnqUp9ELEetgqFKk6p+Wd1E5lMfsbo/AdtIW4rj+NjnARYQDUS
	lFDjMViVy3z4bDh/GL8o7FOhK1QsYQq5z+X92QT/4F2SiiTn2A/8OofmpP3nXqRlSVGR447W2NO
	U+AseYF6B/Zl7+6vbUUKBjfQsX/5grZFZSJyU0QMBT704+pQ5V9uSGFdUjMjbWw6tkcGP0taFsR
	f8otzi21ItWyz51Pa/aULHv1qimETy5TWjwGkR52HWKR0ro7pw3K+lXD8r7i4YU4ebAcxqdzkct
	US8qYrF0HFzQc2rteHRbuvA==
X-Received: by 2002:a17:907:180a:b0:c59:a638:7769 with SMTP id a640c23a62f3a-c59ea8264e0mr1455044366b.34.1798637860337;
        Wed, 30 Dec 2026 05:37:40 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f6e3sm990794466b.8.2026.12.30.05.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:39 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4] net: dsa: b53: enable assisted learning on the CPU port
Date: Wed, 30 Dec 2026 14:37:38 +0100
Message-ID: <20261230133738.403552-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The switch does not learn addresses from the frames that the CPU sends.
b53_setup_port() turns learning off on the CPU port, but turning it on
is not enough: with the bit of the CPU port in the Disable Learning
register cleared by hand, a BCM4908 still flooded the frames for a
station behind the CPU port.

So when a station moves from a LAN port to an interface of the same
bridge that is outside the switch, for the switch it stays behind that
port, as long as the link of the port stays up. This is what happens to
a client that roams from an access point behind a LAN port to the Wi-Fi
of the router itself: the bridge knows where it is now, but frames from
the LAN do not reach it until the old entry ages out, which takes five
minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
describes the same case.

Let DSA put the addresses that the bridge learns on such interfaces into
the address table, as static entries towards the CPU port. DSA removes
such an entry when the bridge sees the station on a LAN port again. This
also stops the switch from flooding the frames for Wi-Fi clients to all
LAN ports, which it did because it did not know their addresses.

Set assisted_learning_on_cpu_port in the setup function of b53 and of
bcm_sf2, but not for a switch without Broadcom tags. In the bridge setup
that Documentation/networking/dsa/b53.rst has for it, a VLAN interface
on the conduit is a port of the bridge, and the bridge learns the
stations behind the LAN ports on it. DSA would add them all as entries
towards the CPU port, and they would lose their connection. Such a
switch keeps the old behaviour, including the problem above. So do the
BCM5325 and the BCM5365, which I could not test.

The problem also stays when a station moves to a port of another DSA
switch tree in the same bridge. DSA does not pass that on to the first
tree.

b53 has one address table for all bridges. With this patch, if one of
them learns an address on an interface outside the switch, and a station
behind a LAN port of another one has the same address in the same VLAN,
the other LAN ports do not reach that station until the first bridge
forgets the address. mt7530, ksz9477, lan937x and yt921x also use
assisted learning without FDB isolation.

This was found by chance in the driver code, while working on OpenWrt
support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
user on GitHub. It was then reproduced on that router, which has LAN
ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
from a LAN port to a TAP interface in the bridge, with the same MAC
address, and is then pinged from the port it left. Without this patch,
none of 15 pings was answered on the BCM53134, and on the BCM4908 the
first answer came about five minutes after the move. With it, all 15
were answered on both.

The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
use Broadcom tags on the BCM53134, which is behind a port of the
BCM4908; mainline does not use them there. With the tags off and the
bridge set up as in b53.rst, a station on the BCM53134 reached the
router with this patch (15 of 15 pings), but not with the flag set for
every switch (0 of 15). No selftests were run.

Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    v4, from the Sashiko review of v3:
     - set the flag in b53_setup() and bcm_sf2_sw_setup(), instead of
       setting it in b53_switch_alloc() and clearing it in b53_setup() only.
       So bcm_sf2 without tags keeps the old behaviour, too.
     - the BCM5325 and the BCM5365 stay as they are because I could not test
       them, and no longer because they should learn by themselves. So this
       does not have to wait for a test on them any more.
     - describe what this does not solve, and what happens with the same
       address in two bridges. I tried that on the BCM4908: none of 10 pings
       from another LAN port was answered while the second bridge had the
       address, and all 10 before and after that.
     - tested again on both switches, with the same results. Up to v3 the
       kernel for the tests had an earlier version of a fix that is not
       merged, for the way DSA counts these entries when an address moves.
       Now it does not:
       https://patchwork.kernel.org/project/netdevbpf/patch/bf1624a8295e435bfbe75534f51c9c87809378c7.1794696609.git.julius@bairaktaris.de/
       The race that it is about exists for all drivers with assisted
       learning, so with this patch for b53 and bcm_sf2 as well. I did not
       repeat the tests without this patch.
     - dropped Florian's Reviewed-by, because the code has moved
    v3: https://lore.kernel.org/netdev/20261229110632.660606-1-kudzo51@gmail.com/
     - leave out the BCM5325 and the BCM5365 (Jonas Gorski)
     - dropped the part about opcode 1 from the description. It says now
       only what I measured: turning learning on for the CPU port of the
       BCM4908 is not enough. So the Fixes tags still name the commits since
       which the CPU sends tagged frames to a bridged switch, and not
       f9b3827ee66c, which turned learning off on the CPU port of b53.
    v2: https://lore.kernel.org/netdev/20261226201728.857489-1-kudzo51@gmail.com/
     - cover b53 and bcm_sf2, instead of bcm_sf2 only (Jonas Gorski)
     - do not set the flag for a switch without Broadcom tags
     - tested on a BCM53134, too
    v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gmail.com/
    
    I could test only these two switches. On net this is compile-tested only.
    
    In the first test on the BCM53134, the kernel without this patch had v1,
    so the flag was set for the BCM4908 only.
    
    When the conduit is a port of another DSA switch and is in the bridge
    itself, without a VLAN interface, the flag did no harm in my test for
    v2. It even solved the problem there: after the move, 15 of 15 pings were
    answered with the flag, and 0 of 15 without it. b53 cannot tell these
    setups apart, so it is off for all of them.
    
    On the BCM63xx each hash bucket holds one entry. If another station is
    in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the switch
    keeps flooding, as before.

 drivers/net/dsa/b53/b53_common.c | 10 ++++++++++
 drivers/net/dsa/bcm_sf2.c        |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 686d5eaf0bbe..4e3a1b6e00b9 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1406,6 +1406,16 @@ static int b53_setup(struct dsa_switch *ds)
 	 */
 	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
 
+	/* b53_setup_port() turns learning off on the CPU port, so let DSA tell
+	 * the switch which stations are behind it. Not without tags: then the
+	 * conduit or a VLAN interface on it is a port of the bridge, which
+	 * learns the stations behind the user ports there. Not tested on the
+	 * BCM5325 and the BCM5365.
+	 */
+	ds->assisted_learning_on_cpu_port =
+		dev->tag_protocol != DSA_TAG_PROTO_NONE &&
+		!is5325(dev) && !is5365(dev);
+
 	/* The switch does not tell us the original VLAN for untagged
 	 * packets, so keep the CPU port always tagged.
 	 */
diff --git a/drivers/net/dsa/bcm_sf2.c b/drivers/net/dsa/bcm_sf2.c
index c46b378e7150..5c8010aa877f 100644
--- a/drivers/net/dsa/bcm_sf2.c
+++ b/drivers/net/dsa/bcm_sf2.c
@@ -1103,6 +1103,10 @@ static int bcm_sf2_sw_setup(struct dsa_switch *ds)
 	unsigned int port;
 	int ret;
 
+	/* As in b53_setup() */
+	ds->assisted_learning_on_cpu_port =
+		priv->dev->tag_protocol != DSA_TAG_PROTO_NONE;
+
 	ret = b53_mirror_init(ds);
 	if (ret)
 		return ret;

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.98.0

