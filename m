Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821001;
	b=lb5sL2cea4j0whCuY/yeKLIxnQOwUX7UQjZ4DPOf08RQX6GZKb/kE5Avd/SH+DFTRYZN
	 3q623+tb5mOyrQmjdV6Rcik9ey5zvZTKI9uWY7k0t+U6hUoDHAwC290lL4OVG2zcsa53y
	 aQg6m5MlPHt/oiRhLiITF8t+WWiKhlXOwpWJbnicARUFAxKDRJxGRSq/kKKWSphzre8+K
	 BfjA0RkTULkiHc5eNfCbmiTb+kPU38x+QEU/SvjOnbtG9TQzWKNMaE9cs3qodF0tUYq0G
	 yp2q4QmpkEV1pQbqpke8cy5nEG0GS63IQ+U1A2meQ6lxFYIFWoKpB94mF/M+2UIjPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IKj57q/4B9l9JaISGSW5krfpHEme8kYWpbGrYLxAXzg=;
	b=VCoMBsbnJKTHb5B07El6yYwFKQFBmSu6P6lEfF2SvC3t+J4oXDzZCN8Sc5ilhykNp7eK
	 UoZwktzO9zN+qQoDlBOHQ2U9E3YVXEKbUfDIGWiXI5sgfo4MTDl5YJ6HOoRzzaCsmGz2O
	 1zpSKLDZG65lQoqe9BBVtm9kpMB1mlsqtVPNo7bEPeUDre9YU/t8xzB8TYIVDNxbY/mox
	 3Zl071v0CWaiMR37MolYtzCkpngclSvOe96MjN4jMBv9l+yGf8kB+70Uij3am1iNwLGGh
	 0oXTgUaAIFU0xCQoY0/onWrpgM3CMfgRO/JVjwpHqrJOwT93/eT4Icd8/IUMt24K1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrhSgc+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38CE606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrhSgc+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AA11F00936;
	Wed,  9 Dec 2026 12:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821000;
	bh=IKj57q/4B9l9JaISGSW5krfpHEme8kYWpbGrYLxAXzg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hrhSgc+3ywT3DR5dPhWe33lQGNJBYxlNUSYpAxKRHyAigdSUMWgo4VLy9T1Hww1IS
	 2wKCnPAIbnufzi/oNoN/HDzCYH2KwXnY46BgNyoIWEbM6u9VXsKx6by7y0a96Vn+4p
	 nddyxUHO2LVVtytWIjYSyivZhIfjS/G4r1qj0Es7L6CDU1U/EMXqgvbhFGycLkEMbZ
	 G99SesSjX9GA/myZZOs7E2aThPGbVeEKXCZIg4sL6Cft0Fs4F0VlcnaqnvRqvQgDfP
	 tTsTujG3s3uem2caL1YS35HfQSt8C5winyoCCiqPgNhG7dGuP/yEiUYm+qtQuUodol
	 5w8Xq0bMy8RfA==
Subject:
 Re: [PATCH net] r8169: handle PHY read errors in RTL8168H/RTL8117 setup
From: netdev-bot+sashiko@kernel.org
To: asiyee994@gmail.com
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Wed, 09 Dec 2026 12:56:39 +0000
Message-ID: <179682099967.3148.12895979111277661561@kernel.org>
In-Reply-To: <20261205175625.24461-1-asiyee994@gmail.com>
References: <20261205175625.24461-1-asiyee994@gmail.com>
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

- [Medium] The fix leaves out sibling sites with the same bug.
- [Low] r8169: two Fixes trailers cite refactoring commits instead of bug
  origin

--

r8169: handle PHY read errors in RTL8168H/RTL8117 setup

This patch adds error checks for phy_read_paged() in
rtl_hw_start_8168h_1(), rtl_hw_start_8117() and rtl8168h_2_hw_phy_config().
A failed SAW counter read is now treated as a zero count, and a failed
TX LPF read now skips the rlen adjustment.

> diff --git a/drivers/net/ethernet/realtek/r8169_phy_config.c b/drivers/net/ethernet/realtek/r8169_phy_config.c
> index 4f1d447136ec1..896773c24113d 100644
> --- a/drivers/net/ethernet/realtek/r8169_phy_config.c
> +++ b/drivers/net/ethernet/realtek/r8169_phy_config.c

[ ... ]

