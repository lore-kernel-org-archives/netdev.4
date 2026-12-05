Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435481;
	b=ysY6f55/tMc/vUg+kjJYtp14AsinlU8g8HeI95kPOIvMvBBkTwSTLLi0mr9N13B26fju
	 jmBCj6lChWpVBF00xI5pG5w5C8q4UqSzEJUkQR8C4JHomfnmzizEF5orIhsSYvMnNJ4Ot
	 b7epwwdohvgWHy/pReBLUUgDMK/uaCXI01ll1nPKw9ifs6/l7EISjPfx8besWlpwJqR3+
	 GrM2hvC1D5yvmXOXvgr2SS+KWAfolT5NwpxwsQLhhTlaI4f9OZ3bRLC2349s69TUpVqBu
	 qwKcYTq4itd2UUcHU0UFgl1ySvCGlcXvlpixU2IhbehSMrpL3ez9GaprkcFmP6Q94jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435481;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/klYy+eQgCQHGJvrRaiLK2Gf4SxOJd9VJqk7jYIqYSc=;
	b=R2pX4OoFZo/brRMNwsb+/nmtfucdWCcktn51GmJRxOkyLfBgH9VofwGQtt6HaYFZBsdI
	 Az9x6wv5GwXS6of5qFc/a6m6LMiriwN/NHGyWSeskfXtxzgSeqWnNRkMEBznD3mmk7o8I
	 ILu+/Qn93kziLQLQjt2mui4mV7rm6x8LHnat/wAFzaQPgdTt8fIwkjNU41kRUN1V4w3t+
	 +hXKUHWju3KELuXhfT0oQ34LsNzxdQtssdHiMwt1rY9RnfUubBn0PgtvOPZd9hhtEqn18
	 +FXll2FsQIQZAXzRMJwGKefeT8sNEfOQytswlGlXTzYYmBsmMVZ3U0gnFo5FHEpHHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=rk5Cwrqr;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=WEhrDby0;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AF606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=rk5Cwrqr;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=WEhrDby0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435478;
	bh=h05EhROfLAbrVmxlqdvPQTh91ZW1lntAilJYzyCvuTc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rk5CwrqrumyDPH77tCeZ258vOB0vqp5Pv/w1kQ2+kzIxajoOaIsXY3PnVcDH00y4L
	 64y25LxtLzhuDUZRQWvRWzMHLf9PYI8PjogXLzFaKGI28QaiDDalxAiF5Z8E/7Tpu1
	 9nTMsk5edHCAT95V2Bg0QbESx5ryTiPNdmG+u5PDElZBiNNoDuNcODI5Yd169ZGeic
	 3U0GEfTiOThRhVyaFxWS9IvifVx5jl0xyFJ7FH71vrr6OtjnZtZZU6OBLB6HbummXh
	 lgJpUDq2ykpAEVZF3U7xL8aQ8dLrScefSFIEMY3PXOMXXCwxrXq55eZgFwjx4YPJjE
	 3Pg1JStkHPRSA==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id hKWQI+OVS7ai2PbwrQlSNg
  for <netdev@vger.kernel.org>;
  Sat, 05 Dec 2026 01:51:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435478; bh=h05EhROfLAbrVmxlqdvPQTh91ZW1lntAilJYzyCvuTc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=WEhrDby0GZdefzzz0CDGjW86RnYCBZFH/ej1aUo+FxeWs0U+xyRoCoSQbst10ftIK
	 +p2Yvw50kmW4T1KpEcl90Mw/fFUy2BWEIfONyfNH9XUK9zIpbdSK3v+SLpe6jq7Hhk
	 y4qAOx7ggO8wP6NzFpYstXgZO4JdfrA4oPscecqLY/+rRUhVYwu74o71ANvVFp6ajk
	 boZN7HCMrvgm34o7D3GqzoPWWWBDLw7/d5Kt1BNLBbmPl728jujLI0LjG7TCdUxKJR
	 xj9mZbd7ybP8jGWHfP/bUFoZ8aiwp1RfRTNDhl9UexlG6DYkemTT6hU8nZ7Zuz3Wiu
	 GBKaH4yzPrhGw==
X-Session-ID: hya1PEyfT6Gx2lw52dZapQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sqnmFAMlFqJZ+Hm/Fqgq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id hya1PEyfT6Gx2lw52dZapQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:51:18 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Radu Pirea <radu-nicolae.pirea@oss.nxp.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] macsec: reject lower device type changes
Date: Sat,  5 Dec 2026 10:51:17 +0900
Message-ID: <179643369147.1996725.4430652842052899369@skku.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

MACsec devices require Ethernet lower devices for their entire lifetime,
but a stacked lower device can change its type after a MACsec device is
attached. If the lower device gains a longer address,
macsec_set_mac_address() passes its six-byte old_addr buffer to
dev_uc_del(), whose lookup uses the lower device addr_len and reads beyond
the stack buffer.

Commit b06d072ccc4b ("macsec: restrict to ethernet devices") established
the Ethernet-only invariant at device creation without preventing later
lower-device type changes. Commit 25a00d0cd691 ("net: macsec: revert the
MAC address if mdo_upd_secy fails") added the six-byte saved address that
makes a violation of the invariant visible as a stack out-of-bounds read.

Reject NETDEV_PRE_TYPE_CHANGE while MACsec devices are attached, as macvlan
and ipvlan do for their lower devices.

Fixes: b06d072ccc4b ("macsec: restrict to ethernet devices")
Fixes: 25a00d0cd691 ("net: macsec: revert the MAC address if mdo_upd_secy fails")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Add b06d072ccc4b as the origin of the lifetime Ethernet-only invariant
  and retain 25a00d0cd691 for the visible stack-buffer symptom. This
  addresses the Sashiko AI review:
  https://lore.kernel.org/all/179642018292.3146.12819606039816109021@kernel.org/

v1: https://lore.kernel.org/all/179633073717.3973710.645966213375260560@skku.edu/

This issue was found by an LLM-guided test generator.
A reproducer is available on request.

Reproduced on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN); the
patch was tested against net (90ae4042bd9f).

 drivers/net/macsec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 240ba0ae07d1..5dd6f18cd186 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -4508,6 +4508,8 @@ static int macsec_notify(struct notifier_block *this, unsigned long event,
 	rxd = macsec_data_rtnl(real_dev);
 
 	switch (event) {
+	case NETDEV_PRE_TYPE_CHANGE:
+		return NOTIFY_BAD;
 	case NETDEV_DOWN:
 	case NETDEV_UP:
 	case NETDEV_CHANGE:
-- 
2.43.0

