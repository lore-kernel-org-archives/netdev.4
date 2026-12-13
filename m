Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190985;
	b=DuI1ANZtfpSourRQ/26gov9vBFqzHYFV1T8BZenugazHXAyljT4aaNlrXMnsG100c1Fm
	 zK0yEjB2c1mDn8IDh+tsO96ZcipiiRI2Z+79awR2JZwhyHf9b30LV0BYjiGZEE+sNvp+M
	 22eKYgQ5uTZJPUm2soV6xtMebX3BEmA+CaidoEW0eGkcxvG5rhyfIL5hoUx5aHN8ZjsYO
	 opV9a1dzHNJUo+NxEFk/Aw+nhVboe7H6PuGpuwdgmlwQRF0gKcY4qD1/gMOE5rPD2wBM9
	 +gLCAG51Rq3LuGkWcW8cd6jwZMfaktifAnTveKsLYC9FJT66V2J7+8El7Y046dvoAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tOcM139YfepCpCaVkUem1FyOgVrfKBSoYTQYmVDrngU=;
	b=t4lEMe0bSHhs0lS4dqwQ+16hzt0tET2eUKErdXOfW5I9sg4JcCUlC27yx49QCJmn7khY
	 Tqecwe8ZbVF+gmibZW1/WPY/IZUyJRiD3Uzbp1jKGh1E4iFK0PZszetzg59K2FEImJLRp
	 voL48BhLoqiTPdMQCveWbYgYZvgUW+xwm7Skz2yOeTS0a2wXpSY2F9hJCOy/MUXouocGe
	 9RUzFv2JQnBds6p3V3YFWzjt9SsptWpnvzmesDO2zf+0sZNvGLmP1AENqJXplflhl1qjC
	 wKDuluhNRCz5rQ6l2reWUBzA7btq09LB3uqtf7r3/KIvTSq9uAqjkn+QV7Zmhji5KYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k0/d00h8";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F44606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0/d00h8
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so5758089eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190984; x=1797795784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOcM139YfepCpCaVkUem1FyOgVrfKBSoYTQYmVDrngU=;
        b=k0/d00h8iToXJFgXVB4hZLPfD41lyIBAXQlakygMD3mhP/FMCI1w9SuHX+MUAJPdQg
         aWeSd6bzvAx1SbAFqax867pC9ijJnCeOI7ml3kPY6+oJSEK6BkgQ7YhjYrrVdP0kVyKD
         rwBmox867fFCCpubkRx6KpUTALGAmTMcPKVP8o+GuEN9pb1xrPLDyac7wXSIaX/z7Jzy
         yTq3v6Bs8J7N7FHK7gYuyWyfAn6H3Pw/Y+ZVc0FDCQoJEiWvn9zr25P8VCtTdO3UZLCl
         jsbDSqCczhfcf+6kkcNn8z4B2ZYg17SWuTc2M/mP7ep7dz07nz/RMgvy87Yec5HDLUiY
         FQbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190984; x=1797795784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOcM139YfepCpCaVkUem1FyOgVrfKBSoYTQYmVDrngU=;
        b=Tsu/rGE18xpx9lMjnpRFWYMFF2Yk1nTkiUek7+HZ98uqy2RMs9qPaCNw1es683Hn76
         A1Cl5RJW/aga43/goPpsObv10KO6wbmP16zLz2PFENnANSVUWDKene0Selcn0t6RUx2d
         x7dT+R0Rg7rTo3hJGMwdvQb2bfORy6RNlymypwahSon05AMNQup9orTmRKXNslVRYZt/
         m29yrt+puNJgGuhukbS8Hv6+tTO0QTV5i9WOcczSkmSGn2zMCbDa4AYNQ9dKS/+frkyr
         ExIF2QPLSb7O1zH9hXw72NZjbefiF0rPbvljKmglTWt4G3mJFy2yUiI+8V4gZWjMovim
         xP/Q==
X-Forwarded-Encrypted: i=1; AL+hErFPWiNngJlscoR9VcXnfZ1KNDh5xCKOyJA3H/adMnzkwWl87CMhGDOhpF7KOxEyJuzMH6kEw0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvIgfoB1Y0C2fQbMtdbC/+sTYYOodyeFRLODPxZNf/sY9k4yz0
	a/5lPrTO+g0GurjIxxQyFBBDRnGzYh0vvCHciPGSGiEP2lVRvDaqRVBY
