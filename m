Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471761;
	b=o2ihoZmW9D3L0jnvt/a+2v3lx6PGozPkzm8Q1WxVBAYvgGy5xEdKeis5QpYdA26k/m87
	 ZIVF3j0/x0xyip9fFoCcqhTGiagg9Td6qkjBaKEXebBsMs/eZ+A6Dp40J9t6JNSXnH6AZ
	 jClsXOm5s7qxx2AAS/TbGCiYDieMOjM/Mz5cXE5w6kafQG26p/fcy6lqMOwx0sBpPCb6P
	 bL4zEFnm6mvdRv6By5RRAXPhDUlYMA2GWdc7vDVih+d4sFwlYifOaTU/2M3sx871ShrZK
	 0kcZuIniXSyqHPblVgFZsC80yDklyA9f+C4wJIyEnhJWm+9AnSAoVWzETfcwWEOLvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=x6zCX+ki5PvAg4OI+yI1dEK4nV6hiNPWMUM/l8FqfqY=;
	b=ym2+qZ6vD8noElNh53/eDsShET6mw5oTTU5/im4LHsTclBxrfQR03WO1snTHf+TnnSBX
	 6Nqpu/c9OdHiEdj0GlYl7onwSp03cAkyhkCABq4ucIjoXBf4XFWmtUtIamZLud3NJxHeF
	 re+SHrcWrMKmh0Wx3yV6dKyxXjg8NIAei4H9a8M+RXcJRYSSSdwVloJPoD7GUzd8h6fIu
	 OMk+NkUDVYXlp6HFXyzSxdxLDUrchwkJzVYJDrHYzb9TEQYEGIGSy2UFlAFVrdmr3+Gxm
	 PF3uX7aV4nJ69RT0QSOZAC0OZND6aCow9qB+MyMSdk43L+vpV4hpnlNQyEX01gRenSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J+I6Nt1y;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF92B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF92B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J+I6Nt1y
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so63174085a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471760; x=1798076560; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6zCX+ki5PvAg4OI+yI1dEK4nV6hiNPWMUM/l8FqfqY=;
        b=J+I6Nt1yQBa9fYSyk0Suly6rZP/JsiiwSSx0LAaNZzM/tMn9xGPQSfSSbpzpuBIqVa
         MyLkh47CQW8MbKPrjnNyOAj32toT6wc6h00xHzs9u3hLYPYExVkdsHyuuTdmsTeWnXa7
         m06h/UBYkzdY22Yn44DUqGuyCu8b1bZydnC/uPWSFYy1sR+I45lO6wO3kxT2pClV5IRC
         3ZYKDoRpjGGlqnUGoJOCYFYr93AG/JFgQMrlXkJ3Az5sp3y+zxZv9X7eHJ1Gj7JYHzkt
         4EVI6cepOnmgaIv7Faq90uz6+I7J7/lbkr1g2T0JeBROCvnxHbS+1snz+UqFbjD8FNKB
         Oklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471760; x=1798076560;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6zCX+ki5PvAg4OI+yI1dEK4nV6hiNPWMUM/l8FqfqY=;
        b=h3rxviVjmppssMRP/N8dWCQ01DLNWufk+2XTQh8JtWCT641OPKhSHurwpsK1hWPM3T
         rCfw0CkM7j6ggab7+ANFF3EGum4pgdhOcmKdB00e3Dy7TdsibRnRrXacYlcP3sZqUUqH
         cW0ggWTL6lNBWRilTdfa/QV2676b/MA4zn2TobrbX5N1t6IXX94JekjYnlZZw7NHmJaA
         Ak7NLTQliKhoZV7vWoXDVrfguJYgRx2F4Jcl7t3h6zj1D5jMpejrh0XBU0MktjDqquIq
         TGBaWKDWZE8HkZxexkR5vJCrAIzNjQ3p0p0kP0WuxJmbjvjhFSSAlSn3LMzHkx8eUNom
         p1mg==
X-Gm-Message-State: AB4q+uF3SzI5rtMZiRdz3mW4+nebJYZKwKCJAcDSOgwvKFxH1/j8t4NN
	SQbpAIF0ikKtyLO6HTK4gri1r0EhEs0IeYgOGmMBeEMeEeZnB0HeEXSt8qfDKHChrrl3FLdAUme
	vzyD3EaRM9g==
