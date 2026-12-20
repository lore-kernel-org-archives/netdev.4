Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727541;
	b=qcnRQhDZus4sZKu+S51//yI++EiqrXr8SbOGVxwpxgF/SdN0Gez7VMJ77gOL+TXnIP18
	 deuS1V5rinLk/3Use9FyhsGOkRv/qztMWvm8xLIBOhNXZXW3Vys0o74VrxmesF5s7QgSJ
	 EllsXSVii6kstQSqG/Mg4bmnfRmhN6q17yZq3qdMm0/1i6wJHey8/hYgbvakxGP4Z1vNE
	 0owUJl+Cus9VgZsoNWEw8YQ9QZY9R/v+zMoAj4dovpwI3HM2gj/RwPmliYikLg6voLwPB
	 jRn1rYdBTvXIIQIfzPkC1fhpFMCEP3ctrkJQe9hBlIcc52KGIKhE5Fgjde2hI+66IKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727541;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+3k8nKEzu/V0gz/+TZa7ofqlbDBgV/Pr6h1y0+XvLeI=;
	b=xVslu3mmrb7boYgOFP0fsPJ4l36YqlrN9b8LF2TYaNrBsXbSV/ulFewcO1tqNGA1gr4A
	 zoRXP2/5lPicPIx7hYbFtoPVMAi8wJb7OmizUTEA0umeWpkIFqaVpwiwI8kfjGNmUAsqe
	 OhnyEnrr6JF4UHp55lUSrlwhgB3BgnN0FK3HvtFH99Vx9NPzAqNW2X8F3zAoh9iPudbJE
	 FTrVl66jV8QuUSyfxcBd8omTjFFIyqhhPOezUJP5j6h74O3dmAoTbbWvFlBEQ3ISF3OJ4
	 bqpCouu2+jxLx7dcQAsWARiohyvRZQ8ng4K7MLqzfyneKiMlS2bQKN/yCJfARE3n/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkV7YN2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D0E606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkV7YN2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB191F000D9;
	Sun, 20 Dec 2026 00:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727541;
	bh=+3k8nKEzu/V0gz/+TZa7ofqlbDBgV/Pr6h1y0+XvLeI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IkV7YN2zh+6hAUmVMkGCa+syxFjvbAF4hgd/EkNiDOZDe6uJsl8Yb5A00z/LUjM7y
	 d4MCCCMww5GB+pj5mZ6EGxjFwqEt4rW4ysq91ZMScOSlaYWR/OJWKmY1sZfaE17r2c
	 MCxlSg0QsFOGqJ0wmOqxgFuNOIBYLcyIV/O1gQWFIX3G9aqKXs2/TgsN5If4o+t26U
	 edc0+XGXal4qQCUTGQclVsbuwwWP9jrnFguSlr/r7JEAR52Y/La8NZWbglP8xGLWEa
	 F0UMMrRqaJgdOkTQpYY3IwbufPAsqeXadvhbKxUhdxPQ2vbK/6VgnGegqeBAyZ4iCN
	 l+QpIQN5OI1gQ==
Subject: Re: [PATCH net-next v5 4/7] net: phy: broadcom: Wire-up cable tests
 for BCM54210E
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc, jonathan.lemon@gmail.com
Date: Sun, 20 Dec 2026 00:45:40 +0000
Message-ID: <179772754007.3147.614798873855080078@kernel.org>
In-Reply-To: <20261217173525.2300801-5-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-5-florian.fainelli@broadcom.com>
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

- [Medium] When bcm_phy_cable_test_start() fails, the undo path in
  bcm54xx_cable_test_start() (drivers/net/phy/broadcom.c) runs its steps…

--

net: phy: broadcom: Wire-up cable tests for BCM54210E

This commit enables cable diagnostics on the BCM54210E PHY. Auto power-down
is turned off while the test runs, because the ECD run never finishes on an
open cable when it is on. Once the test is done, auto power-down and the
PHY_BRCM_EN_MASTER_MODE forced master bits in MII_CTRL1000 are restored.

> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index 9085b72e322f4..195b44183ee6f 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c

[ ... ]

> @@ -1469,6 +1477,55 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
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
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = bcm_phy_cable_test_start(phydev);
> +	if (ret < 0) {
> +		/* phylib does not reprogram the PHY when cable_test_start()
> +		 * fails, undo what the cable test start may have changed:
> +		 * BMCR, MII_ADVERTISE and MII_CTRL1000, then auto power-down
> +		 * and the forced master mode.
> +		 */
> +		genphy_config_aneg(phydev);
> +		bcm54xx_adjust_rxrefclk(phydev);
> +		bcm54210e_apply_master_mode(phydev);

[Severity: Medium]
Should the restore order be reversed in this error path?

_bcm_phy_cable_test_start() in bcm-phy-lib.c clears the advertisement
registers before any step that can fail:

    phy_write(phydev, MII_BMCR, BMCR_ANENABLE);
    phy_write(phydev, MII_ADVERTISE, ADVERTISE_CSMA);
    phy_write(phydev, MII_CTRL1000, 0);

If __bcm_phy_cable_test_init() or __bcm_phy_modify_exp() then fails, the
first call here is genphy_config_aneg(). In
__genphy_config_aneg()->genphy_config_advert(), the advertisement no longer
matches what the test wrote, so it reports a change, and
genphy_check_and_restart_aneg() restarts autonegotiation.

CTL1000_AS_MASTER | CTL1000_ENABLE_MASTER are only ORed back into
MII_CTRL1000 by bcm54210e_apply_master_mode() after that restart.

phy_start_cable_test() deals with the failure like this:

    err = phydev->drv->cable_test_start(phydev);
    if (err) {
        netif_testing_off(dev);
        phy_link_up(phydev);
        goto out_free;
    }

It does not call phy_init_hw() or _phy_start_aneg(), so nothing restarts
aneg once the master bits are back.

On every other path the master bits are set before aneg restarts:
config_init before config_aneg, the get_status success path before
_phy_start_aneg() from PHY_UP, and the abort path through phy_init_hw().

On BCM53573 boards, where bgmac-bcma.c sets PHY_BRCM_EN_MASTER_MODE for the
BCM54210E, could the negotiation started here run without forced master?
Whether that happens depends on whether the PHY applies a CTRL1000 write
made shortly after an aneg restart.

This error path is still the same at the end of the series. The later
commit "net: phy: broadcom: Recover BCM54210E from aborted cable tests"
only adds a return ret.

Would it make sense to call bcm54xx_adjust_rxrefclk() and
bcm54210e_apply_master_mode() before genphy_config_aneg()?

> +	}
> +
> +	return ret;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217173525.2300801-1-florian.fainelli%40broadcom.com