X-Gm-Gg: AZFdTZdSzsXYGdanr9Zj3YCRyQ+0172JB70Kb+VJ9828yvZr/PmtleUEAWRggIoRa0l
	Qir3EIP0P/Yr2XJa4hv2BYNuDLicLC02lQg6V8JUw1RKfwNKfv7/uNlnYsHJm5c95sSr8apVnzz
	A1EcRenTtwT24BU+kKqlX5eTaAR5Eqk5lbWWUfU3BBxY/AHlZmO9YoIvYLxxxoVDL1rZ8RVo2in
	0b94rpWYAoXEvXqKWhrB8aJ3tgLrfyNgSmJKoHzZ4Xx1cCwnlQtOrkJrO3nnyN1rrC6/mU7g8BR
	tvv3uBndWHClng8BLOX1s6XDHB/luQ/bckR9ybEk3Ta3EaRtBxCZuw3jbEvdrUB9patx4GSVJLF
	+FfN0yvXBYItsExzJkYGfBG5XyqnJKfAGc3aWqH47wMdCd7xqA923JN+dnFrsUBWJdi/Lpr1DrK
	tDVC2532NNoG4kFe30Pc/qWPoPxBNJyaxhSNBon/t7Ge2jQX6FngEcEsoFYyUcrAl/2NfMMqlBx
	2XPZMxt1JMMdBMGZbGJg3At2+vOIlmt38y5tsMJHi6DHqb0EjKr3PJsWY5SgqmSW6+/YaQgV+h3
	LlVursKlrt+V0EA1AUlFDuaKza6htbHpENWi4MFvRIKMPYpPNnpW/s0DMTwvgkUK61xFjFQXbje
	/3BPJ47K2EnXsm4VzdxQN3w==
X-Received: by 2002:a05:7300:2153:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-389fc99044bmr5665965eec.41.1797190983652;
        Sun, 13 Dec 2026 11:43:03 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:03 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net 0/6] net: mscc: ocelot: fix the offload of a bridged LAG
Date: Sun, 13 Dec 2026 11:42:55 -0800
Message-ID: <20261213194301.3216915-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

This series fixes the offload of a bridge on top of a LAG of ocelot
ports. Patches 1 to 5 change ocelot_net.c, which only the VSC7514
switchdev driver (mscc_ocelot) builds. Patch 6 changes ocelot.c, the
switch library that felix, seville and ocelot_ext also use.

Patches 1 and 2 fix the set of ports that the events of a LAG reach.
The loops in ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() read a lower of another driver as
an ocelot port, and they return at the first lower whose bond is not
this LAG. The loop of ocelot_netdevice_lag_changeupper() also converts
a notifier value a second time, so it ends after the first port, and a
join error reads as 0. So only some ports of the LAG join or leave the
bridge. The effects include frames that the switch drops toward the
LAG, WARN_ON(!p->offload_count) in nbp_switchdev_del(), and a read of
freed memory in br_vlan_enabled() after the bridge is deleted. Patch 2
walks all ports, passes a join error on, and undoes the join of the
earlier ports when a bridge join fails.

Patches 3 and 4 stop a bridge leave and an unoffload for a port that
did not join or offload. A port of a LAG with a TX type that is not
hash stays in the LAG in software, but ocelot_netdevice_lag_leave()
still runs a bridge leave for it. This can hit the WARN_ON() in
ocelot_vlan_unaware_pvid(), and ocelot_bridge_num_put() can clear the
bit of a bridge in use or call clear_bit(-1). Patch 3 fixes this.
ocelot_netdevice_lag_prechangeupper() passes its arguments in the wrong
order, so the unoffload of a LAG that leaves a bridge goes to the lower
port, and the bridge ignores it. The bridge then deletes the bridge
port of the LAG with its offload count, and its hwdom can stay busy
until the bridge is deleted. Some VLAN and MDB entries also stay in the
switch for the ports that left. Patch 4 fixes the order, and it also
unoffloads the LAG only for a port whose bond is that LAG.

Patch 5 fixes the test in ocelot_bridge_num_put(), which reads the
result of ocelot_bridge_num_find() as a boolean. The number of a bridge
with no ocelot port stays in use, and number 0 is freed while its
bridge uses it. Two VLAN-unaware bridges can then get the same number
and share a pvid, so their FDB isolation fails.

Patch 6 fixes ocelot_port_bridge_join() in the library. If
ocelot_add_vlan_unaware_pvid() fails, the port keeps the bridge and the
bridge number, and the error paths of ocelot and of DSA do not clear
them. So the port can stay in the forwarding domain of the bridge, and
ocelot_single_vlan_aware_bridge() can read freed memory after the
bridge is deleted. Patch 6 clears the bridge and the bridge number on
the error and applies the forwarding masks again.

The order of the patches matters:

- Patch 2 changes lines that patch 1 adds, and patch 4 changes lines
  that patch 2 adds. So patch 2 and patch 4 do not apply alone.
- Patch 4 needs patches 1 and 2. Without patch 1, the loop can skip an
  ocelot port at the join and reach it at the leave. Without patch 2,
  a LAG of two ocelot ports gets one offload at the bridge join. In
  both cases, the unoffload of patch 4 then hits
  WARN_ON(!p->offload_count) in nbp_switchdev_del().
- Patch 3 leaves the same bond test in ocelot_netdevice_pre_lag_leave()
  to patch 4, because that test needs the argument order that patch 4
  fixes.
