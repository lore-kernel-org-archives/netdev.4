Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007756;
	b=s2tR6+T+sXB73LDznAActRE4aCVQWOdWKRRr1LFoYkmDTnOuQq+HYqMU21u+kbmJNixF
	 7vJarDXV+Yo6tMQk0Okgdfhe+FCvrhMc0aDH66LNjCbE+v4iCPXESlhwpo9kcjfeDsm1e
	 kbY6qH+wKroH8febeIn2Px4xjy20qWzgwIq/W12KvyN0jwOKbFWaJ4ckZNebOTzrYLOAw
	 xgAq6tZnYg/cIODOQILR9OyR/mqjvPz2Mqauk52535hXDSPEoXG7hUZMnK8c8Ggz11pGI
	 t/MgHO82jOo2uQUBx3swNSH/nvZyS83Rmb2UTtL28NsU9vpsIRNdLR0jskmrD+5IbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
	b=F+5dPipGWwWxkQLUj0lNVN6Y0YCJI6f1OHTqGvpoWMbYTYg9Dg3D/he6lerqWZ7JLUbs
	 gXrxmMKyZNaoBKJriZzFJQqk6E/3nPkYzz7h9JF6ZO1DGqo48GObBnGc7VZcINLzpNP3f
	 V2kCpyMFi4gD0Ih5jpaxpuhI8ERSQDvYhlc+YzaWPGMhbj1eyYcdSFJjr9Fp7Q8AV3uuB
	 vH2QS2AtLLoHi2sD+nyKHtqpnZAIdtbiXq0QDv7LxMrvxLy3WN/n2NXlKGt947ePVPmp4
	 C1Lqutc2rvuzlEWgy/yfYmfHjeLVCCdvcZ0kLE3T2UbGMXo35eKEn1bAup/Zl5ffI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BD1606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BD1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b45386310so619036eaf.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007755; x=1797612555; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=SvsVulEEDls4BPSJkQl3B957I2UAlIlBtUWdFfhI9+zQDI9qTjTLvYNXlxhZpF7Km/
         KJAzf2SITImixHZz/+TM3X1zaG3v21Bv2IQDfqgvRDF31sgH+wH8eFQN/3zVAqx8WGHK
         Dow91Cv2iWbOLMwOyaKWxtFLdArTUrhdCjRU3OFKuq8TU4qTJz3Tl68+ovQgtp4eRnSp
         xrVeRwk65+eIpNc/IwJAIx9Bn++T0gtkaCrFjIPg6kwpLAS7qe0LNecpg1IA37LNrhxj
         mQbNyXgizuu5Nrv+w3lX2zB/XOqyiHr6DWXQMR75Uxf+iM6yhhRBQG8Bzplp12x5ldSx
         1BbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007755; x=1797612555;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=AmmdO/XhAspTiwYmE9Az7cGNF8WZ2WgFo93N1tL2hWEQ6pzWohFEnPMZoUtF6ohJFs
         GyRvhCqbCEz0bISdQBEyikPLKXtDBBhNeph8wvooTWnkRshaCqsuQmQhHTRv3crgQ6Kw
         BqILgZ+eQuttbh8IaiulLlgrwnEqUxOf8SFOEcu+EQlwu5GeukcO5rwggcSrOqLvD8xl
         /ZZyl6e8ANNZObnWirgM8xV2hkN8NvnsbKDhaE3rfqljdt5lr0LC822RbgGS5RtKJqxl
         EWlRaX4tTExPjnMZEN8KmLvblzPz79XSr0vBEVK0Wv97H6jQLYdGItqckv527+/EzNnL
         5Qyg==
X-Forwarded-Encrypted: i=1; AL+hErGj58RuuduPIGO944uvEsUK7PGKj42wEO1cNoaQXPHN8+bEbJ6HqwlF8YQW1UFMB0TbgMUJbxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8p3rCk5eCpxUztqHPiZ/mZzuUhgJaoJc8uS7beOCxRVWx8vCt
	QuQGWELHe7Kj8eqoI0f8SSdgdGYUvEQKEDlbuXKqxMMF3nqVrt1WOmLR
