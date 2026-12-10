Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932059;
	b=o/Iavmc69/drBVV2F1OaJJNlFFQu6jtd3do8nJn+it/OncYmP8/0F11TDuaXbXKXcBnc
	 k5yusltz17inlY42qcZTqiYRM+n7vGFClrmK+Rj236oVCIQtYxPQBE5Ht3agE334X98J7
	 zOO3afD1KEjk2yULRImBtFuwI1SefdcmBU+QX79R7Bp8aNGX3fK6PSXVzf9wdf9nOt3UK
	 cbVDvn+tFACgbbdVHcvzFYjdezPdI30MnWvMO0aI4ehuH7dPopVzyUTmlJqAe1GOtSVse
	 VcGUkn+mkk8gwVaNu3mSB+QDg7tqvFHgYosn/D4zQAHsn8v48GRGuWXMuvw/KGnle/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932059;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=636TOt2LyyyfpgxTnxYeLLEBWX1AbBfMNkdV56VnZhs=;
	b=n9JX07wCAxBWqTFH8zLSmcJ+fIo4WOJjHJGL6sn48p+1zDWWtjIDtWQxln41rgqNaJ7X
	 MMjMBqEIO4jyG5+vnbVnqyf053lTGqtfBYK1PdoTSF2QkQQGdYz+tlHxQPO44kBjbuKUY
	 wvvQEqY+TSBFavRxln3FO4iO1wke0kHlnURb2aQRY6IldrmJ5rdoGFjUT8tLcrAAKQN5C
	 ei4O7GSBD9oevCLn5ial2UWJhH+OrxqKF8/2fwxD1Z6zIEdJxHswVdc52hSoTEAutQEIF
	 eTIINMri9YrBEBVlrcgksj5Bp81K1Jq6eOsbjvIatEcY6X9To22fV+A1/WkN9DL16lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/wG4RCq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B14606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/wG4RCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675B91F00A06;
	Thu, 10 Dec 2026 19:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932059;
	bh=636TOt2LyyyfpgxTnxYeLLEBWX1AbBfMNkdV56VnZhs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d/wG4RCqIJGEnwuTdiOUNefOE3CWkTYLoni3utS8dEz4xLR9qDrTpgxRVrJy1eajG
	 ckY1ncWKrASGGzESE7KK10mOw++6ufOL2OI1jYaw0g5ojeXPGft8gv1RxXeFmisUK5
	 9aeGZq5YU7oFL5r8xARkEI1UCK63nVxNClkFogyPjr6sC5gUuXjJ3/c6g+jDagphv9
	 diMitlSMALbc4BLKrjh/G66X3PbJ2dyYjEDf80lNhZnAY4mT8NaCC+iY2KYKNK7mD9
	 Y+mYfh6rB1eKpgG/q+4ZVP7Oae/Z7SS4Cjhsuga2Vk+JOIpTYgxwP9n5C9SRmtrDgH
	 2uzJMCGOBQ3/g==
Subject: Re: [PATCH net-next v3 1/5] net: phy: broadcom: Report failed ECD
 pairs as unspecified
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
Date: Thu, 10 Dec 2026 19:47:37 +0000
Message-ID: <179693205793.3148.17752253012768052400@kernel.org>
In-Reply-To: <20261207194640.1454021-2-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-2-florian.fainelli@broadcom.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/phy/bcm-phy-lib.c,
  bcm_phy_cable_test_report_pair() now reads the per-pair ECD length…
- [Low] In bcm_phy_cable_test_report_pair() (drivers/net/phy/bcm-phy-
  lib.c), len = __bcm_phy_read_exp(...) returns a negative errno when…

--

net: phy: broadcom: Report failed ECD pairs as unspecified

This patch makes the Broadcom cable test result handler read every pair's
ECD length register. If the register holds the saturated failure marker
0x47ae, the pair is reported as unspecified and no distance is given.
Otherwise a distance is reported only for OPEN and SHORT results.

> diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
> index b64beade8dd93..94b9ef6e7f533 100644
> --- a/drivers/net/phy/bcm-phy-lib.c
> +++ b/drivers/net/phy/bcm-phy-lib.c
> @@ -722,21 +722,28 @@ static bool bcm_phy_distance_valid(int result)
>  	return false;
>  }
>  
> -static int bcm_phy_report_length(struct phy_device *phydev, int pair)
> +static void bcm_phy_cable_test_report_pair(struct phy_device *phydev,
> +					   u8 pair, int fault)
>  {
> -	int val;
> +	int code = bcm_phy_cable_test_report_trans(fault);
> +	int len;
>  
> -	val = __bcm_phy_read_exp(phydev,
> +	len = __bcm_phy_read_exp(phydev,
>  				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
> -	if (val < 0)
> -		return val;
>  
> -	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
> -		return 0;
> +	/* The failure marker takes precedence over the decoded fault type,
> +	 * which cannot be trusted when the engine failed, even if it reads
> +	 * as OK.
> +	 */
> +	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
> +		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;

[Severity: Medium]
Does this rely on the hardware rewriting every pair's length register on
every ECD run?

Before this patch, the length register was read only for pairs whose
nibble was OPEN, SAME_SHORT or CROSS_SHORT. Those are the pairs where the
engine had just measured a distance. Now it is read for every pair, and
0x47ae also overrides an OK, INVALID or BUSY nibble.

The start path doesn't seem to clear the length registers (EXP 0xc2-0xc5)
before a run. _bcm_phy_cable_test_start() only modifies ECD_CTRL:

	mask = BCM54XX_ECD_CTRL_CROSS_SHORT_DIS | BCM54XX_ECD_CTRL_UNIT_MASK;
	set = BCM54XX_ECD_CTRL_RUN | BCM54XX_ECD_CTRL_BREAK_LINK |
	      FIELD_PREP(BCM54XX_ECD_CTRL_UNIT_MASK,
			 BCM54XX_ECD_CTRL_UNIT_CM);

	ret = __bcm_phy_modify_exp(phydev, BCM54XX_EXP_ECD_CTRL, mask, set);

The BCM54210E init sequence in __bcm_phy_cable_test_init() writes
0xc7-0xcf, 0xe0-0xea, 0xcd and 0xef, but not 0xc2-0xc5. The BCM54140 RDB
path (bcm_phy_cable_test_get_status_rdb) has no init step at all.

Suppose the engine leaves a no-fault pair's length register untouched.
Could a 0x47ae left over from an earlier failed run then turn a later,
valid OK result into UNSPEC? Could that repeat on every test after it?

The commit message says the nibble "may even read as OK" next to 0x47ae.
That would also fit a stale register. Could the commit message or a
comment state that the hardware refreshes all four length registers on
each run? Alternatively, could the start path clear them?

>  
> -	ethnl_cable_test_fault_length(phydev, pair, val);
> +	ethnl_cable_test_result(phydev, pair, code);
>  
> -	return 0;
> +	if (code != ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC &&
> +	    bcm_phy_distance_valid(fault) &&
> +	    len >= 0 && len != BCM54XX_ECD_LENGTH_RESULTS_INVALID)
> +		ethnl_cable_test_fault_length(phydev, pair, len);
>  }

[Severity: Low]
What happens when the __bcm_phy_read_exp() of the length register fails
in bcm_phy_cable_test_report_pair()?

The function returns a negative errno if the MDIO write or read fails.
That never equals BCM54XX_ECD_LENGTH_RESULTS_FAILED, so the code decoded
from the nibble (for example OK) still goes to ethnl_cable_test_result().
The len >= 0 check only suppresses the distance.

The helper now returns void, so the I/O error is also dropped, and
_bcm_phy_cable_test_get_status() reports success and completion:

	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_D, pair_d);

	ret = 0;
	*finished = true;

The ECD_CTRL and FAULT_TYPE reads earlier in the same function do
propagate their errors via goto out.

The patch's premise is that the nibble can't be trusted until the length
register has been checked. Given that, should a negative len also be
reported as UNSPEC, or should the error be propagated?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207194640.1454021-1-florian.fainelli%40broadcom.com
