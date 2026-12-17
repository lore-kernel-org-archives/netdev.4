Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477941;
	b=k4ptIayYoUnb6VOeWL4Z9Z+gcVcw7ublmFZlh+DiITEZk3i8gIXESeDNSSOJ3gZzIMbv
	 kaK5i0R9vE6lmHN5ULpweljrpgU3Hz9a2STIlvBxtS8SqGbTEEcvuYwJkpIBpDvjta09K
	 MYll/+SZSrZKt2mGjUUv1XXlRQk47wMv5KLkdK8oChFdd05Vu1NR1b0ajE8dCndOh46mZ
	 FbCCEv9xRL/kEbpC2BY33T+bOA49hlzkG1SynnIwBrsCbU/l6LPKNSmosdwXIb8aASPGi
	 CD40NkwNdfjOEiWCoakaQB9vPoJsolRplRmRfObv9wk47ood46QIVK7rnhrURisrp0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
	b=1WF7zWVE7dQb081ATUJkHCKy5UvZeoG6LVCN3y4ZcOI5JMPzwu7mlW7ezvPoNiOYbePg
	 RKWSgLIqtr3rFZDNRO/gCCsLPCAkuMlL5DzR+S18ltXCTkqgMIiFwXebGs/T1ZrnGQ2/U
	 IJBmzJnBl98UhIdJlYlFk/lznc/CiygRw31/2iOZ5DEmtGlRVol/EWa91k/WpUv5HbpZb
	 4DENgyevzJ43sfZy0ACUMfAHa7vZkSIG9bCJeEo0TCSi9EYoEkeVfXelyieCmishAoov2
	 n+3na7N3AdzRwq9z/z3IwX9vF2OHtIwPx/OdQOoJWL7OGX+9F3QC/CDvlNGNDgpSJng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSPkxzg;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54AF606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSPkxzg
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d32919a3so5802386d6.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797477940; x=1798082740; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
        b=PFSPkxzgd57ElwX/XCpfoycETB2pimx8L6ZQLzDWcMNFoj5hYXdFgU/ni4f99zzAUY
         zJWm7M9AqBP3H2jSF9hK6L+0cMFLH2UzhnC85GAy6NZXqqJhmEb/Gg+twtULFCdMZ47B
         Ql8n3nfTwVUaUPMo+5A8BEEJGh5ikBU4NvfHAmYH/BXkr9FmnKQnVUeiAx5DdHXBsFjc
         kd1EvK+DkvCOiew4gPMWuImfNWVmJuzrfuv9MQWaT0gnnmNqVjGFejILvJYd9Mi3mvVy
         11x4b1nI+xVPhfnkZBkRhmfQprlUHGWYPSk71oEwd7glhpU5KL6wGVU0JyMg26wA5ADd
         KmBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477940; x=1798082740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
        b=JtmtRhU5psdM3ixqEopK3fOcX86usvb8SZKUbPIaQpQK+DKIvANj9SgSndVUx3Ds8z
         iQtUd9kMD/yGNYg0OMjFdcJYnComksEWy59rAujD5eO8o67sbmV0e0bQ5x6bJtDyOQ7G
         vUkM07qQIhD2hyaD2j/Wzurkua4T9o0cE+8MyHlb9xZKDRMe7FE1WRYNcdqkg+b9yzSy
         9dkjDrYyKZze9g4DwwBVCBJCs5eHEyP5cN6aUuhI6HbB9fjxoSmuC9R3raFlgFJJug5e
         g/JJKoKU09TJEKiSLeycDv8KAT0nkISDDtYMonkZSHlDk0GlX+DtZ+xDxaazJiHFknYb
         XTNA==
X-Gm-Message-State: AB4q+uEVzPquK+oWVdKnBU2GNDv9Q3OV/c115Uq+dQ+nHt91EDPDJV/0
	mw+ZY/9Wl66cXNwMXY4mke3PXZLC2ySuyDAl863jWCMSOy51QN6/IWv0o+28iK2ONlMNZb+t4Gm
	RM/mXTqZKDw==
