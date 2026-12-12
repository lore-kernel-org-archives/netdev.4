Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037318;
	b=AHlpV5E0LOxQxpon9Cvq518FLWVX3q+kdIZYruhQFfgnE3X84gJlHHzL39gErKH6BRc5
	 MkEkm28XRZXLh1clq2dFJdsufsvpmAUgTzkwYHVWQrb28puWb+GDjpoWH0ndTQ7GDtDod
	 E4VtBhdOWIywSOUJGpy8C/BdmvS23HqzvpvB1zT2mZ6bY7bu+1rSUl/3zEfWee2DACfkx
	 bIXteTUfGrCM/lPDByAN9SOwA0n/pQq1iZ3RUVgBteW78w7qBGir3TQL7j6vVCVicI5yV
	 +zXYRRUtj1bCAZHj+IhzNfxsLXDls7R1IlrHrcbHZKOnOn2Ioa3HL2DPHvf8KevPtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
	b=zqD4Vei4I3IXcvPqlJlK3waEaJ+H8g2VFYv11GTXx/wuxRGwQRvR/pABJxu9UTZkfjQB
	 MOJ0mf+gTUhrfCPZbZa/L9wDemVvWwdZxJDn1lCE9Un9IunfO/P1wL2EuacmWi9rEYAua
	 SKlPMCyAgk6x+w027kbq0tVbzplmdhk/Q0YH3ZUQw4Rzt8Y66ThThmZUTMaSnRBXCRqDD
	 epWhSousR12aLiJKQdn/0huV4YPL9WRau8tjNKgwJOGylnyvnHPuaeXN5bb/svhDivoFh
	 VL7yH3+tIWIYBHq0q1R68oD+clVvoTQcubEX9OAHgTtYl2SMW6LneWAw9JK8MXlql5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uj3gNcon;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A59606A33A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A59606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uj3gNcon
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c336eab8so1214807eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037317; x=1797642117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
        b=uj3gNconqs/6zPIJAcJoKmrZ9D3UXh/meDBhG0sOaheH7f8Arh8fjsQp0yWf6vKRmR
         p7gY4TbkJ+GGmBZ0/0M+6i6/y+9zK8DQ+NYp7/R55E+GG3wtAzbO9hMhehV7GLM59vHY
         FJ+dixs5ZzijRTzJ1GoxQakUoAnozgcLkU5a9GcFxms2KCyW/6Kk0E2OzSiegdUXq8nu
         jm6udHwxpoxATw+Rn2GLcm9an4U9MJtGLzB4vzCZAlgec42iCyTTaB65v+ePjMWqOzTz
         HrvMamF6yOYTjm5zFLxxbfXNvNdvp+MjwSPE1Gb4StIdUBtVlJPi3R10ZQsLUS7K37CJ
         2DOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037317; x=1797642117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
        b=BZ2RuWzxpf8fUtzQzklrTPDZX5859loJFP1o0mp3iLErD5L/nPLegSB2L4wR1YujrI
         MA215Rmeg1Gn2keh8gXNIeSyXV7OtIt2Ttp16HF35VWQvNQFfk8sq+OZKzoJQFExA7f6
         pIAGv/Ura6bnX6fJwUlh5CS9uebUIn0H3s3zCP/QQlYmC8vNS41uVQngD0iA8F/Dx8To
         GV/vliFAvZfl1Y6NLBRvSFsFqyKa9VzMMXaEzjWJKM7L8TKBukTAimdNT9W7l6s2Cmvp
         FLCsHP7jrVJmzPrYba5nsKSvwhapTw4Aw34LYN6I/tHjKA/3pv2j14jCFlG4V4Mx0LQi
         QGyQ==
X-Forwarded-Encrypted: i=1; AL+hErEOLQN60wE69TvIb4bhsiglAt280+dexxvUN0WPOtaZG2Ub1hdcsEH5U4wUMYT+JwwyBCeQ3QQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WQ8S13rRMtVA3oS+geub8+vydZqnCri6Ug/UgbVdVPTHaSO+i
	FSAmcXPnbY5oDaPdZYCBC6U4e7LpyuwQgKGFoGiogfbVzgxAErSyzeQY
X-Gm-Gg: AZFdTZcuFQZ6akS7MDtpp1dpe2BLOgCgV0brOuLBwkeOg6HaeQ52XBrmllimJnywIyD
	z8Q5zo4YlH/BB/w9hqc5/3XtM8sUjrBh03CU0QewatJowcJPHdd40e7qY0c6+4+rfax1yun8aZJ
	91KzryUB2Sa7nMJIKbDaMIHpPHln06+fHTufP278BjFBgLThpUbSe3gmJFug0+L9ndZ9dWJ9BCs
	80LtUvI2ArLhB/cl0mCZyRTn4fDGVSOBaKWov0WO8oJZ+F4NysRjV9mmFGxBG2HEagWdFROa+RO
	TgTXHaCqxGctSxXqgAyT18/RQwWc+EJ54Vnlch8zf4Tk1twU4MKdGkeuUS/3QJdqkW7UKnE6t7p
	FO57lD6VyfBNriE1VJu18f1bW7xeVy7IDoOVU7aP1DGaH+lvSxz8Fu3pSNJrPfJ0WW/LmyDV4Bb
	e0y3uYJiBJdOkMZQM/+G3RDD7OX/a1QvCHmHDmfdnY4bdf6DLycQdvoITYwO0eRr0pya1n3P1z8
	Ncl2a+sBUKDfUXWnTVj9oZ6O0kxDG6bncjomaCsL28mdojiospoGH2dWSSZHK5yk47feoKDDoOb
	5CJy0o7jZ3cGlR4iaw15EUhM6uDcDNB5m8lgleFwRCARCkmAbHVSiPIAEDb7f0LlbxjFklfvTA3
	66tElT884oLdvzMCwFS860wY=
