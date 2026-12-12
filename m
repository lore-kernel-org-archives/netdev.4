Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037309;
	b=LzljXGUppri3+0LjTApN9jxFp+ehdrZhW95NIkYhTGzUoRxlcqfhd1LUVZO19dbg09Os
	 s2z8lJjLK2Ut7FQp5OuaZw4UX/Q7YzT3YgndbEjtTTG/ChOkaBeVFBl/HGmedFWLWWGhn
	 PovlNoiDi66U7P+97QBVlSEJv6j3b5VtCaf6MwtGD5uowOHutaeAGyRhQxfXxnUIt2QXv
	 ELrW3M8qBrca4RZw/2JZmdKAm52MogjGUnUiq70dFgvcIWa1XbIMuJFM+SHo1KUVG5Crt
	 RpuK15Igbi+UvWlVKRaB7goem3gms8G6i23jXTNpd18ZOr+p1+yXAbBRNz3BEtq/v2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
	b=zRGxg4FY2PfgIjrFWlQjtNr25SvIuyGhY+EDzXc0RxKsYUss1LYMFtnUOyjZfPBu4NrX
	 Ir/I7OO/dxelTEBLH9+uwUOtWuyTHfuD1wkDPp8dZrCeot8CqdB8UD0lMNatsBt+arQUs
	 ik4k04sOodUGBOkzEANt2o88UtDgSA7dvf+utkJcgUJxuRFc1Jq9idGY2jVfWO7Y00wX2
	 uvYspTA3hW/2bQoZ1I6M1gz+cAnjRjc8gQ8CJZLDiin0eeh9EZLnWHWRAJZb0l319Tvri
	 bI3BJEwnWs/kmihS8W90lLrU3uY++P4Sqtgo9qD+bz0RwcDlE2Vl90Q5xjQFnQDUwDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQiOnzhe;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F33606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F33606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQiOnzhe
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so3502713eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037308; x=1797642108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
        b=VQiOnzheu5PiA5thw6wQJ2Jl0sgP0HgEQ4AUoFs3e/3ghxCUG5swBoQgepeKNU6vVT
         Kd0Z2utqW7Wf7bRurndJLpu36OcDGkgExfHMXIEtcbpwUt5zXPNRJj+piCG9WmXxX7pb
         eSEunPRKo2N0BRv+bAEdQyM96z6FgxpFt/FvfJvJwJO++dr255BLCbpjYdvlSzIsWG6D
         HzkV+s9wiGqBqDehcQrB9sLSu8W8h7WbheflOqtP4HHrcQWs955uWUpWnAPcARGrzfNW
         MZhHvI+ruqTkorkwTEojLIuO0UI3c80fQjJSoc7a5X84nU2vuUrcsXCmpzXhf9r2Or6z
         Zwtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037308; x=1797642108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
        b=Nl6gZ2BYRf8Y5plckfLT1kvLM/EhUtJyU72Gc9d/Pw3omwRnH6XUHfgUxUdMuqifa/
         1woc00X7GU9ALxKMejc74Az6qjBo2cK7Df8sBqQMbV+pto/c8s2G2kUcXwy0gwempjtD
         c7NWyUCifuZ1dkE6ofcG+MKNpiVGY97Xe0lbkXQVc7xYgkDr8/oYjlCDuBNnAX0BXcnE
         wbKZrMvAl0sOHkzXLe/XvREhZL9KouusRQXDb+tKwfteogKnhes86eWx+YawB0u2sfVs
         Y2/+H2osmlmcI5zArmWfFyGwsHg1+85NmcxtVEXX5myTiIxkVEP90S9SckbfHRj9KLsv
         fJfg==
X-Forwarded-Encrypted: i=1; AL+hErGhAAFykezeQV36zompTtcWLV3tvrjpqGEbMHzNv6OvQeOCBIs2TuCpJcKut5hIj0XZ7gEUMO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7lTfbIsuKg0zLFurS0RWxb1IQQ0P6WZYFAZHnL6oXqbj1esdP
	q9M0clPWEz9hqx+a6dF9t2dZcUrv0pMus7/mWKPU/pLrHSoox93IOath
