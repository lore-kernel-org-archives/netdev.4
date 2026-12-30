Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632452;
	b=TgstGumSikxEFX1mWMFsKOawuMV15HyqKAB2+dVLbfiDcXdORvRcR2MS7il6q2E+co99
	 hdGXEA+7sxmr37XUIHcUoe4OjT9JZJdmA2paUELeOTB5QgBhicA4KLL3UJTiZrs4CCpzw
	 Oeq8y1ClTNDU8ZaneAqCfSHngnrxElPaEN0Etn8js2SNdIT2V48PqVjMWY1wP7GcIiVzQ
	 UYkgyU+Kjms7nrzQreh8OCgiBnWPRUoP8Pyx/zldTxAR06hfHbTozm8HCGiQrmLzseVqw
	 Zl2I8Ke0EQr6CpeAut/eoxxcW8KZMavGZhtdCtTvNxG/nTaaioD/8YlMKnzSlHa3Gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632452;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KpuED84Ie53GwO5YZjCI/4fMx/gIXL6b4QArabxThhA=;
	b=Vgji/n8dD/A+u2ViJWwT96unaGBGjEfZiDs1zHvUOpr2eR+9dvuwLci+RP9O4Tz+Hzgh
	 dVbL4r44unrbLGvGr9UacaJfPFB1O0U8IcsdOpnsqmmOqKre8/7XH7dEEeDoS/KrFqgFP
	 FEC5ixj5l+p376FFyl/QLMEyFpWZy2FJaJgmmktVVokzQMRkV5JyjMoXSyr+NjOnpA60p
	 9rxJqot9sQiXbXjxZbSKwqwfEa62iHcQx9L7CRNq2p2a1xl/QHThLBnozQX8SX1rmPOjc
	 p6It5i8qXCNdfrUqD+rLSn2npC0C7csoxkOmvZ2lL+XxE5tUi8VL6swvDboaM+xWdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBLTyISj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4D9606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBLTyISj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5FE1F000D9;
	Wed, 30 Dec 2026 12:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632451;
	bh=KpuED84Ie53GwO5YZjCI/4fMx/gIXL6b4QArabxThhA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cBLTyISjgNZY3vmYHPGQQyQKch/NO+bYvZzLVCHw4gxY+0dvJDQ0azajk5eqLYbyr
	 G0UPlB4OgxMbK073609sB40ysZQHuvGFBd3H8O+n+1OfgatJpYar8Zj4f21YlAdlJz
	 KRjarJDumXq2+fs5h+k0Sg7wvj0YekWOcvkIibGZuG2swlrMoZTqyA6A16aCLldcq/
	 lSSF30DMZAbvT2DD3FFu2m9kPZUEe8prh+CBzNcV7fT9aYoxCudMV8m62w1U5p554X
	 S9tRQwI14yuURa9m/AbKKkH/JQJhQoHh12GVoNRZXu+uqUcWRPnAysb7z/VC24+Clq
	 mKkcXsqGpWEpA==
Subject: Re: [PATCH net 3/3] net: phy: nxp-c45-tja11xx: fill system timestamps
 in gettimex64()
From: netdev-bot+sashiko@kernel.org
To: saeedb@amazon.com
Cc: richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, mlichvar@redhat.com, shenjian15@huawei.com,
 shaojijie@huawei.com, tanhuazhong@huawei.com, moyufeng@huawei.com,
 huangguangbin2@huawei.com, andrei.botila@oss.nxp.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, radu-nicolae.pirea@oss.nxp.com, akiyano@amazon.com,
 amitbern@amazon.com
Date: Wed, 30 Dec 2026 12:07:30 +0000
Message-ID: <179863245002.2435140.13095400213108324797@kernel.org>
In-Reply-To: <20261226114652.3854815-4-saeedb@amazon.com>
References: <20261226114652.3854815-4-saeedb@amazon.com>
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

Critical: 0 · High: 0 · Medium: 2 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In _nxp_c45_ptp_gettimex64()
  (drivers/net/phy/nxp-c45-tja11xx.c:396-398), the pre/post system…
- [Medium] In _nxp_c45_ptp_gettimex64()
  (drivers/net/phy/nxp-c45-tja11xx.c:397-398), ptp_read_system_postts()…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  _nxp_c45_ptp_gettimex64() (drivers/net/phy/nxp-c45-tja11xx.c:397-408)…
- [Medium] This problem wasn't introduced by this patch, but
  _nxp_c45_ptp_gettimex64() (drivers/net/phy/nxp-c45-tja11xx.c:405-406)…

--

net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()

This commit makes the gettimex64() callback fill in its sts argument, so that
PTP_SYS_OFFSET_EXTENDED has valid system timestamps to return. It calls
ptp_read_system_prets() and ptp_read_system_postts() around the
nxp_c45_set_reg_field() call that latches the LTC.

