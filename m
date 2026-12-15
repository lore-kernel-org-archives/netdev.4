Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309176;
	b=wOJNc0wNMMvoJzKMIYLgfAAr6YtK77T9/GYSRYJqNuqAp40QWaafG2eo3b1auVKRw7V7
	 3hg8clopNFwOQoKHD4IdKrFtVF+WmA0sbhrbMUq9oVMhPll2xy2ljZ0UHwnDrDJLeatYV
	 s0AuTRnCZBzbUg2XOrbVbwTN6vnkVk5pYH+1uuVsn2CTImUx4MjRhFLO1/ZC7io76BSaQ
	 0pRFACaN1L+MqYHubttWhBB5DuyNh6IQATXBEFaguY076li3nNusG8bT7wAOpw7ycvux4
	 9TQIkMvu1rb0ma56VoZCXylce0H/M4b6loKrvC/XhRt0igSfrJQGEgYZaD3RK5CtdbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ephL36HrvszIm2+6ccikH+1mX6IoGIuGllMPQWXJD54=;
	b=tgI2UKDb/qiV56ZQTvfvcnizHaxanQ3vS24W0xCSiZGIjq/twfqPmqGibhqtgyuQ122A
	 khUqL0xUh4mWTlhQB/G9Xhd6kjl2yhs1NNJZWEIP/3DUPQssiLUrRfJ2EvIBA6lQFa38z
	 eX896HS5STE8pDMJ2C7Z2jtOXTHAbMKYtDVyikg/ZSXdf3HpnK3l/VUGP6JVd+4izyKAF
	 hX/IdkLvaa5PDTXjAzA7RN5+grR9aEnRwMa6WQYPLl3GaknrDHQCOQBUW+RR+3+7dw42D
	 yeO9oOy/6KNSXzYBnsZVuxZ8YwFTp86MoAb4G9shJyE19gwJYF/J8z8fZLXA8JmW4KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lHQ8ZPUV;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F2C606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F2C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lHQ8ZPUV
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92135a58c91so7966586d6.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797309174; x=1797913974; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ephL36HrvszIm2+6ccikH+1mX6IoGIuGllMPQWXJD54=;
        b=lHQ8ZPUVcfsDLq4o0sP6KZM1nNhvp+BFLFxQfKskIYc/gnnarkUhOdiRI50clrySnF
         6BihAMoW4MItbQ544jO3QIPuGPkhvcBanwxQDG3Eug+GS+Yq/2IrfflG1twDGz0+Q7Ug
         Ha24zE88PrUWBUaJ6qivgbeKnU8cw6w/ACX/K+bXpQ96M81ISdrkeWc2tKxa2HrP2tgg
         r75piKvgb5MNQisXoMpux4WRgQTYMX2OI6Tljuh3dk7OM+uuP5k7b01jf0zILlbJgdpV
         a99N83CR/zgYRfycUrzilieIEAO9EFofMttoC1b9r0v4MUuhKzuFJZyJufO/BWOAhyDZ
         hJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309174; x=1797913974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ephL36HrvszIm2+6ccikH+1mX6IoGIuGllMPQWXJD54=;
        b=gbizDMxPm9ZKEUMTsC5S1ubf2fDzLt8zWPzWywf7ppEkJ3+Y/EVFq1JDM0ftkGBfKC
         WqJuIbtefSYTN2QJ5cCDxIipyKSHXgeUoIiGxhzJNp/uX58gZC5Rnxq1y4OmgagV8DWL
         J6Zsa4UQNPvXTmJzPCrnKJQp6OYxYgrH4JR+im52XI4Ms0L7LFEm0XD4+sTkpEbRBkpd
         Iv9SkAN5b8YegJeZL6Bct2T4CLZIk4K7p/Z5TfwQKSKCntBQXpxNBNv4ecdGEKwhllkI
         NEAr6+8adRKv6CGZTX+vqrgJnJOpQa1uCRCEu/SXjlqSWlZVZf0ABNBBJL3qdZGqbVel
         UMDQ==
X-Forwarded-Encrypted: i=1; AL+hErHPd1yTO5lwVASprTmozQnAGwYoWut2ZIl6bwpRaUSC9e7mxqReKl8vX+9gV36Igr8LJry/sP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o7j8RNC/pTJ1qDoWFvwTbZn/KBKaYS7bNSVUqILeKZkdoiTZ/
	cvgvW94UIgeku67iuM5eC9UCW1XD9gttrTUnOydLgYbuXdmCK7utv2laSjSBA08XqqX6cUJSvvH
	IgVmHMUuMlA==
