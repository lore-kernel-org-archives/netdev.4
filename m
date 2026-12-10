Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932060;
	b=H9qeTdhJDdOVnvVqI3r1G6+uqKkBD+Xnf3rsJlmV3jWc116FrGq6ghK1bjLw//RKIUu8
	 AYv9O1P3yBwgCa6fvCsTye/WakOsofFi0AKIRDyo6xFjGO0BOhC/qYeP973WaAB9m7hAl
	 OjCKabdbfZL71yvO7XXRJcg1JuDZ1IbyO1e4E/ywev/NGurshtUF9gtbWc2HnFtB3uGoB
	 wF5XylQn521vEd1xEP8yobd4v4j62C/mZIqSlKcRz1lDY9v1n3r0mchBJrUZ0ugt2wn/l
	 hHrlVPYdRniWkfH6YAmUZwS+Ht9BbEibR0Tj+qN9m87KG++J+3R9AUqibsU+SF+b7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932060;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aE9jM/DslEa8rHj5WLqaaQlr6evuEtkwRENG2eb0dyg=;
	b=ioIV+X3YmsB/NV7ljw+T5GfmeS44oSMLZtUn9eVJ5t8rtn0Er4BQ6SdtTe4/Za80VNXy
	 zZDv+47i8xXHc/Y+KV3H4zcGEpybcQ7gp14idver39hLZ0psZVzypT843gZo3VqjpHtia
	 tcXrpr2/6A166K1eB8uoofSVyz/iZzB1tVQsyiDxOtglRAAT+00tnlspl3qMfMhfkh8dN
	 UK0MPa7McqvCU9BauAeH9HfflVW6gu5nrzxezB1BU0ZMOUBhuOfPFVmh52QiGORnWF/8n
	 KCpf0N8aS/+Rc3pcjmIRbj30pePO3GWayaMy87J8tixomBArpZZvl7ClE5FZqAmDqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2UUGaPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB166606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2UUGaPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB631F0092B;
	Thu, 10 Dec 2026 19:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932060;
	bh=aE9jM/DslEa8rHj5WLqaaQlr6evuEtkwRENG2eb0dyg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i2UUGaPL6/BP2Sw95ci6ys1J9CGUa1aDSw9XceCuKkG/1CphMxzCHyVTScd1royP2
	 kfOaN4WNWVbcQlhgqOFES1T9NekRHjTNp1vYrMIVS76NvEGf8EsjLiBKqUTHI3mLNP
	 H7fSJ18LDmy7AZKb7ooDj3suizsktzTkD1Wftm7m1ET7LHyVdW9+ObbqW03UoKAw/T
	 ALvk2QKDD6wyZLhPKV/CzHIvCENkUuI65YXAjEVtDfoaMNf4MgjxHON68uV++5iU9k
	 X4WcIzy2M0uctykHQdZ3FPVZJVy0Epmu9dzrc89saC+lUeV9LIBSV0PUwBI32brrEp
	 cqedeClTyk9vw==
Subject: Re: [PATCH net-next v3 3/5] net: phy: broadcom: Wire-up cable tests
 for BCM54210E
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
Date: Thu, 10 Dec 2026 19:47:39 +0000
Message-ID: <179693205922.3148.688974681305083381@kernel.org>
In-Reply-To: <20261207194640.1454021-4-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-4-florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If the cable test fails to start on BCM54210E, the PHY is left
  with no advertised link modes.