> diff --git a/drivers/net/phy/nxp-c45-tja11xx.c b/drivers/net/phy/nxp-c45-tja11xx.c
> index a264616bb4e61..c1567e62cf4f6 100644
> --- a/drivers/net/phy/nxp-c45-tja11xx.c
> +++ b/drivers/net/phy/nxp-c45-tja11xx.c
> @@ -389,7 +389,13 @@ static int _nxp_c45_ptp_gettimex64(struct ptp_clock_info *ptp,
>  	struct nxp_c45_phy *priv = container_of(ptp, struct nxp_c45_phy, caps);
>  	const struct nxp_c45_regmap *regmap = nxp_c45_get_regmap(priv->phydev);
>  
> +	/* Setting ltc_read latches the LTC into the read registers, so this
> +	 * write is where the device time is sampled. The reads below only
> +	 * fetch the latched value and are outside the pre/post bracket.
> +	 */
> +	ptp_read_system_prets(sts);
>  	nxp_c45_set_reg_field(priv->phydev, &regmap->ltc_read);

[Severity: Medium]
Is the window in _nxp_c45_ptp_gettimex64() wider than the comment and the
commit message ("Take the timestamps around that write") suggest?

nxp_c45_set_reg_field() is a locked read-modify-write, not a single write:

nxp_c45_set_reg_field()
  nxp_c45_write_reg_field()
    phy_modify_mmd_changed()
      phy_lock_mdio_bus()
      __phy_modify_mmd_changed()
        __phy_read_mmd()
        __phy_write_mmd()     <- latches the LTC
      phy_unlock_mdio_bus()

So on every call with a non-NULL sts, a full MMD register read happens after
the pre timestamp and before the latch. Any wait for the MDIO bus lock is
included too, since priv->ptp_lock does not serialize against other users of
the bus.

Can this bias the PHC-to-system offset that userspace derives from
PTP_SYS_OFFSET_EXTENDED? The kernel-doc for gettimex64 in struct
ptp_clock_info says:

    The first reading is made right before
    reading the lowest bits of the PHC timestamp and the second
    reading immediately follows that.

Would it be better to take the bus lock and do the read first, then call
ptp_read_system_prets() and ptp_read_system_postts() directly around
__phy_write_mmd()?

> +	ptp_read_system_postts(sts);

[Severity: Medium]
Can this post timestamp be taken before the PHY has latched the LTC?

ptp_read_system_postts() runs as soon as the MDIO write call returns, but some
MDIO controllers return before the frame has been sent. For example,
orion_mdio_xsmi_write_c45() in drivers/net/ethernet/marvell/mvmdio.c waits for
the controller to be idle, starts the transaction, and returns:

	writel((mii_id << MVMDIO_XSMI_PHYADDR_SHIFT) |
	       (dev_addr << MVMDIO_XSMI_DEVADDR_SHIFT) |
	       MVMDIO_XSMI_WRITE_OPERATION | value,
	       dev->regs + MVMDIO_XSMI_MGNT_REG);

	return 0;

mscc_miim_write() in drivers/net/mdio/mdio-mscc-miim.c behaves the same way,
though it is a Clause 22 operation and would only matter with indirect MMD
access.

If the PHY sits behind such a controller, would the device sample fall after
the pre/post window, while PTP_SYS_OFFSET_EXTENDED still reports the window as
valid?

I did not establish whether a shipping board pairs this PHY with such a
controller. The FEC, ENETC and stmmac write paths wait for completion and are
not affected. bcm-phy-ptp.c takes its post timestamp in the same way.

>  	ts->tv_nsec = phy_read_mmd(priv->phydev, MDIO_MMD_VEND1,
>  				   regmap->vend1_ltc_rd_nsec_0);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
_nxp_c45_ptp_gettimex64() check for MDIO errors here?

The return value of nxp_c45_set_reg_field() is ignored. If the read or the
write in __phy_modify_mmd_changed() fails, the LTC is not latched and the
previously latched time is returned as a fresh sample.

The four phy_read_mmd() results are not checked either, so a negative errno
such as -ETIMEDOUT or -EIO is assigned or OR-ed into tv_nsec and tv_sec.

_nxp_c45_ptp_gettimex64() then returns 0 unconditionally, and
nxp_c45_ptp_gettimex64() discards that result and returns 0 as well:

	mutex_lock(&priv->ptp_lock);
	_nxp_c45_ptp_gettimex64(ptp, ts, sts);
	mutex_unlock(&priv->ptp_lock);

	return 0;

With this patch the system snapshots are filled in regardless of the MDIO
outcome. On an MDIO error, does ptp_sys_offset_extended() now report success
with stale or invalid device time, where it previously returned -EINVAL?

nxp_c45_ptp_adjtime() also adds its delta to the unchecked value and writes
the result back through _nxp_c45_ptp_settime64().

Could the errors be propagated from the latch and the reads through both
functions, and checked in nxp_c45_ptp_adjtime()?

>  	ts->tv_nsec |= phy_read_mmd(priv->phydev, MDIO_MMD_VEND1,

[Severity: Medium]
This isn't a bug introduced by this patch, but can tv_sec be sign-extended a
few lines further down in _nxp_c45_ptp_gettimex64()?

	ts->tv_sec |= phy_read_mmd(priv->phydev, MDIO_MMD_VEND1,
				   regmap->vend1_ltc_rd_sec_1) << 16;

phy_read_mmd() returns int, so the shifted value is a signed 32-bit quantity.
When bit 15 of the vend1_ltc_rd_sec_1 register is set, meaning the LTC holds
2^31 seconds or more, the value is negative. OR-ing it into the 64-bit tv_sec
then sets bits 32-63, and the clock reads back as a large negative number of
seconds.

This looks reachable through clock_settime(), since timespec64_valid_settod()
accepts values above 2^31 and _nxp_c45_ptp_settime64() writes tv_sec >> 16 to
the hardware unchanged. A clock on the UNIX epoch would also get there in
January 2038.

Would casting the register value to u32 before the shift avoid this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226114652.3854815-1-saeedb%40amazon.com
