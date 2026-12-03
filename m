Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266876;
	b=XBw5nuYzjulfNAkTrfapXO+PGc3MOaZCr7BO1W4ANCPi5yGvhm5mwKNxBd+xtZg7C4iA
	 Prfvu/Uo7DUGVtoCcbRDeyp/+IXUgNJB0NcnrJ0JiA/Pl5A6T2dzw/Ns+eEQJreVH9zIM
	 hMFW2xa81JUU0zM0olfw+HXqhK5DqeJ1IkAEZ7ABDfAXC8EprM1a1AnPBAsvKX+qqyJBU
	 d7jXnYJ6iO55HoFIPM5GkGMEZQNGEZhx4vXjlaf+uIpvxzsCMHIwm5kQx8ToqD2c2KlYK
	 RyjxZx8ZUBv+TE4ebSJaWaikjTrbdOC5E7rSPYzqo5NpYeBsUCB/g/ZNkRZ8vaNPJKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266876;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ITeQTQ7kRcDBFlw/yGgnKe+zxFsexMd+sNk71gUDz00=;
	b=S+Nu457w23nqUl0RMQTko3EH9/KTxZJTzsDG5QbTuw2dSHhP16fEGthIjycSfqcJY50P
	 1x2rucs4MdaN6AeS164fGeCr4Wi1sxyAu4VDe6tfMccpAslEHyLjO/wvb6qnGfcpg4Uch
	 RKjl2f1Ge51UrORtBt1ewOWc7AsKAUFFRrUL2FbW3THOrwezEvJi9S0+9+sMmg9XBbboN
	 Cn4QEo1Mubcuim1/Q0d4MdmV2oG6AzK3AIv9OqdzBphiWVgBxDNIXg/OU1zFUeo0BCtTI
	 SGOtM9EIGHttEEs6duu3LpCzuIkgjq2CN0UEha8ZwcY6VL0GsB/e5Kyc0W9B0f84Lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlSMziUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDFE606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlSMziUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADF21F000C1;
	Thu,  3 Dec 2026 03:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796266876;
	bh=ITeQTQ7kRcDBFlw/yGgnKe+zxFsexMd+sNk71gUDz00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NlSMziUxWMRgY6jlV0rygG6ZLpi4dXVntDqZ6bAYYdsI/lw9tugWLMl22v+O7ipPv
	 X5sWFa78ETgH+Ls95dZJ257PVm3Uj7FSN5DFSv1CEvTIfhBjydBiQpwt5owNJcOgwx
	 HMaMU8NIGYNODe0YbVjBpPg3y0meGz1MHglSoW6JCGvh/ZzOsh8kRkUo09/uEDE2Nh
	 H4tY9L1cFKqG4MyqDLPkoeerswVEJpS+tT39+VmG78ENtbxDWh+crUSUpRfZSFdUhm
	 Gm8+hwfx3JnwrhGSDg1g3FmWtMM/6VGNM5Li+PQ8xTsSUJyDEJRKNaeOnhtSxJvgh1
	 bG1BzBPVj2Agg==
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
From: netdev-bot+sashiko@kernel.org
To: an.wu@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Date: Thu, 03 Dec 2026 03:01:15 +0000
Message-ID: <179626687510.3146.6763876873112708512@kernel.org>
In-Reply-To: <20261202021543.119996-1-an.wu@canonical.com>
References: <20261202021543.119996-1-an.wu@canonical.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the diff do not match.
- [Medium] The message describes symptoms only: a first link-up at "1000
  Mbps Half Duplex", a link flap, then "1000 Mbps Full Duplex" with no…
- [Medium] The patch adds a DMI quirk for a user-visible regression (no
  usable link or DHCP after cable hot-plug) but has no Fixes: tag and no…

--

e1000e: add Dell Pro 14 systems to disable K1 list

This commit adds three Dell DMI entries to disable_k1_list in e1000e:
Dell Pro 5 14 P514270, Dell Pro 7 14 2-in-1 P704270 and Dell Pro
Precision 5 14S PW514270. A match sets FLAG2_DISABLE_K1 by default. The
commit message describes a link problem after cable hot-plug on the
P514270 with an NVL I219-LM.

> Signed-off-by: ChunAn Wu <an.wu@canonical.com>

[Severity: Medium]
Should this have Fixes: and Cc: stable tags?

disable_k1_list was added by commit 578294b8b60d ("e1000e: Reconfigure
PLL clock gate timeout and re-enable K1 on Meteor Lake"). That commit
re-enabled K1 by default for e1000_pch_mtp and newer. Before it, commit
3c7bf5af21960 had K1 disabled by default on those parts.

The NVL I219-LM in this report maps to board_pch_ptp in e1000_pci_tbl:

	PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_LM29),
		.driver_data = board_pch_ptp,

Since e1000_pch_ptp >= e1000_pch_mtp, 578294b8b60d is the commit that
turned K1 on for these systems.

The previous entry in this table, commit 1d6500523b8d, was tagged with
Fixes: 578294b8b60d and Cc: stable@vger.kernel.org. Without the same
tags, stable kernels that carry 578294b8b60d won't get this quirk through
the normal backport flow.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..7d50cbe5f249d 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
>  		},
>  	},
> +	{
> +		.ident = "Dell Pro 5 14 P514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
> +		},
> +	},

[Severity: Medium]
Is there evidence that K1 causes the symptom described for this system?

The commit message only lists symptoms. The first link-up is reported as
"1000 Mbps Half Duplex", the link flaps, then it comes back as "1000 Mbps
Full Duplex" with no DHCP lease. The message doesn't say what the patch
changes, and it doesn't show that disabling K1 fixes the problem.

A match here only causes e1000_probe() to set FLAG2_DISABLE_K1:

	/* disable K1 by default on known problematic systems */
	if (hw->mac.type >= e1000_pch_mtp && dmi_check_system(disable_k1_list))
		adapter->flags2 |= FLAG2_DISABLE_K1;

With that flag set, e1000_reconfigure_k1_params() in ich8lan.c takes this
path instead of tuning the K1 exit timeout:

	if (hw->adapter->flags2 & FLAG2_DISABLE_K1)
		return e1000_configure_k1_ich8lan(hw, false);

The previous addition to this list, commit 1d6500523b8d ("e1000e: add
system to disable K1 list"), included before and after results using
"ethtool --set-priv-flags <if> disable-k1 on", plus Reported-by and Link
tags.

A half duplex negotiation followed by a flap on hot-plug also differs
from the packet loss that the earlier K1 quirks fixed. If the real cause
is something else, such as PHY or autonegotiation timing on Nova Lake,
the hot-plug problem would remain and the K1 power savings would still
be lost.

Could the commit message describe the change and include results with
disable-k1 on and off on this system?

> +	{
> +		.ident = "Dell Pro 7 14 2-in-1 P704270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro Precision 5 14S PW514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
> +		},
> +	},

[Severity: Medium]
Were the Dell Pro 7 14 2-in-1 P704270 and the Dell Pro Precision 5 14S
PW514270 tested, or reported to have the same problem?

The commit message body only discusses the Dell Pro 5 14 P514270. The
plural "Dell Pro 14 systems" in the subject is the only hint that other
machines are included.

A DMI match turns off K1 by default on these machines through
e1000_probe(). Commit 578294b8b60d re-enabled K1 because disabling it
"caused an increase in power consumption". These two entries would
therefore cost power on systems that have no documented issue.

Could the message list each affected system and say how each one was
confirmed?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202021543.119996-1-an.wu%40canonical.com