X-Received: by 2002:a05:7301:674b:b0:387:174a:3905 with SMTP id 5a478bee46e88-389f4879062mr706489eec.9.1797037317159;
        Fri, 11 Dec 2026 17:01:57 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:56 -0800 (PST)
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
Subject: [PATCH net v5 3/4] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Fri, 11 Dec 2026 17:01:41 -0800
Message-ID: <20261212010142.3570196-4-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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

nbp_switchdev_add() sets offload_count to 1 before it calls
nbp_switchdev_hwdom_set(), and keeps the count when that call fails
with -EBUSY. br_switchdev_port_offload() then returns the error
without nbp_switchdev_del(), so the port keeps a count for an offload
that did not happen. A later offload from the same switch takes the
offload_count branch, increments the count and returns 0, and the port
never gets a hwdom. An offload from another switch is refused.

On the current tree, only a port that br_add_if() is about to add can
get -EBUSY. br_add_if() frees that port when the driver passes the error
on. Two drivers did not. rocker only logged the error and kept its port
in the bridge. ocelot_netdevice_lag_changeupper() converted the error of
a LAG join a second time, so __netdev_upper_dev_link() read it as 0 and
kept the LAG in the bridge. In both cases the bridge kept a count of 1,
so the first unoffload was balanced: at the bridge leave for rocker, and
at the first leave of a port from the LAG for ocelot. With this patch
alone, that unoffload hits the WARN_ON() in nbp_switchdev_del(). The
rocker and ocelot patches before this one make the join fail, so the
port does not stay in the bridge. For a port that br_add_if() adds, each
other caller of switchdev_bridge_port_offload() passes the error on, or
names a device that is not a bridge port, so that the bridge ignores the
call: prestera does that for a LAG, and icssg for each port. Where DSA
drops an error, in dsa_port_change_conduit() and for -EOPNOTSUPP in
dsa_user_changeupper(), it does not unoffload later.

A port that is already in the port list matches itself in
nbp_switchdev_hwdom_set(). The next patch makes that function skip a
port without a hwdom. Then a port that stays in the bridge can get
-EBUSY when all hwdoms are busy: a LAG that is already a bridge port
when its first switch port joins, or a VXLAN bridge port that
mlxsw_sp_bridge_vxlan_join() offloads.

Set offload_count only after nbp_switchdev_hwdom_set() succeeds.
nbp_switchdev_hwdom_set() compares the ppid, so the ppid is still set
before the call. The ppid stays set after the error. The next offload
overwrites it, and with the next patch nbp_switchdev_hwdom_set() skips
a port without a hwdom, so nothing reads it.

An AI coding agent found the fault in a read of the source while it
prepared the next patch. The Sashiko AI review of v1 then found that the
first version of that patch on the list makes the fault reachable for a
port that stays in the bridge, and the Sashiko AI review of v3 found the
ocelot case. The refusal of a second switch, the mlxsw case and the
check of the other callers come from a read of the source.

Tested in a VM on dsa_loop with two local changes that do not go
upstream: empty port_lag_join and port_lag_leave ops in dsa_loop, and a
knob that makes nbp_switchdev_hwdom_set() return -EBUSY as if all
hwdoms were busy. With the knob on, lan1 joins a bond that is already a
bridge port, twice:

  ip link add br0 type bridge
  ip link add bond1 type bond mode balance-xor
  ip link set bond1 master br0
  ip link set lan1 down
  ip link set lan1 master bond1

With the next patch alone, the first join fails with EBUSY and the bond
keeps offload_count 1. The second join succeeds with hwdom 0, and the
bond keeps hwdom 0 after the knob is off. With this patch below the
next one, both joins fail with EBUSY and the count stays 0; with the
knob off, the bond gets hwdom 1. A local trace printed the count and
the hwdom. On the current tree, with or without this patch, the self
match gives the bond hwdom 0 and the knob changes nothing.

In the same VM, with the knob on, a port of a QEMU rocker device joins
a bridge and then leaves it. With this patch alone, the join succeeds,
rocker logs the error, and the leave hits the WARN_ON() in
nbp_switchdev_del(). With the rocker patch below this one, the join
fails with EBUSY and the leave gives no WARN.

No kernel selftest ran.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 net/bridge/br_switchdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 10f3aea6a1f8..8de12d56452d 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -280,12 +280,13 @@ static int nbp_switchdev_add(struct net_bridge_port *p,
 	}
 
 	p->ppid = ppid;
-	p->offload_count = 1;
 
 	err = nbp_switchdev_hwdom_set(p);
 	if (err)
 		return err;
 
+	p->offload_count = 1;
+
 	if (tx_fwd_offload) {
 		set_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
 		static_branch_inc(&br_switchdev_tx_fwd_offload);
-- 
2.43.0