X-Gm-Gg: AZFdTZcrsNRHteJ/jhX6B1AlUCF52M7yxA4cyr6Fi944HV1Xp+sGnvJXqqjG4XhWHvX
	rTg4bL4VKb6HVb57PraonYh2nukcHFRUbm8WZlkgLGmmiIrQHK5Q9IESnqBgdlOi5Icuc9yZiOr
	hjsW75/EsJJQ5cJlW+x1krJrkN3Yb5UqVM3uCedMe2AOXjbkjUqxti/F5F5rRjySWJsXunOmafm
	CK7mQgRPpRAQF4hy7pMHH58863XYApQnNOr3F2C711q6It/ATpZY7SNQ5flYbS9le++GnGWOMLN
	LIHDzSIwCInxvkIlteJvBveZr7epATP3XoA8IQoRJqWca14KcruDBGZO1t785k+DBm6LqqKQjes
	WXnXGtBa7Gcvp7bGYNr61TTkP4FM2Pe40crMeEV19b8mN6Ttva/gu99qAxZ2IR6tyFu2Ok/ZRGL
	5ob1GCSw2CRmycozw+biIDypGoiWOhUMHHS65HCInQGUQVlsLrtIfhSCZ4kMkN3Ce4CSmC9PM37
	EIEIcHO/CF042sBGSNQ/9aE9F3KOPLVUORUebdl6oih2sJNCPwqym911g+Fw7mVfHQXPGW/kZb0
	9CsTqv/ctsK0oKTqHalpZOTTEOKQjRKNgeWUWy3cZpCtKfhvSEFndgB5cfimUbCztoSoPtvndkC
	/xroENn7A+hLq4RfcY9p18ws=
X-Received: by 2002:a05:7300:1491:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389e35ee953mr4141204eec.16.1797037308069;
        Fri, 11 Dec 2026 17:01:48 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:47 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v5 0/4] net: bridge: switchdev: fix the hwdom state of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:38 -0800
Message-ID: <20261212010142.3570196-1-koralilgun@gmail.com>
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

When the last offload of a bridge port stops while the port stays in the
bridge, the bridge keeps the hwdom of the port. Patch 4 clears it, as v1
to v3 did. Patch 3 keeps offload_count at 0 after -EBUSY, a case that
patch 4 makes reachable for a port that stays in the bridge. Patches 1
and 2 make rocker fail a bridge join, and ocelot a LAG bridge join,
whose offload fails, so the count patch does not make the WARN_ON() in
nbp_switchdev_del() reachable on them. A read of the other callers of
switchdev_bridge_port_offload() found that, for a port that br_add_if()
adds, each one passes the error on, or names a device that is not a
bridge port (prestera for a LAG, icssg for each port). Where DSA drops
an error, it does not unoffload later.

Patch 2 keeps the end of the ocelot LAG loop after the first port on
success, so only the first port of a LAG joins a bridge, as on net/main.
It makes ocelot_netdevice_pre_lag_leave() unoffload the LAG only for a
port that joined the bridge, so that the count matches. Without that,
the second port that leaves the LAG hits the WARN_ON() in
nbp_switchdev_del(), and with patch 4 the LAG can lose its hwdom while
its first port still forwards. v4 made the loop go over all ports. The
Sashiko review of v4 showed that such a loop also needs a skip of the
lowers that are not ocelot ports, an undo of the joined ports after a
failed join, and a leave of all ports when one port fails to leave.
These changes and other faults in the ocelot LAG notifiers, for example
a LAG that leaves the bridge is not unoffloaded, go to net as a separate
ocelot series after this one, because they need patch 2.

For rocker, a flag in struct ofdpa_port that skips the unoffload after
a failed offload would be smaller. But the port would then stay in the
bridge without a hwdom, as on net/main. A failed join matches DSA and
mlxsw. Only a bridge master gets the error back, because
ofdpa_port_ovs_changed() sets bridge_dev before the calls that can fail
and has no clean undo.

Daniel Machon reported that the fault reproduces on lan969x and that
v1 clears it, while he prepares a LAG series for sparx5/lan969x:
https://lore.kernel.org/netdev/20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net/

lan966x never unoffloads a LAG bridge port, because
lan966x_port_prechangeupper() unoffloads the lower port. That fix also
goes to net as a separate series.

Test: net/main 8a1263432522 plus a local change with empty LAG ops in
dsa_loop, x86_64 in QEMU (TCG), dsa_loop with tag protocol none, and a
QEMU rocker device with one port, cabled to a virtio NIC. A local knob
made nbp_switchdev_hwdom_set() return -EBUSY as with all hwdoms busy,
and a local trace printed offload_count and the hwdom. The tests ran on
net/main, on patch 3 alone, on patch 4 alone, and after each patch of
the series: the rocker test and a test with a frame that the knob marks
in three boots for each kernel, the other dsa_loop tests in one boot;
each commit message gives its results. These tests ran on v4. v5 changes
only the code of the ocelot patch, and the test kernels do not build
ocelot. The ocelot patch is only compile-tested; no ocelot hardware was
available. W=1 builds of net/bridge/, drivers/net/ethernet/rocker/ and
drivers/net/ethernet/mscc/ with allmodconfig, allyesconfig and an
x86_64_defconfig-based config show no warnings on net/main and after
each patch, and neither does sparse (C=2) on the four changed files with
the x86_64_defconfig-based config.

