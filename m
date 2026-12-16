Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464240;
	b=dI0wayhY8hsF0DAaQ3aWgvEAJsrZiPlowSi3uU7TumfuVjvbzDSETMfJY67LKXU6jliy
	 mozcZVM7e7X1kPSYF4PxPHmIzH0QplVd7sekqanftUfjYXSH3jrveERuDXIq2aDdOkXh0
	 4BNcy/85r31Vqn0YdtBOYDdNm4rQjkRPvVO1plUmezNOMFgr757n6HwskMfraGbvHiDW2
	 EM7fOgkMI5rPKbbeHkUOYue71enm6cWZL3c4WEqmJANDuW85KfhrVEbGgIE4YLk+Xriqv
	 i1nq7QKnnquNyvjwfgLOPb5/Jbk1HTG2EOlDNeORrzvQHY26rzc+VfBLWfzmNgF5trA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464240;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CapQr4UzS/4VyNaflMV9xZ4flzwpMrrTepEmaMb9pcY=;
	b=oUJLk/o0h3pSsMcXpV6vYEmWbGfIAjWtZFHQqy0pkb0OWnmWsvCsAUldCqpHyHiU0PKv
	 htR1Hme4hnmGH/2TBQiMhirqKNUUbfLFCkAsKl6WHN9wj+13IHdh+YXcjDZ5sCEOJUteU
	 6GtCGeFGaArwjllIukZXqeVyr7s6u+2aM/ulpmpnG7MNL1oBCBVjc9Y+lQFSZJSfCzLX6
	 9ydIsehF1J5khe0fddyEbAX834AuvgFWYdTOE5brRRUcX2GIhlQBsVbIL7vWrcet/b631
	 0PNI8ZgL1DuP+9+nusqK6qwWbbk9YfDnHP42tGCkcbF4iS+0eBQHsHXt7Fjw3iQoGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3scSYK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01167606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3scSYK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EC91F00936;
	Wed, 16 Dec 2026 23:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464239;
	bh=CapQr4UzS/4VyNaflMV9xZ4flzwpMrrTepEmaMb9pcY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f3scSYK553fm/o2CIstbx4fpoFwasxTPCnM6FdJri28cEqhNQW/Jq3TMJoKm4VyXW
	 /CYrSsZWoRRER2oiy4cuPyOIg/ZWwwJxDuxfWlPytt5nRAbfjE0YJJ5BYRTZnIlDM9
	 Wyj+7QBOHmQZN7tIVKQRBpAKIMvMiua/8UHYaBLFRKTXATu4bg1fWy9uG3PQZNH+Vz
	 SWw7KOPX5AoWJxZ9GUpiQVpTZyAWBi4A7zByi9Evt+4qQ7BJcp+L8f2hhaTP5aZuI1
	 o6c2mud6A/doZ/GQaPEnRS1bg29nvTYKhQcRapvAD7Ed15bEXl70W+1MeTlHWQrUXc
	 YgCnUZGhwF1jA==
Subject: Re: [PATCH net-next 2/2] net: phy: vitesse: don't disable polarity
 correction in forced mdi mode
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, paweldembicki@gmail.com
Date: Wed, 16 Dec 2026 23:37:18 +0000
Message-ID: <179746423858.3147.11744084016094360899@kernel.org>
In-Reply-To: <20261214-phy-mscc-mdix-v1-2-244db579f20c@solid-run.com>
References: <20261214-phy-mscc-mdix-v1-2-244db579f20c@solid-run.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit fixes a bug from cf740e3cc761 ("net: phy: vitesse:
  implement MDI-X configuration in vsc73xx", Aug 2024) but has no Fixes:…

--

net: phy: vitesse: don't disable polarity correction in forced mdi mode

This commit removes MII_VSC73XX_PBC_POL_INV_DIS from vsc73xx_mdix_set().
After the change, selecting forced MDI mode no longer disables in-pair
polarity correction on the VSC73xx PHYs.

> Polarity correction and MDI-X are distinct features. MDI-X swaps pairs
> to correct for straight or crossover ethernet cables. Polarity
> correction swaps the polarity within a pair, which is permitted for
> 1000BASE-T.
>
> Drop the polarity correction bit from vsc73xx_mdix_set so that it is
> unaffected by the MDI-X setting.
>
> This change was only compile-tested.
>
> Assisted-by: LLM
> Signed-off-by: Josua Mayer <josua@solid-run.com>

[Severity: Low]
Should this patch carry a Fixes: tag?

The POL_INV_DIS handling in vsc73xx_mdix_set() was added by commit
cf740e3cc761 ("net: phy: vitesse: implement MDI-X configuration in
vsc73xx"):

drivers/net/phy/vitesse.c:vsc73xx_mdix_set() {
    ...
	case ETH_TP_MDI:
		val |= MII_VSC73XX_PBC_FOR_SPD_AUTO_MDIX_DIS |
		       MII_VSC73XX_PBC_PAIR_SWAP_DIS |
		       MII_VSC73XX_PBC_POL_INV_DIS;
    ...
}

vsc73xx_config_aneg() calls vsc73xx_mdix_set(phydev, phydev->mdix_ctrl).
On kernels that carry cf740e3cc761, running "ethtool -s <port> mdix off"
on a VSC7385/7388/7395/7398 PHY therefore turns off in-pair polarity
correction. A 10BASE-T or 1000BASE-T link with an inverted pair would then
fail to come up.

Could the commit message also describe what users see? The sibling patch
"net: phy: mscc: don't disable polarity correction in forced mdi modes"
puts it this way:

  This breaks the link in forced MDI or MDI-X mode when the link partner
  has inverted polarity within a pair.

Without a tag or an impact statement, this patch reads more like a cleanup
than a fix for a link failure, and it may not get backported to stable.
Perhaps something like:

  Fixes: cf740e3cc761 ("net: phy: vitesse: implement MDI-X configuration in vsc73xx")

along with one sentence about the forced MDI link failure. The mscc patch
doesn't have a Fixes: tag either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-phy-mscc-mdix-v1-0-244db579f20c%40solid-run.com