X-Received: from qkbe13-n2.prod.google.com ([2002:a05:620a:a40d:20b0:94c:983d:b0f3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:f02:b0:94a:7e2d:e0bb
 with SMTP id af79cd13be357-94f11b00607mr30544985a.40.1797471759659; Wed, 16
 Dec 2026 17:42:39 -0800 (PST)
Date: Wed, 16 Dec 2026 20:42:38 -0500
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217014238.631140-1-willemb@google.com>
Subject: Re: [PATCH net-next v4 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>, Michael Walle <michael@walle.cc>, 
	Jonathan Lemon <jonathan.lemon@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 15:56:35 -0800, Florian Fainelli wrote:
> This series adds cable diagnostics (ethtool --cable-test) support for
> the BCM54210E and BCM54210PE PHYs, reusing the ECD helpers shared with
> the BCM54140. It was verified on a Raspberry Pi 4 Model B (BCM54210E)
> and on Raspberry Pi CM4 and CM5 boards (BCM54210PE).
>
> The first patch fixes the shared result handler to report pairs for
> which the ECD engine failed as unspecified rather than as a fault at a
> bogus distance. The remaining patches add the BCM54210E specific
> initialization, wire up the cable test operations, and make sure the
> PHY recovers when a cable test gets stuck or is aborted. Patches 3 and 5
> are prerequisites found while addressing the review feedback.
>
> Changes in v4:
> - Patch 1: propagate a failure to read the length register instead of
>   dropping it, bcm_phy_cable_test_report_pair() now returns an error and
>   the status handler bails out; document that the ECD engine refreshes
>   all four length registers on every run, so the failure marker is never
>   stale (Sashiko)
> - Patch 3 (new): make bcm_phy_read_shadow() return the MDIO error rather
>   than masking it into a plausible register value, which made the
>   "< 0" checks in all of its callers dead code (Sashiko)
> - Patch 4 (was patch 3): when the cable test fails to start, also
>   restore BMCR, MII_ADVERTISE and MII_CTRL1000 from the cached
>   configuration with genphy_config_aneg() before re-applying auto
>   power-down and the forced master mode, phylib does not reprogram the
>   PHY in that case (Sashiko)
> - Patch 5 (new): BCM54616S stored a struct bcm54616s_phy_priv in
>   phydev->priv while using callbacks shared with the other bcm54xx PHYs
>   that expect struct bcm54xx_phy_priv, move mode_1000bx_en there and
>   probe through bcm54xx_phy_probe(), this lets the PTP hooks added in
>   the next patch dereference priv->ptp safely (Sashiko)
> - Patch 6 (was patch 4): purge the TX timestamp queue since the reset
>   dropped the pending captures, serialize against bcm_ptp_hwtstamp_set()
>   with the PTP mutex, mention that this also covers resume with
>   PHY_BRCM_IDDQ_SUSPEND, and add a Fixes: tag (Sashiko)
> - Patch 7 (was patch 5): stop the EXTTS/PEROUT pins and the aux worker
>   before the reset like suspend does; save and restore the PHC time and
>   frequency across the reset, since it clears the NCO, and log when the
>   time cannot be saved; also preserve the LED selector shadow registers;
>   drop the saved clock state if config_init() fails before it can be
>   restored (Sashiko)
> - Remove Gerrit Change-Id lines, fix Signed-off-by ordering
>
> Not changed: bcm54210e_cable_test_reset() can still be reached without
> phydev->lock through a raw BMCR_RESET write via phy_mii_ioctl(), which
> is a pre-existing phylib limitation, and PHC read/set/adjust calls that
> land in the reset window are not serialized against it.
>
> Florian Fainelli (5):
>   net: phy: broadcom: Implement cable test initialization for BCM54210E
>   net: phy: broadcom: Propagate shadow register read errors
>   net: phy: broadcom: Wire-up cable tests for BCM54210E
>   net: phy: broadcom: Use struct bcm54xx_phy_priv for BCM54616S
>   net: phy: broadcom: Restore PTP timestamping config on PHY init
>
> Nicolai Buchwitz (2):
>   net: phy: broadcom: Report failed ECD pairs as unspecified
>   net: phy: broadcom: Recover BCM54210E from aborted cable tests
>
>  drivers/net/phy/bcm-phy-lib.c | 230 +++++++++++++++++++++++++++++----
>  drivers/net/phy/bcm-phy-lib.h |  20 +++
>  drivers/net/phy/bcm-phy-ptp.c | 182 +++++++++++++++++++-------
>  drivers/net/phy/broadcom.c    | 233 +++++++++++++++++++++++++++++++---
>  include/linux/brcmphy.h       |   1 +
>  5 files changed, 575 insertions(+), 91 deletions(-)

This series does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v5.

-- 
pw-bot: cr