X-Gm-Gg: AZFdTZdKPNQMQ+Y2tRkLD6hj2i7HLftNqfTb1SsNS1TNvXy6xBENwnIbqH6qQuJjlRa
	F8ybhtxC+OCV3KpRQxUXJqzfbLCWa2hVXPW2+XtigUoonOeBX5uhRuPd9zknhcqiePUW8EFSHNC
	pY3JXqcmj15m/LDnLs/bK6Hd1z0EEy9/bC2MkcMmzD1T6y0Xb2OTxACl5OSIQjtvGFbvn7uX5Om
	+1W0wqvbUoT5pzvB/X/KUg21VVKi/n2197f9HU9sts4NuuOkCIEBdDDytRK8jOJDlM/6V8yxG3C
	gEOtQgp1geIxVKBu0cXLaaQ+pefBJWQXiWxkguzs+bogOZAZ6JGLFcOAFl4yh6Nh3mLylCoIugL
	GeG6TzJQ6/y7ugDmtrk23UWyKKxdnDAjydp3/5nSBN+uZa/AFVUtDCT8ha/6yCbshF2qKLBMZLI
	pWyddDglDbX0kB47NJaKvUpAJKBo7cenA/NtQLXdI0WvtBPok2/8WiC1X3lBk44KGz9bS588uJo
	Ct5BXTBJPuOtJaLaOpiXbFlOoZdQMrWaTm9Ee2A38jlmFy2oVaEE7TAmXWY1/glKdRbiEJ/b7LF
	47aoCHJLloYuoxuKGhNl0lfzklePdwBFc48Odt65vY4HoYrIS+BKMvpNLjrBBZZw3rqG3RspI4v
	voYYWgt57Rl+B3URmgBvK7hno66Hx5c3NKn3GPGdBPlynYEhAYx6c4eSFYFFuIeoLSH5oawpyh7
	gCs7tEWnKk5QeJJ1rl8IcaIweRoI4Og1Xkfnu5VEM/NOPw6d2007P/ToC4KMPJ2IBVPyQrA3Lbs
	c0=
X-Received: by 2002:a05:6820:f011:b0:71b:ce33:c0aa with SMTP id 006d021491bc7-71c4cc26fe6mr2343855eaf.0.1797007755307;
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/3] net: phy: report ACx00 receive statistics
Date: Thu, 10 Dec 2026 17:17:54 -0700
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7EIBAH8FfZcBaFMgXWk+9hPPAx3WJsuynYd
 LPpu0urxqYmJFyGmfnln7mTiGPASJ5PdzLiFGIY+lyohxNxrekvSIPPNalYJTmrgMZP24VEjZs
 Zo9f2RmMyKdKJU6+FbpQCANQk719HbMK82a+kx0R7nBN5++5k5h1dWul11pqI1I6md+369Tv91
 JnQr/02xDSMty3mxDfxJ1FdSJRfjiU8SI4gvWUvlwx+PLqh23JM1Z+UqZJUZUk4baQEYMrxoyT
 20rkkCcpoY50UlXK1RThKsJO4KEmQpbOWVhswXKt/meq9VLxTnSX0mhvV1CCUOEpyL8mSJLOkG
 8RGo5LO13tpWZYv0mI4bHACAAA=
X-Change-ID: 20261024-submit-acx00-phy-stats-v1-d838f77444e8
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

This series exposes the AC200 and AC300 receive counters through
ethtool's phydev group. They show whether traffic reaches the PHY even
when the MAC driver sees no packets.

On these PHYs, RxFrames includes good frames and frames with a CRC
error. RxErrors counts the latter; RxOctets includes bytes from both.
A 64-byte frame with a bad FCS therefore adds one frame, one error
and 64 bytes. The driver samples the three hardware counters
independently. Other PHYs may exclude errored traffic from their frame
or byte counts; the ethtool documentation now explains that overlap.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Map RxFrames, RxErrors and RxOctets directly to the three ACx00
  counters, as in v1. Read each independently so a changing CRC count
  cannot prevent a frame sample.