Not tested: ocelot hardware, so also the ocelot patch; a frame that
a switch marked with offload_fwd_mark, so also the LAG leave window and
the dsa_port_change_conduit() window; a port with TX forwarding offload
(mv88e6xxx, tag_8021q); a real -EBUSY (the knob replaces a full
busy_hwdoms); a failure of the first ofdpa_port_vlan_del() or of
ofdpa_port_vlan_add() in the rocker join; rocker with OVS; an offload
from a second switch; dsa_port_change_conduit(); mlxsw and the other
drivers that call switchdev_bridge_port_unoffload(); team; bridge VLAN
filtering; the error path of br_switchdev_port_offload(); an unoffload
while frames go through the bridge; the kernel selftests; lockdep,
KASAN and KCSAN.

Stable: patches 1 and 2 apply to v5.15 and later (patch --fuzz=0 on the
release tags). The error part of patch 2 fixes a commit from v5.12, so
v5.12 to v5.14 need a backport of that part. Patches 3 and 4 do not
apply before v7.2. Both have context from f76ae12b6ba3 ("net: bridge:
use atomic ops to read/change p->flags (III)"), so older trees need a
backport that adapts that context.

Claude Code (Anthropic) drafted this cover letter under my direction,
and I reviewed it.

v5:
- patch 1: states what the deferred ageing time does to the ageing time
  of the switch, and that the undo can give the port another internal
  VLAN ID, as each leave does (Sashiko, Medium, on v4 1/4)
- patch 2: keeps the end of the loop after the first port, passes the
  error on, and unoffloads a LAG only for a port that joined the
  bridge; new subject; the loop over all ports moves to the ocelot
  series (Sashiko, High and Medium, on v4 2/4)
- patch 4: names the dpaa2-switch LAG leave window (Sashiko, Low, on
  v4 4/4)
- not taken: Sashiko's Medium point on v4 4/4, to keep the hwdom while
  the driver still marks frames; as on v3, the window lasts for one
  RTNL operation; patch 4 now also names the rejoin interval of
  dsa_port_change_conduit()
- base unchanged (net/main 8a1263432522); the series also applies to
  the current net/main, 035e85510185
v4: https://lore.kernel.org/netdev/20261210010815.1596371-1-koralilgun@gmail.com/

v4:
- patch 1: names the count patch by its content, because patch 2 is new
- new patch 2: ocelot passes the error of a LAG bridge join on, and
  joins each port of the LAG (Sashiko, Medium, on v3 2/3)
- patch 3: names rocker and ocelot, and states the read of the other
  callers (Sashiko, Medium, on v3 2/3)
- patch 4: names ocelot and dpaa2-switch; corrects the receive side of
  the LAG leave window for bonding (Sashiko, on v3 3/3); says why a
  src_hwdom of 0 is not taken as "not forwarded in hardware"
- not named in patch 4: lan966x (Sashiko, Low, on v3 3/3), because its
  unoffload does not reach the LAG; separate fix
- rebased on net/main 8a1263432522
v3: https://lore.kernel.org/netdev/20261205024943.3657727-1-koralilgun@gmail.com/

v3:
- new patch 1: rocker fails the bridge join when the offload fails,
  undoes its join state, and ignores an STP state while the port is not
  bridged (Sashiko, Medium, on v2 1/2)
- patch 2: the rocker paragraph names patch 1
- not taken: Sashiko's Low point on v2 2/2, not to match a src_hwdom of
  0 in nbp_switchdev_allowed_egress(). adin1110, icssm, qtnfmac and
  icssg mark frames from ports without a hwdom, and the match of hwdom 0
  stops their duplicates.
- new test: the rocker join with the knob
- rebased on net/main e9d78fc6741a
v2: https://lore.kernel.org/netdev/20261203002451.517879-1-koralilgun@gmail.com/

v2:
- new patch 1: count an offload only after its hwdom is set
- patch 2: describe the receive side of the LAG leave window and the
  window in dsa_port_change_conduit(); read the hwdom once with
  READ_ONCE() in nbp_switchdev_frame_mark() and
  nbp_switchdev_allowed_egress(); name the mlxsw cases; add the tests
  of the self match and of frames through the bridge
- rebased on net/main c1c39137dcc3
v1: https://lore.kernel.org/netdev/20261124011639.990261-1-koralilgun@gmail.com/

Koral Ilgun (4):
  rocker: fail the bridge join when the offload fails
  net: mscc: ocelot: fix the offload count of a bridged LAG
  net: bridge: switchdev: count an offload only after its hwdom is set
  net: bridge: switchdev: clear the hwdom of a port that stops the
    offload

 drivers/net/ethernet/mscc/ocelot_net.c     |  7 ++-
 drivers/net/ethernet/rocker/rocker_main.c  |  8 ++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++-
 net/bridge/br_switchdev.c                  | 70 +++++++++++++++-------
 4 files changed, 83 insertions(+), 26 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.43.0