> @@ -815,13 +816,15 @@ static void rtl8168h_2_hw_phy_config(struct rtl8169_private *tp,
>  		phy_write_paged(phydev, 0x0bcf, 0x16, ioffset);
>  
>  	/* Modify rlen (TX LPF corner frequency) level */
> -	data = phy_read_paged(phydev, 0x0bcd, 0x16);
> -	data &= 0x000f;
> -	rlen = 0;
> -	if (data > 3)
> -		rlen = data - 3;
> -	data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
> -	phy_write_paged(phydev, 0x0bcd, 0x17, data);
> +	ret = phy_read_paged(phydev, 0x0bcd, 0x16);
> +	if (ret >= 0) {

[Severity: Low]
Do the Fixes tags for the two RTL8168H sites point at the commits that
introduced the problem?

3ab077d2f405 ("r8169: use phy_read/write instead of
rtl_readphy/writephy") only converts this site mechanically. The
open-coded page select and rtl_readphy(tp, 0x13) become
phy_read_paged(tp->phydev, 0x0c42, 0x13), and the & 0x3fff without an
error check is the same before and after. 8bfdce1defb1 ("r8169: add
helper r8168g_phy_param") does the same conversion for the TX LPF read
in rtl8168h_2_hw_phy_config().

Before either of those commits, rtl_readphy() on RTL8168H already went
through r8168g_mdio_read() -> r8168_phy_ocp_read(). That function has
returned -ETIMEDOUT on timeout since 9b994b4a074c ("r8169: let mdio
read functions return -ETIMEDOUT"), and it returned ~0 before that.
The bogus rg_saw_cnt in rtl_hw_start_8168h_1() and the bogus data in
rtl8168h_2_hw_phy_config() therefore predate both tagged commits.

Stable uses these tags to decide how far back a fix goes. Kernels that
predate the tagged commits have the same unchecked reads and may be
skipped. Should these two tags point at 9b994b4a074c instead? Or should
they point at 6e1d0b898818 ("r8169:add support for RTL8168H and
RTL8107E"), where the unchecked reads were first added? The
1287723aa139 tag for rtl_hw_start_8117() looks correct, since that
function was added after 9b994b4a074c.

[Severity: Medium]
Should the same check also go into the sibling sites in this file? The
commit message describes the problem in general terms:

  "phy_read_paged() returns a negative errno when the PHY register access
  fails. A few chip setup paths use the return value as register data
  without checking for an error first."

The patch, though, only covers the RTL8168H/RTL8117 paths.

rtl8168g_1_hw_phy_config() (RTL_GIGA_MAC_VER_40) uses the same helper and
goes through the same OCP access path. It still uses the result without an
error check:

drivers/net/ethernet/realtek/r8169_phy_config.c:rtl8168g_1_hw_phy_config() {
    ...
	ret = phy_read_paged(phydev, 0x0a46, 0x10);
	if (ret & BIT(8))
		phy_modify_paged(phydev, 0x0bcc, 0x12, BIT(15), 0);
	else
		phy_modify_paged(phydev, 0x0bcc, 0x12, 0, BIT(15));

	ret = phy_read_paged(phydev, 0x0a46, 0x13);
	if (ret & BIT(8))
		phy_modify_paged(phydev, 0x0c41, 0x15, 0, BIT(1));
    ...
}

Reads on VER_40 go through r8168g_mdio_read()->r8168_phy_ocp_read(), and
that function returns -ETIMEDOUT when rtl_loop_wait_high() fails:

	return rtl_loop_wait_high(tp, &rtl_ocp_gphy_cond, 25, 10) ?
		(RTL_R32(tp, GPHY_OCP) & 0xffff) : -ETIMEDOUT;

-ETIMEDOUT is 0xffffff92, which has bit 8 set. A failed read is treated as
bit 8 = 1, so BIT(15) of page 0x0bcc reg 0x12 is cleared and BIT(1) of page
0x0c41 reg 0x15 is set. Neither value came from the hardware.

rtl8168d_1_common() has a similar pattern. The result of phy_read() goes
into a u16 with no error check:

drivers/net/ethernet/realtek/r8169_phy_config.c:rtl8168d_1_common() {
    u16 val;
    ...
	val = phy_read(phydev, 0x0d);

	if ((val & 0x00ff) != 0x006c) {
		...
		val &= 0xff00;
		for (i = 0; i < ARRAY_SIZE(set); i++)
			phy_write(phydev, 0x0d, val | set[i]);
	}
}

r8169_mdio_read() can also return -ETIMEDOUT on these older chips. After
truncation, val becomes 0xff92. Since 0x92 != 0x6c, the loop writes
0xff00 | set[i] to PHY reg 0x0d.

Would it make sense to fix rtl8168g_1_hw_phy_config() and
rtl8168d_1_common() here as well? The other option is to narrow the commit
message to the RTL8168H/RTL8117 sites.

> +		data = ret & 0x000f;
> +		rlen = 0;
> +		if (data > 3)
> +			rlen = data - 3;
> +		data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
> +		phy_write_paged(phydev, 0x0bcd, 0x17, data);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205175625.24461-1-asiyee994%40gmail.com