X-Received: from qtbne27.prod.google.com ([2002:a05:622a:831b:b0:55c:e527:e0c4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:290:b0:536:691f:b7a7
 with SMTP id d75a77b69052e-5602fde2f26mr17003771cf.29.1797309174049; Mon, 14
 Dec 2026 20:32:54 -0800 (PST)
Date: Mon, 14 Dec 2026 23:32:53 -0500
In-Reply-To: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
Message-ID: <willemb.b28a4a925e08@google.com>
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
From: Willem de Bruijn <willemb@google.com>
To: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net, 
	Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>
Cc: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Florian Fainelli <f.fainelli@gmail.com>, 
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Maxime Chevallier (Netdev Foundation) wrote:
> Hi everyone,
> 
> As part of the Netdev Foundation effort to increase the ethtool test
> coverage, here's a first version for an EEE kselftest.
> 
> The code's already ready in patches 1 and 2, but the test logic is
> described below, more readable that python code or a mix of unfinished
> code and comments, let me know how this works compared to the Pause test
> methodology.
> 
> As a reminder, EEE, or Energy Efficient Ethernet, is described in the
> 802.3 clause 78 standard, a.k.a. 802.3az . It describes the mechanism in
> which 2 connected peers over BaseT can enter a low-power mode while
> keeping the link established through the use of the LPI (Low Power Idle)
> mode.
> 
> MAC can assert LPI after a configurable amount of time (lpi timer),
> telling the PHY to send a signal to the LP, telling it that it enters
> LPI. The PHY then shutsdown some of its transceiver circuitry.
> 
> When a frame needs to be sent, LPI is deasserted, the PHY sends a wake
> signal to the LP, and traffic resumes.
> 
> This is a mecanism that has proven to be pretty tricky to get right in
> drivers, as it involves both the MAC and the PHY. It's negotiated with
> the link partner, and actually only really works if negotiated.
> 
> The ethtool API is:
> 
>  - "ethtool --show-eee" and "--set-eee" is the main API, it allows
>    getting and setting
> 
>   - The supported (RO) and advertised EEE modes
>   - The "eee" mode : Do we enable or disable EEE
>   - The "active" status (RO) : Did we negociate and are we using EEE
>   - The "tx-lpi" status: Do we assert LPI on TX or not
>   - The "tx-timer": The idle time after which we assert LPI
> 
> The ML has been browsed over the past 3 years (I used an LLM to assist
> in looking through that enourmous amount of data), and the common issues
> found in drivers are :
> 
>  - The MAC manages its own "eee", "active" and "tx-lpi" state, instead
>    of relying on phylib/phylink. This can cause weird discrepancies such
>    as EEE modes being advertised while EEE is disabled.
> 
>  - LPI being enabled by default, instead of relying on the aneg result
> 
>  - Reporting the actual EEE status instead of the user intent. As with
>    Pause, EEE is negotiated and the negotiation result isn't always what
>    the user asks for. non-phylink drivers tend to fall into that
>    category a lot.
> 
>  - Sometimes the PHY driver is buggy, but that's mostly because the
>    values reported by HW don't match what the PHY actually advertises.
> 
> I've therefore written the following tests. Sorry for using a
> click-baity sentence, but the last one is the one that worries me the
> most, it'll surprise you xD
> 
> None of the tests actually send traffic through the link, we don't
> validate that LPI is actually entered.
> 
> Test specification
> ==================
> 
> Both ends are read and configured with the "ethtool" command, we don't
> use the netlink or ioctl interfaces directly from the selftest.
> 
> "Local device" is the interface under test, "peer" is the remote interface.
> 
> Common setup for all tests, restored when the test ends :
> 
>  - Local : skip if EEE can't be read, or if no EEE mode is supported.
>    Interface admin up, link autoneg on if supported, carrier on.
> 
>  - Peer, for the tests that need it : interface admin up, link autoneg on
>    if supported. Skip if the peer isn't directly connected, if either end
>    doesn't support link autoneg, or if the peer doesn't support EEE.
>    EEE is enabled on the peer.
> 
> 1: eee_test_supported
>   Needs : local EEE support
>   Checks : every supported EEE mode is a supported linkmode.
> 
> 2: eee_test_advertised
>   Needs : local EEE support
>   Checks : every advertised EEE mode is a supported EEE mode.
> 
> 3: eee_test_active
>   Needs : local EEE, local device reports the LP's advertising (else skip)
>   Checks : EEE is active if and only if 'eee' is on, link autoneg is on,
>   and both ends advertise an EEE mode for the current speed, full duplex.
> 
> 4: eee_test_set_param, for each of eee on/off x tx-lpi on/off
>   Needs : local EEE. Skip if the device refuses the setting.
>   Steps : set 'eee', then set 'tx-lpi'.
>   Checks :
>    - 'eee' and 'tx-lpi' read back as configured
>    - tx-timer is unchanged (when tx-lpi is on before and after)
>    - the advertised EEE modes are unchanged
>    - EEE isn't active when 'eee' is off
> 
> 5: eee_test_advertise
>   Needs : local EEE support, peer that repots what's advertised
>   Steps : for each supported EEE mode, set 'eee on' and advertise that
>   mode only.
>   Checks, for each mode :
>    - the local device reads back that mode only as advertised
>    - the peer sees no EEE mode other than that one, and sees it if it
>      supports it
>    - the local device sees the EEE modes the peer advertises, limited to
>      the modes the local device supports (not run if the peer reports no
>      advertised EEE mode)
> 
> 6: eee_test_advertise_disabled
>   Needs : peer reports the LP's advertising (else skip)
>   Steps : set 'eee off' if the local device supports EEE, otherwise leave
>   it as it is.
>   Checks : the peer sees no EEE mode from the local device.
> 
> 7: eee_test_autoneg_resolution
>   Needs : local EEE, peer, an EEE mode supported by both ends at the
>   current speed (else skip)
>   Steps and checks :
>    1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
>       -> EEE is active
>    2. Set 'eee off' on the peer
>       -> EEE isn't active
>       -> the local device sees no EEE mode from the peer
>       -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
>          unchanged
>    3. Set 'eee on' on the peer
>       -> EEE is active
> 
> 8: eee_test_forced_link
>   Needs : local EEE, peer, an EEE mode supported by both ends at the
>   current speed (else skip). Skip if the link can't be forced, or doesn't
>   come up when forced.
>   Steps and checks :
>    1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
>       -> EEE is active
>    2. Set link autoneg off on both ends, at the current speed and duplex
>       -> EEE isn't active
>       -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
>          unchanged
>    3. Set link autoneg on on both ends
>       -> EEE is active
> 
> This test (test 8) currently fails on all devices that use phylink, as
> when we use forced link settings (so, disable aneg), EEE stays active.
> This may be a misunderstanding of 802.3 C78 from my side, but to me with
> aneg off, we shouldn't be able to do EEE.
> 
> About the code, I tried to resist the urge from doing library stuff, but
> we reuse quite a lot of stuff from the Pause tests, and we even rely on
> the V2 of partner detection [1].
> 
> Patch 2 is the implem, I'm still bad at writing readable python
> apparently, or it's just the language ?
> 
> This has been tested on the stmmac CI + a bunch of other, and the main
> point is teh test 8 that fails pretty much everywhere...
> 
> Thanks,
> 
> Maxime
> 
> [1]: https://lore.kernel.org/r/20261128101725.17398-1-maxime.chevallier@bootlin.com
> 
> Maxime Chevallier (Netdev Foundation) (2):
>   selftests: drv-net: Move the link helpers to the hw library
>   selftests: drv-net: Introduce a selftest for ethtool EEE
> 
>  .../testing/selftests/drivers/net/hw/Makefile |   1 +
>  tools/testing/selftests/drivers/net/hw/eee.py | 553 ++++++++++++++++++
>  .../drivers/net/hw/lib/py/__init__.py         |  10 +-
>  .../selftests/drivers/net/hw/lib/py/link.py   | 143 +++++
>  .../testing/selftests/drivers/net/hw/pause.py | 127 +---
>  5 files changed, 710 insertions(+), 124 deletions(-)
>  create mode 100755 tools/testing/selftests/drivers/net/hw/eee.py
>  create mode 100644 tools/testing/selftests/drivers/net/hw/lib/py/link.py
> 
> -- 
> 2.56.1
> 

This series failed to apply on current net-next; please rebase and repost
as v2.

pw-bot: cr