- Patch 5 needs patches 1, 2 and 3, because each one stops a bridge
  leave of a port that did not join the bridge. Without them,
  ocelot_bridge_num_put() gets a number that the port did not get for
  that bridge. With patch 5, it can then clear a bit that another
  bridge uses, or call clear_bit(-1).
- Until patch 4, ocelot leaks a hwdom each time a LAG of ocelot ports
  leaves a bridge in which no other port has the hwdom of the LAG. With
  patch 2, the -EBUSY below then comes sooner.
- The statements of patch 6 on the bridge number hold with patch 5.
  Patch 6 alone makes no case worse than before.

In a git apply check of the release tags v5.11 to v7.3, the whole
series applies from v5.19 on.

Patch 2 changes what a user sees. A bridge join of a LAG that ocelot
cannot offload now fails with the error, -EBUSY included, as the bridge
join of a single ocelot port does. Before, the LAG joined the bridge
without the offload. -EBUSY comes, for example, for a second VLAN-aware
bridge, when all hwdoms of the bridge are busy, and when a port of
another switch already offloads the LAG.

The hwdoms of a bridge can be used up by a leak in the bridge itself.
When the ports leave a LAG that stays a bridge port,
nbp_switchdev_hwdom_put() keeps the hwdom of the LAG busy, and it stays
busy after the LAG leaves the bridge. After enough such rounds,
"ip link set <lag> master <bridge>" fails with -EBUSY, where the LAG
joined in software before. This bridge series fixes the leak:

  [PATCH net v5] net: bridge: switchdev: fix the hwdom state of a port
  that stops the offload
  https://lore.kernel.org/r/20261212010142.3570196-1-koralilgun@gmail.com

v6 of that series drops its ocelot patch and follows after net applies
this series.

The series does not fix the nested LAG support. ocelot offloads a LAG
whose upper is another LAG, and at least these two cases keep a wrong
state at the end of the series:

- The undo of a failed LAG join runs only when the upper is a bridge.
  When an inner LAG of ocelot ports joins an outer LAG that is a bridge
  port, the join of a later port can fail in
  ocelot_netdevice_bridge_join(). The failed port clears its bond in
  the error path of ocelot_netdevice_lag_join(), but the ports before
  it keep the outer LAG as their bond and keep the bridge state. The
  link of the inner LAG to the outer LAG fails. The unlink of an inner
  LAG from an outer LAG leaves the same kind of stale state on
  net/main, and the series does not fix that either.
- A port that joins the inner LAG after the nesting loses its LAG
  offload when the inner LAG leaves the outer LAG. Take bond0 = swp0 +
  swp1 in bond1, with bond1 in br0 and all LAGs with hash TX. swp0 and
  swp1 get bond1 as their bond. Then swp2 joins bond0 and gets bond0 as
  its bond. At "ip link set bond0 nomaster", from patch 2 on, both
  loops skip swp0 and swp1, because their bond is bond1, and reach
  swp2. ocelot_netdevice_lag_leave() then calls ocelot_port_lag_leave(),
  which clears the bond without a check that it is the LAG that the
  port leaves. So the bond of swp2 becomes NULL, while swp2 stays in
  bond0. On net/main, both loops return at swp0, the first lower, so
  swp2 keeps bond0. In both cases, swp0 and swp1 keep bond1 and their
  bridge state.

Should ocelot stop offloading a LAG whose upper is another LAG, as a
later patch, instead of a fix for each nested case?

Tools: Claude Code (Anthropic) read the source, wrote the code and the
changelogs under my direction, and ran the W=1 builds, sparse,
checkpatch and an apply check on the stable tags. A separate Claude
model instance reviewed the whole series; its findings led to the
present form. I reviewed each patch.

Testing: none of the faults was triggered, and no fix ran on hardware. I
have no VSC7514 board. Patches 1 to 5 change ocelot_net.c, which only
the VSC7514 driver (mscc_ocelot) uses; patch 6 changes ocelot.c, which
felix, seville and ocelot_ext also use. A Tested-by on a VSC7514 board
would cover the series; one on an LS1028A, T1040 or VSC7512 board covers
patch 6.

Koral Ilgun (6):
  net: mscc: ocelot: skip the lowers of a LAG that do not offload it
  net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors
  net: mscc: ocelot: leave the bridge of a LAG only for a port that
    offloads it
  net: mscc: ocelot: unoffload a LAG only for the ports that offload it
  net: mscc: ocelot: free the number of a bridge that no port uses
  net: mscc: ocelot: clear the bridge of a port whose bridge join fails

 drivers/net/ethernet/mscc/ocelot.c     | 14 ++++-
 drivers/net/ethernet/mscc/ocelot_net.c | 71 +++++++++++++++++++++-----
 2 files changed, 70 insertions(+), 15 deletions(-)

-- 
2.43.0