- Document that PHY frame and byte counters may include errored traffic.
- Propagate errors when establishing the initial statistics baseline.
- Bound counter deltas by the maximum receive rate at 100 Mb/s and keep
  the last accepted baseline across implausible samples.
- Rebase onto current net-next.
- Link to v6: https://patch.msgid.link/20261116-submit-acx00-phy-stats-v1-v6-0-8feef8e76cd5@gmail.com

Changes in v6:
- Define the existing rx_bytes field to include bytes in frames with
  errors, and use it instead of adding rx_bytes_total.
- Collect Andrew's Reviewed-by for the PHY group-name correction.
- Rebase onto current net-next.
- Link to v5: https://patch.msgid.link/20261115-submit-acx00-phy-stats-v1-v5-0-ed81a7f54373@gmail.com

Changes in v5:
- Split the existing PHY statistics group-name documentation correction
  into a separate patch, following Andrew's review.
- Narrow the generic statistics addition to the inclusive receive-byte
  counter.
- Derive successful packets from a coherent packet/CRC pair and report
  them through the existing rx_packets field.
- Keep collecting CRC errors and inclusive bytes when sustained errors
  prevent a coherent pair, with separate baselines and sampling times.
- Skip invalid or unstable byte samples without discarding usable frame
  samples, retaining the measured byte modulus and sampling-gap limit.
- Rebase onto current net-next.
- Link to v4: https://patch.msgid.link/20261113-submit-acx00-phy-stats-v1-v4-0-986b8a4a1871@gmail.com

Changes in v4:
- Invalidate the ACx00 baseline before accessing counters in soft_reset,
  since phylib may already have reset the hardware before the callback.
- Start a new collection interval on resume and after gaps of at least
  320 seconds, including system sleep, preserving collected totals without
  interpreting unobserved traffic modulo the hardware counter width.
- Clarify that the byte modulus and frame-byte boundaries were measured
  on both AC200 and AC300.
- Specify matching frame-byte boundaries for both PHY byte counters and
  explain that phydev corrects the documented name of the existing group.
- Mark the DP83TG720 conversion as unsuitable for automatic stable
  selection without the new receive-total API.
- Rebase onto current net-next.
- Link to v3: https://patch.msgid.link/20261109-submit-acx00-phy-stats-v1-v3-0-fbc6327c5be4@gmail.com

Changes in v3:
- Add generic PHY receive-total packet and byte counters in a preparatory
  patch, retaining the existing successful-traffic counters and their IDs.
- Report ACx00 packet and byte totals through the new fields, leaving
  successful-only counters unset.
- Convert DP83TG720's inclusive RX packet count to the new total field.
- Bound coherent-counter sampling to three attempts and skip unstable
  snapshots without making phylib take the link down.
- Reject out-of-range byte samples before updating the hardware baseline
  or accumulated totals, retaining MDIO and page-restoration errors.
- Rebase onto current net-next.
- Link to v2: https://patch.msgid.link/20261102-submit-acx00-phy-stats-v1-v2-1-3c8a664407c1@gmail.com

Changes in v2:
- Rebase onto current net-next and repost after the merge window.
- No functional changes.
- Link to v1: https://patch.msgid.link/20261025-submit-acx00-phy-stats-v1-v1-1-d3d461e46db0@gmail.com

---
James Hilliard (3):
      docs: networking: correct the PHY statistics group name
      ethtool: document PHY-dependent receive counter coverage
      net: phy: acx00: report receive statistics

 Documentation/networking/ethtool-netlink.rst |   7 +-
 drivers/net/phy/xpowers/acx00.c              | 212 ++++++++++++++++++++++++++-
 include/linux/ethtool.h                      |   6 +-
 3 files changed, 218 insertions(+), 7 deletions(-)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261024-submit-acx00-phy-stats-v1-d838f77444e8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