- [Medium] In bcm54xx_cable_test_start() (drivers/net/phy/broadcom.c),
  the `if (val < 0) return val;` check after `val =…

--

net: phy: broadcom: Wire-up cable tests for BCM54210E

This commit enables cable diagnostics on the BCM54210E. Auto power-down
is turned off while the test runs, and both auto power-down and the
forced master mode are restored when the test finishes or fails to
start.

> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index 9085b72e322f4..586b1e51ccd11 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c

[ ... ]

> @@ -1469,6 +1477,49 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
>  				  BCM54XX_MII_BUF_CNTL0_AUTOGREEEN_EN, 0);
>  }
>  
> +static int bcm54xx_cable_test_start(struct phy_device *phydev)
> +{
> +	int val, ret;
> +
> +	/* The ECD run never finishes on a line without energy while auto
> +	 * power-down is enabled.
> +	 */
> +	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_APD);
> +	if (val < 0)
> +		return val;
> +
> +	ret = bcm_phy_write_shadow(phydev, BCM54XX_SHD_APD,
> +				   val & ~BCM54XX_SHD_APD_EN);

[Severity: Medium]
Can the val < 0 check ever be true here? bcm_phy_read_shadow() masks the
result of phy_read():

drivers/net/phy/bcm-phy-lib.c:bcm_phy_read_shadow() {
    ...
    return MII_BCM54XX_SHD_DATA(phy_read(phydev, MII_BCM54XX_SHD));
}

include/linux/brcmphy.h:
#define MII_BCM54XX_SHD_DATA(x)	((x & 0x3ff) << 0)

If the MDIO read fails, -EIO comes back as 0x3fb. The check passes and
0x3fb & ~BCM54XX_SHD_APD_EN is written into the APD shadow register.
That sets bits the hardware never reported, such as BCM_APD_SINGLELP_EN
and the wake timer bits.

The later restore through bcm54xx_adjust_rxrefclk() only toggles
BCM54XX_SHD_APD_EN. Would those extra bits then stay set until the PHY
is reset?

> +	if (ret < 0)
> +		return ret;
> +
> +	ret = bcm_phy_cable_test_start(phydev);
> +	if (ret < 0) {
> +		bcm54xx_adjust_rxrefclk(phydev);
> +		bcm54210e_apply_master_mode(phydev);
> +	}

[Severity: Medium]
Is this rollback complete? Before anything in _bcm_phy_cable_test_start()
can fail, it has already written three registers unconditionally:

drivers/net/phy/bcm-phy-lib.c:_bcm_phy_cable_test_start() {
    ...
	phy_write(phydev, MII_BMCR, BMCR_ANENABLE);
	phy_write(phydev, MII_ADVERTISE, ADVERTISE_CSMA);
	phy_write(phydev, MII_CTRL1000, 0);
    ...
	if (phy_id_compare_model(phydev->phy_id, PHY_ID_BCM54210E)) {
		ret = __bcm_phy_cable_test_init(phydev);
		if (ret < 0)
			goto out;
	}
    ...
	ret = __bcm_phy_modify_exp(phydev, BCM54XX_EXP_ECD_CTRL, mask, set);
    ...
}

If __bcm_phy_cable_test_init() or __bcm_phy_modify_exp() returns an
error, this branch only restores APD_EN and the master bits. BMCR,
ADVERTISE and the CTRL1000 advertisement bits stay in the cable test
state. bcm54210e_apply_master_mode() then ORs AS_MASTER | ENABLE_MASTER
into a CTRL1000 that advertises no gigabit modes.

On a driver start error, phy_start_cable_test() does not re-program the
PHY either:

drivers/net/phy/phy.c:phy_start_cable_test() {
    ...
	err = phydev->drv->cable_test_start(phydev);
	if (err) {
		netif_testing_off(dev);
		phy_link_up(phydev);
		goto out_free;
	}
    ...
}

The state never becomes PHY_CABLETEST, and there is no phy_init_hw() or
_phy_start_aneg(). Would the next renegotiation advertise no 10/100/1000
modes, or turn a user-forced speed/duplex into autoneg?
phydev->advertising, autoneg, speed and duplex would still describe the
old configuration.

This is also still the case later in the series. The BCM54210E reset in
bcm54xx_config_init() added by "net: phy: broadcom: Recover BCM54210E
from aborted cable tests" only runs when phydev->state == PHY_CABLETEST.
This error path never reaches that state.

> +
> +	return ret;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207194640.1454021-1-florian.fainelli%40broadcom.com
