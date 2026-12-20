Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727358;
	b=nlD4G4pLOj/3o0BQoMJXuHECNR7TZeT55XHHL5ROPINVSfCN1XXyTTaWqsVa+O/ZXjU8
	 /BKQ6xapgK/TxAgEJXbNOb+iwZ5GXObyBY1GxkzUbzYwRw3VSVjee+MixZ9wubsPwdUGI
	 tz8IgVcvi4hdqjrs8I3Tnl5Q0QAHxqmkyLp835mw4JRqmYLvzDvfcC9owpeeStKIvCI0E
	 x9wqBYdKU6YsN1/nFbxOsNwKurln3FbR3gGMDJmU6/5FlIBEviYTGazR+1rRlEzVpQeuz
	 n53SHduVz9CUyqqF2Bs+YSudUZYKngSTlPVEIe1DkYMhAF2HYJGZmez02XwFszFg4ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727358;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0pWzqoGe7l1hs6MhcPWUUIAmy2mcyujDDF7BLoVlMZ0=;
	b=01qc2n9gFA0vmo4jo7kKnokzk1RXAhQqqXZ4yigLYl4Lp5f/kVtYYSZpJ8TXjbhQ5lov
	 /1LeqFtnpI0jLerhg4J3VhJaB0I86+UzPYY4I4bpvyRzurXq4RcaDp4hb/LE4vDqqYtiF
	 cjDbdjAEOSlXgwKG+iUvHqXIbF00jlwdWX5SYtNfK63safnspa9k6WqLVMlRoEQxNxVJg
	 gf+K7GTQrW6X0VX3rRI71m9fnQlBTxqHxr7xk3QhvzRADCR0hm+ZOMQ7KizdgiwtpPA/Q
	 Fbecr8bz1H1YGnocQGMUkSO9KP91PFgJCpNuGhS46An+ZVFBomz2/R0v3J5HmnaUICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYLkiv1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8C0606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYLkiv1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FA11F000DA;
	Sun, 20 Dec 2026 00:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727357;
	bh=0pWzqoGe7l1hs6MhcPWUUIAmy2mcyujDDF7BLoVlMZ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HYLkiv1L8rUxLJo6PN5R5KCn+V1Sp6LT2FxMO+5rRpvT5+ZqCX6xjP19zkBa0UiHr
	 2ZBzdG2DyA7j1vZdtCcJiFroSA9qro52v6XrAMx9Cx0KbsWZqBqv39yhrXt98Yl/f6
	 yCg4SVUdVQoxAc6aq6d5s38i6r2AlYErJhIMN2udgnm/XYjC9OeKSqRPJPrepWapJa
	 Im8Mq5SwcZ2RFpuP82PeurLTND1Ue59D9J3YP3V8lHd0xZVwlLJrJFPnYPYX0FOWp0
	 FhIDbLYS1xn1YCVp2tw1BEYOtr5c/TOp+tzZsuSdp7kGLNIPET5iBAJmf4pyU3Bovw
	 RRpkI2ZXOSXzQ==
Subject:
 Re: [PATCH net-next V6] net: dsa: b53: prefer CPU port 8 when available
From: netdev-bot+sashiko@kernel.org
To: zajec5@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew@lunn.ch, olteanv@gmail.com,
 florian.fainelli@broadcom.com, jonas.gorski@gmail.com, netdev@vger.kernel.org,
 rosenp@gmail.com, rafal@milecki.pl
Date: Sun, 20 Dec 2026 00:42:36 +0000
Message-ID: <179772735681.3147.7453754547022427255@kernel.org>
In-Reply-To: <20261216125615.11734-1-zajec5@gmail.com>
References: <20261216125615.11734-1-zajec5@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes b53_preferred_default_local_cpu_port()
  (drivers/net/dsa/b53/b53_common.c:761) return port 8 whenever port 8…

--

net: dsa: b53: prefer CPU port 8 when available

This adds a .preferred_default_local_cpu_port callback to the b53 driver.
The callback returns port 8 (IMP0) whenever port 8 is configured as a CPU
port, except on BCM5325/BCM5365. DSA then uses port 8 as the default CPU
port instead of the lowest-numbered one.

> This change may affect devices with multiple Ethernet interfaces &
> multiple CPU ports enabled (like some Northstars). In general, network
> setup refers to non-CPU switch ports (e.g. "wan", "lan1", "lan2").
> Setup may need adjusting if it refers CPU-connected Ethernet interface
> directly (e.g. switching from eth1 to eth0 may be needed).

[Severity: Medium]
Is this description of the impact complete?

b53_preferred_default_local_cpu_port() now returns port 8, so
dsa_tree_setup_cpu_ports() in net/dsa/dsa.c skips every other local CPU
port:

    preferred_cpu_dp = dsa_switch_preferred_default_local_cpu_port(cpu_dp->ds);
    if (preferred_cpu_dp && preferred_cpu_dp != cpu_dp)
        continue;

On any board whose DT keeps both port 5 and port 8 enabled, all user ports
then move to the port 8 conduit.

The eth1 to eth0 example seems to match BCM53573/BCM47189, not Northstar.
bcm53573.dtsi connects port@5 to gmac1 and port@8 to gmac0, and
bcm47189-tenda-ac9.dts keeps both ports enabled.

On the affected Northstar boards the move looks like gmac0 to gmac2.
bcm-ns.dtsi connects port@5 to gmac0, port@7 to gmac1 and port@8 to gmac2.
bcm47094-asus-rt-ac3100.dtsi, which the RT-AC3100 and RT-AC88U boards
include, labels all three ports "cpu".

The message also leaves out that user port MAC addresses can change.
dsa_user_create() in net/dsa/user.c does:

    if (!is_zero_ether_addr(port->mac))
        eth_hw_addr_set(user_dev, port->mac);
    else
        eth_hw_addr_inherit(user_dev, conduit);

On RT-AC3100, gmac0, gmac1 and gmac2 get &et0macaddr 0, 1 and 2. Only the
wan port has its own MAC, so lan1-lan4 would change from the gmac0 MAC to
the gmac2 MAC.

On Tenda AC9, wan and lan1-lan4 have no DT MAC. They would change from the
gmac1 MAC to the gmac0 MAC.

Could the commit message list the affected SoCs, including BCM53573? It
could also give the actual conduit changes and mention that user port MAC
addresses change, since DHCP reservations or MAC-based firewall rules may
depend on them.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216125615.11734-1-zajec5%40gmail.com
