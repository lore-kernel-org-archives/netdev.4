Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247163;
	b=RCG3Kv9T4KFmfYSbvNOxC9be5UD1iw/6ravu+xV5AAnpcuMimmteSwzZzD6BWAX3n59t
	 1A48Y3R6aHbE1dSDb7RdhliJjP0ngFDhudGuTkdYNYYY3Uuwvg/pEMevEO7oqVFI2+aOU
	 3Bt+LVRtSzVW49ehxHuOm9Ub/Fc8WHT6ctwMBhfF1F7GCKnq80zMP1ljhdh7C0vIQldza
	 7xsY4cc3+RYqSAidUjcU3cTIqND0tLSoEmqRL38zEm5Sgu8B/ZDEK6goq49NnFJGeNuGt
	 cdoMyYXO/u+rbrb8k8XsJAtcJsJNWDjZ83hA2ROVxHcZskH2whi8e0uHnhv64J3/iww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247163;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xRsopmNdnQc0hj2Y6XlzpLPIHQqrX0Un4QXfWuUkfZo=;
	b=W8MkPz9G0IwShkuf8/gbf8rMr2nzIdKlDSXHUI+W091mmtjqjVyPtFm9ePVOjj4fFtqf
	 yCz245cFfNqE0HKCDaHFTUfAvXoQjRlckZ0MK72mq5guLbm/68rzk64ZNinvzrlg8N0gW
	 Efl2JnfnvC2c7Dvc6y9ddFbYEmLHezjJ8wbsEVu85Ue8AXRJCe9hbLJcdG9aewocm18L0
	 b13EITiFICpvmfsP3rLMknjVr+ECflQRPipTKw53B6D1GkmM6/qEYynjNN5EPi9RVpep6
	 ZPyXCaKUhUEMPuxUSw2K41Kpg4zajoKz/qcRPNFLTlXqO6SoVq4IDA0Ad5mQBhhgtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVqr8dxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F149606A6A0
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVqr8dxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE90B1F00936;
	Mon, 14 Dec 2026 11:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247162;
	bh=xRsopmNdnQc0hj2Y6XlzpLPIHQqrX0Un4QXfWuUkfZo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nVqr8dxFcvlx3wR6Vpn8Wy3hFR8QBPncdZhIeQ9kn7XeloxaOD0jHExzsBs2vzr0J
	 R7lUu6atZ+Bsw57MxNWo5zec7yp9gbe6Exs5lzrS23dtOJp0sxRr5l+BlLjb1SXdQq
	 c19sVSxQrGot1tEJaFNEUvf7kB4G8V/5Vf50V1DTf4FhA+taFuLvZOQKqCDb6RJ4dM
	 4NLVTJe9njsGpBmpVoWQbwkFQv2r+KWTvDIbULcHV5FZia3Rm067VtEqO6GOyNsX/s
	 rMwZ+WGioQxCJg9C1kvkYVqKtBGcbZN/QpVRD8DZUlJJYsTqDWqxfc99JKSvlK60W5
	 UVe49td4HIytw==
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3
 before core 3.20
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 0x1207@gmail.com,
 fancer.lancer@gmail.com, jacob.e.keller@intel.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 14 Dec 2026 11:19:21 +0000
Message-ID: <179724716145.3136.6036174580239834977@kernel.org>
In-Reply-To: <20261210111619.874604-1-jjc@jclark.com>
References: <20261210111619.874604-1-jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In dwxgmac2_flex_pps_config()
  (drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c), PPSEN0 is put…
- [Medium] On XGMAC cores before 3.20, if PPSEN0 is clear, disabling
  output 1-3 returns success but the output keeps pulsing.
- [Low] On XGMAC cores before 3.20, enabling periodic output 1, 2 or 3 in
  dwxgmac2_flex_pps_config() now clears XGMAC_PPSx_MASK(0) and sets…

--

net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20