X-Received: from qvbek2.prod.google.com ([2002:ad4:5982:0:b0:924:2bd9:733e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a8cf:10b0:560:20a9:723f
 with SMTP id d75a77b69052e-56050b51219mr4005071cf.73.1797477939680; Wed, 16
 Dec 2026 19:25:39 -0800 (PST)
Date: Wed, 16 Dec 2026 22:25:39 -0500
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032539.783190-1-willemb@google.com>
Subject: Re: [net-next v3 0/7] net: z87: add MEN 16Z087 ethernet driver
From: Willem de Bruijn <willemb@google.com>
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 16:28:48 +0100, Jose Javier Rodriguez Barbarin wrote:
> This series adds a driver for the MEN 16Z087 ethernet IP core, found in
> FPGAs exposed to the host through the MEN Chameleon Bus (MCB).
>
> The MAC is based on the OpenCores ethernet design and connects to an
> external PHY over MII. It supports 10/100 Mbps in full duplex, and in
> half duplex when the IP core is configured for it. PHY and link
> management is handled by phylink. The MAC address is read from the
> board EEPROM through a bit-banged I2C adapter.
>
> The driver is split into several patches to ease review. The files are
> not built until the last patch, which adds the Kconfig and Makefile
> entries.
>
> Tested on duagon F614N and F218 boards over MII, using the DP83822 and
> the Generic PHY drivers respectively.
>
> Thanks to Andrew Lunn for the helpful and constructive review of v1.
>
> LED support has been dropped since v1. I plan to describe the LEDs
> using software nodes, which needs some changes in phylib that I am
> working on separately.
>
> Changes in v3:
> - Drop RFC tag
> - Split the driver into smaller patches
> - Fix several error messages (swapped arguments, missing newlines)
> - Fix GPL-2.0-only on all files
> - Link to v2: https://lore.kernel.org/netdev/20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com/
>
> Changes in v2:
> - Reduce driver verbosity to a single line on probe
> - Remove the supported board dependency
> - Move PHY management from phylib to phylink
> - Remove PHY register dumps to dmesg
> - Remove PHY specific accesses from the driver
> - Remove unneeded memory barriers
> - Remove unneeded defensive code
> - Drop LED support
> - Link to v1: https://lore.kernel.org/netdev/20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com/
>
> Regards,
>
> Jose Javier Rodriguez Barbarin (7):
>   net: z87: add the driver header
>   net: z87: add register and buffer descriptor definitions
>   net: z87: add hardware access helpers
>   net: z87: read the MAC address from EEPROM over I2C
>   net: z87: add PHY support using phylink
>   net: z87: add ethtool support
>   net: z87: introduce the MEN Z87 ethernet driver
>
>  MAINTAINERS                                   |    9 +
>  drivers/net/ethernet/Kconfig                  |    1 +
>  drivers/net/ethernet/Makefile                 |    1 +
>  drivers/net/ethernet/men/Kconfig              |   34 +
>  drivers/net/ethernet/men/Makefile             |    6 +
>  drivers/net/ethernet/men/z87/Makefile         |    8 +
>  .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
>  drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
>  drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
>  drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
>  drivers/net/ethernet/men/z87/men_z87_main.c   | 1231 +++++++++++++++++
>  drivers/net/ethernet/men/z87/men_z87_main.h   |  108 ++
>  drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
>  drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
>  drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
>  15 files changed, 2268 insertions(+)
>  create mode 100644 drivers/net/ethernet/men/Kconfig
>  create mode 100644 drivers/net/ethernet/men/Makefile
>  create mode 100644 drivers/net/ethernet/men/z87/Makefile
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h

This series fails the NIPA source_inline check by adding the inline
keyword in .c source files. Netdev prefers leaving inlining decisions in
.c files to the compiler unless there is a specific, justified reason.
Please remove unnecessary inline keywords from .c files and resend as
v4.

  patch 7/7: https://netdev-ctrl.bots.linux.dev/logs/build/1243122/15089561/source_inline/summary

-- 
pw-bot: cr
