Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751043;
	b=df5ZjQwNdg4LmUwoMcSytpOoMu+nZpy60G0OA92WIbiAbF82IT1OzCMW1JkV7fCqIS5a
	 SEIrl9kihdLOa3MQpTAuUWOhwxw3aUAXO1pbh+Q5B4g/uYeLX7jH4MYQ08FlBssY+uxQp
	 dgrRA9YfmkBfxa1V/Eyf9Cb84acBjBF5h7KP2+PGh4qE4AjFPILfAq9+E1qG1wpei8s0j
	 zj0odFK7YDsrdM9+XKl8nMX3Up2iRr0l8dU+WIAj96Mf8oD7wte4urud277AI8s4dWHhA
	 +CEZ1XGCHB2JDRDV1d4c/wab19dNC0vzPxFbxQRzHxyUL7wDgsDZ/Z/bxP3I3hSWovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751043;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=a+aetSsyFp28a27shnvpfT4lDoWpeiXHXVlhlcEpsG4=;
	b=hCI4T4kg4ftCk4fsaApqGyQ62LM8NAIhxuQK+xyHg6sOguh1VaYtW+UmdzUV80HsQ8lM
	 GhcINrOiQWX1YUWTENme88ECxBIzsI1yOZ61L/HdrM8QiHHscpWP77zG68HqLUljo/vhW
	 z9dvuivXuA4dKW5zkSUlKNY5rFzWCw6S+H8TPbbSv3qU/GWdL7OVUFYTdDZMlOCFk/8y/
	 JCVjN3ly4GD1hTYb5DvHOnih+iKlN26lRc9VA+CQK3TvzmJwi/9lXJOGlQv819yppY2oc
	 8Yn9xZ6rx9uxeWgbMf1i2iUHDrTHdg9jEE3meVY5xaLu478cqcMUMuhcWVULOjAUhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=MN+TgDs0;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QcCRqfsW;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD599606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD599606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=MN+TgDs0;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QcCRqfsW
DKIM-Signature: a=rsa-sha256; b=MN+TgDs0QKysK1tVA2eruNoBFtgsgSaZLGl7OsIRtp7hZ8+UzeuVExiicbeQyz8z02X6Zhdxa13O6cY7eXvMai3rRDakLsBrZa4YZwVVPB8Ft77GmVwchZ1WlYcx9FpEvv2LEUFrxNgOqkAcxPJFWdW31wVyRJjQ4b94kZ5DQDpRacnhPuiXc/WuC/yhzHTxZq/KS82zITNpZg4wYFj1p0kfZhObshK3DLyg5ZPASyTBGJjUcv5Tl/FLqnzBhVAAfkcDlXRZUPEtaPtctA5L2cIOk12Lh3X/Pg4+WrZCyDLjZkUgs/hBZs90HjaK6Ee1Fs3WrwcgRgPYs3Mhl6RY7A==; s=purelymail1; d=c127.dev; v=1; bh=uA2H5kFVecr36dSyam6OYdMBZ3b2iD+w/2CGg0gn23w=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=QcCRqfsWfREuKg/sc38Kh2vH/iaFkokvu2hwmPaXzonUug34+t5jj7x13kZMIDQCgOy9D6Az1cGEEkSEVZZyszHkKxysAowr36Us+FX0nkmUX7I3BQNnbmR0V/hMIW4B0w+H7bzPyA7OXiXayUtT39EYdnWG4bsNLd5o48UAUHGqshslYiW/qI971ooaiJ2Imz6LqCNAedVjbBCeHGBIZJ3wSG3KBfJBNGBWzzXDuoTJL1wtu+X4KV1MwDHtl8MrFcxz43VyeD0vTqrfYQ9r1UotO5dIN2m7CAGZ6GvwzoIx3SVwgpH0pCwEnjhVA4jMOXWNHRcLF3pNRxF2bZ2qhg==; s=purelymail1; d=purelymail.com; v=1; bh=uA2H5kFVecr36dSyam6OYdMBZ3b2iD+w/2CGg0gn23w=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -442857657;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 17:30:15 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next v2 0/3] net: stmmac: reduce DMA interrupt latency on YT6801
Date: Tue,  8 Dec 2026 12:30:08 -0500
Message-ID: <20261208173011.28240-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

On the Motorcomm YT6801 (dwmac-motorcomm), an RX or TX completion that
happens while stmmac has the DMA channel interrupt masked for NAPI does
not raise a new MSI when it is unmasked. The glue's 200 us interrupt
moderation adds to the delay. At high packet rates the RX ring
overflows. With the series, ping RTT to a peer one routed hop away
goes from 0.82-0.86 to 0.60-0.66 ms and 64-byte UDP RX loss from
0.65-1.60 % to 0.01-0.06 %, with more interrupts. Patch 3 has the full numb=
ers.

Patch 1 stops dwmac4 from reporting TBU as TX work, as commit
305deb54c6c2 ("net: stmmac: xgmac: do not treat TBU as a TX event")
did for xgmac.

Patch 2 adds an opt-in flag to mask the per-channel MSI vector during
NAPI instead of the DMA channel interrupt, as the vendor driver does,
so the irq core resends an event raised meanwhile. Patch 3 sets it for
the YT6801 with MSI-X and turns the glue moderation off. Neither change
is enough alone.

An alternative, keeping the DMA mask and rechecking RI/TI after
unmasking, performed the same, but needed a new DMA op, an MMIO read on
every unmask and about 2000 extra acknowledges/s under UDP TX.

Only the YT6801 is known to need this. I have no other multi-MSI
dwmac4 hardware (dwmac-intel, dwmac-loongson), so only dwmac-motorcomm
sets the flag. On an affected device, bpftrace shows gaps over 2 ms
between stmmac_napi_poll_tx() calls during a 64-byte UDP TX flood.

Tested on an Orange Pi 5 Pro (RK3588S, YT6801 on PCIe 2.0 x1) with the
series backported to 7.3.6. Build tested each patch with W=3D1 at
net-next 32f501970f1d.

Changes in v2:
- Set STMMAC_FLAG_NAPI_MASK_MSI_VEC only with CONFIG_HARDIRQS_SW_RESEND,
  and keep INT_MODERATION at 200 us without it. Pointed out by Sashiko.
- Leave TIE alone in stmmac_tx_timer() while the TX vector is masked.
  Pointed out by Sashiko.
- Add 64-byte UDP TX to the single-MSI table in patch 3. Pointed out by
  Sashiko.
- Limit the napi_disable() note in patch 2 to the paths it covers.
  Pointed out by Sashiko.
v1: https://lore.kernel.org/netdev/20261204203130.287919-1-contact@c127.dev=
/

Johan Alvarado (3):
  net: stmmac: dwmac4: do not treat TBU as a TX event
  net: stmmac: add an opt-in MSI vector mask for NAPI
  net: stmmac: motorcomm: mask the MSI vector during NAPI

 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c |  18 ++-
 .../net/ethernet/stmicro/stmmac/dwmac4_lib.c  |   2 -
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |   3 +
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 112 ++++++++++++++++--
 include/linux/stmmac.h                        |   1 +
 5 files changed, 122 insertions(+), 14 deletions(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
--=20
2.56.1