On XGMAC cores before 3.20, PPSEN0 switches every PPS output between
fixed and flexible mode, and PPSEN1-3 are read-only. Since db456d90a4c1,
enabling outputs 1-3 has left them stuck at fixed 1 PPS. This patch
changes dwxgmac2_flex_pps_config() so that, on those cores, enabling
outputs 1-3 clears output 0's field and sets PPSEN0.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..aff2db4139bad 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1181,16 +1181,27 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,

[ ... ]

>  	val |= XGMAC_PPSENx(index);
> +	if (index && !(val & XGMAC_PPSENx(0))) {

[Severity: Medium]
This handling only runs on the enable path. Can the disable path still
hit the problem the commit message describes?

Earlier in dwxgmac2_flex_pps_config(), the disable branch returns before
it reaches this code:

	if (!enable) {
		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
		val |= XGMAC_PPSENx(index);
		writel(val, ioaddr + XGMAC_PPS_CONTROL);
		return 0;
	}

On a pre-3.20 core, XGMAC_PPSENx(index) is read-only 0 for index 1-3.
PPSEN0 keeps whatever value was read back from the register.

According to the commit message, every output carries the PPSCTRL0
fixed mode signal while PPSEN0 is clear. PPSEN0 is clear after boot, and
after a MAC reset clears MAC_PPS_CONTROL.

In that state, would a PTP_PEROUT_REQUEST with on=0 for output 1 return
0 while the pin keeps putting out 1 PPS? The path is:

stmmac_enable()->stmmac_flex_pps_config()->dwxgmac2_flex_pps_config()

with enable == false.

The commit message's diagnosis, "sets only the requested output's PPSEN
bit, so outputs 1-3 stay in fixed mode", seems to fit this branch too.
Should the same PPSEN0 handling be applied before the STOP command is
written?

> +		u32 version = readl(ioaddr + GMAC4_VERSION);
> +
> +		if (FIELD_GET(DWMAC_USERVER, version) == DWXGMAC_ID &&
> +		    FIELD_GET(DWMAC_SNPSVER, version) < DWXGMAC_CORE_3_20) {

[Severity: Medium]
Does this check leave XLGMAC uncovered? dwxlgmac2_ops also uses this
function:

	.flex_pps_config = dwxgmac2_flex_pps_config,

hwif.c matches XLGMAC with .dev_id = DWXLGMAC_ID (0x27). That means the
USERVER == DWXGMAC_ID test is never true on XLGMAC.

Before db456d90a4c1, the enable path set XGMAC_PPSEN0 for every index on
both XGMAC and XLGMAC. That commit changed both to
XGMAC_PPSENx(index). This fix restores PPSEN0 only on XGMAC.

Suppose XLGMAC's MAC_PPS_Control works like pre-3.20 XGMAC, with only
PPSEN0 writable and acting as the global fixed/flexible switch. Would
outputs 1-3 on XLGMAC then still put out 1 PPS after this patch?

Was XLGMAC checked and found to be unaffected? If so, could the commit
message or the comment say so?

> +			val &= ~XGMAC_PPSx_MASK(0);
> +			val |= XGMAC_PPSENx(0);

[Severity: Low]
This isn't a bug, since PPSEN0 is a single global switch and the driver
always set it before db456d90a4c1. It does have a visible effect that the
commit message leaves out, though.

Enabling output 1-3 now stops the default fixed 1 PPS signal on output 0.
The code comment says "PPS0 is then stopped", but the commit message only
describes the register write.

Nothing clears PPSEN0 again later. Disabling index 0 sets
XGMAC_PPSENx(0) again, and disabling index 1-3 keeps the PPSEN0 bit read
back from the register. So PPS0 stays stopped until a MAC reset, or until
output 0 is programmed explicitly.

Could the commit message mention this for boards that use the default
PPS0 1 PPS signal, and for stable backports?

> +		}
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210111619.874604-1-jjc%40jclark.com
