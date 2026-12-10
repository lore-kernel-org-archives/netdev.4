Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864914;
	b=ENgN+0J0TpFb/I7hKH4mbO9vx/VRpdj3DAVnlOGG3yWhCbNT3OveYd8tBuBmr3rjo8WY
	 5mfSyL6z9aUs1QDgBXm7YGJEMWnLvzdZlh59YdWlqPZzdUGp/mfh79y4E6D2CD4K4UHOu
	 K9Z83zBK0FW9MrrEVNGH/iHqVLf9jo/vATFAqk7tcLuaAaRfFv9yFi3yjSiNuKAZfY99t
	 AQw1Z7dQz+TZY+HANrPyfB4EZxtfP5NfiCgZqP+3U5rtfmW3dbxeYqtvPPF2EG+zczX8V
	 NAbMMBnkG+0Xk2B2O/hoyYHV6dtfM6MNhjMdV0P0uGiS6J8rqfGdA+g7k5YkATUmBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
	b=5a0j4+rrXjWrl8KW/2l0HEAIlAh3cjf0AkdbHmTM/QEJhnLLHZidIUs7gv+CR3VJDiy0
	 +qzBCsjf1HEjQnAshgfe+dnBvbOrPrXddqXWu0oP35kzOcOMnc2C7jR7xP9bbo+O31FDM
	 q0c66r4QuQTiIetUyIRxBk3QJFzS13k2L5LoUFpzPrcvlNhfn4ngWcy6POv/tbxPfTOg5
	 BVX+Ot6L7HxQ+XPJNnD/LKHS+pgR1RBzkhRr4ZHxsxtsDUcnlMWEuFGkAfrE/UVcxfUoY
	 fdQ7dlhquOS4ay4kPCBAP6aZnlJyd/QQFfLyENh4TvBAoZ5lMxaoBb/KYGtB90a9rzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIIKge8u;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3444E606A689
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3444E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIIKge8u
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so2524108eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864912; x=1797469712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
        b=HIIKge8u8Il5S1d4LfCypmYqlHtsUIrt9TbzIAABmTYml6b23lPXWffTn4gWmrv8zy
         UdnOXYOppz0G/YIwL03jOi2u3z9ny3OzzlQdTz1tRYmjQqHR6wPXdMrNxXPMOalFFDpM
         GBnOX31iVdNknPSuaKpKTlWAlMLnKbmQKZqZvnjYvBNLGhu1q3ntqPpfN+gTlpo0rdnd
         8JFR0l32thmZf1hxqyXewRI+G64ID6OuKqV2qirgyYptwTJ2YeK0Z9OZbaeMSnAWmHdI
         pPpf4Ux+FQuXUEmalQ0xb/wGCG1400jQfFBBNt01ehh3aaZ/CyWKDFURlsXr31/+ybsC
         kb4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864912; x=1797469712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxrBmrVkDI7mjN4vVThpxxvRPvOKTHNzOifr2Lz1cAs=;
        b=ydzm2sMkXATGKDUDxA/4VMvV864S91zMIKCJsOQLRUIWsSCcAaOP9DXIMdlWsuM/cu
         FQkFisWe5QLK7zgqB4x9fXg2BRXPlo5GHt5m/K8CSGbgV2Wr30s0+7j7EdMcEVB7ozAW
         bfQB9JnlwizSEMhdSVecoaPN39QSVxEAVCwuYwVj1aqxluXUy4g61S6iOugSEiY5xqtf
         9Cwh7Qj0IvafmEXjyLYf6dVB/msu9mKQC8fKzOCwSBstomng0g2nIX/gxzBhJZXTjH2O
         ZubozWewOWGQpbBfSBvbDYPmZjRnzwweb26joi5OHIC9L1Sk4VmvieniQjFupBW22aiW
         PHHQ==
X-Forwarded-Encrypted: i=1; AL+hErEa2yHhrIU407GvUs+huDYs7KfioKJAV1Ve7oeSFtwy4b2LFY1dxyNw41SUVMTZqS6w0eicW6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgzugDPCyEXfcYVsN/lZeDjEsoe5ZyWeoPi3kxeoma2OZ+ZvaR
	9l30z5sRuXyDJdQqJ3i2In2FBYLWz5ysG413rXHwkvPBGzol/TvtSDy4
X-Gm-Gg: AZFdTZfas72ahy1AhJFkHOZ6B9b7xXwxPHLB75B/3oyXfjtq+j9hXvElK3Zh7sRp5Qq
	nKENx4SaCwGE1qUiJAf62rhCsJNRMW6lIk//hrQhxWv5uXiPfvJS54HaxkmxxSQKKle6rUOHE9Q
	6zYWPMgbz+XevS2npQXjFdvyzqH93/pXrjUGwfA7Xwlf4JYxAmolwKHrzQDOJ0X1+4gAiF4w6lN
	rMFVVDVsUjZMZbJQMTcd1o/7FxQMHgm0v1rwRkH7GTUOyavr/czEhC4y+WYxgqwVPhPJyTfCbqM
	ezLxMKsCHdCIJXDcN+fQfBJogwEv26P+O7xmpVvtIt8BxZrYb+rfDFI1eiw7opGhkx5Rd6sBIk0
	Fit4fF1u5r+v4pUVG/x4EmiwwUn2pfLeLMUqUAuaDe45NjuJmHhSNxhIOZlY2drV0YH9+yJ8k0p
	zn64eQ79qbLpbYgUM15UAVH4P60fOqt1LFN3MJ9KZzY3fi335mXVjtvsLsPd5GzOtl7irbsMYvE
	9MykfkpN8vVDW4kqQwDTXkV6KVEbmNBYsEsKFywMElmq7ACQ9QF+VG7Mgvgiq37oGNy1QFIO8Rf
	JyPmeE+lhR+C6ZUTcAEZSbaO0LFDsClCNEprofvs5AtdjlIp6ZbDKVD1e8RpzNcrI9/NHvvPHwJ
	IiOmcXjQ5hQ6bnR6MhyAlMvU=
X-Received: by 2002:a05:7300:2d07:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389c27ae70amr4040828eec.25.1796864912110;
        Wed, 09 Dec 2026 17:08:32 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:31 -0800 (PST)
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
Subject: [PATCH net v4 3/4] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Wed,  9 Dec 2026 17:08:14 -0800
Message-ID: <20261210010815.1596371-4-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210010815.1596371-1-koralilgun@gmail.com>
References: <20261210010815.1596371-1-koralilgun@gmail.com>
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

