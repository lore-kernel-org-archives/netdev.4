Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542979;
	b=aDnvyc6gxPYFWRmqBD/kenXMMY5kmL5qR1t5X4PX2/j6RsMWpRtfkw7crU5K1O1rUKcT
	 0kW+OE2pwQwsn0v3BBAXl8IGBVdxy1MBauos8a9v+zcGstgMhkEv+Ln/SZ7LjmNWrfXXr
	 T6HBHpS1LZrQNxD8zo1mRGjmXsbZyCcAIlOjPU3prXHSzmnxoKfXC86vmQs8ByzkH2OCo
	 tVJtC6x+bJHqsMq4wutWA3IEfMJysK0V7K4IN8ZDHw8kEnYrpHEu5aO9ztwNa8Qi6cNNF
	 CjbNion+xcBp/oq2582fGLc5yYu5yAsMRd2Au7Bk3AUYY6ovXFpIs+vouCw+CL9Ea7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542979;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GGsgwI7hc8s6Q8EnqngcWbN3P0JVGB0NMBN5w3uAKLY=;
	b=Psi/nbDGKkaYj4LFgpAoPMRpnvlmoKlaArf4sPxBoByB3cGbY1bOu7Ixsr96yBpq608J
	 c9xWtmbB/6F+usdQhq6L81mytorcoTgemQsAUZsWhDJFXK5lA2C7IigF36gphqoLMt3Nv
	 OJ3sYiUrJSMos3tAQ+p5LV5bjkAft7RtNBtpDX3Q8ccjUz3feJgLVj3nvYLFc+w5jtFQu
	 3Dhje3/H8FxoJOjhKbpTHILPgge04IyqjGGmxikgG8TRP9P1EhedApXqoQJ7hWM2/UnDP
	 FzR5Dg/JG3RoVaQXpXl9IYrISmK/B+9ytFFw3pYsmFwRGkWjgYS4qvR0am2evv7ghmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiI0mKuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA57606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiI0mKuJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797542979;
	b=DHFu64Ip6gh87evZmrGZUFofIcKOOTTK6AuMMJn4nacu7hwcRE0MdqYSX0XdHFEtc2nS
	 ADoTWHfb+cc8zD9HnuO72otGPzoH1PAd9v63v7aR2oyfjkOiU/ukXosPq8a3q1EvGkgAj
	 hkJESAI3d9im+bywRtkvuGQwGSBx/GsVHuzgmBE8/GsvbKghd8iHbX/lgyJL1o74XaCgn
	 4zxWI6J43pXhctk1Dy8waK1JTv6+NWiUT2tka5B2h8DL9D5EVRkapDe96E9KQ/8z1l8In
	 bYRnZVx7PXJSTCA9sqc8SJZtS4/B1vUUDSe+zePmuP7HwLhJYpvjtO2xHE3ThQ1XRHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542979;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GGsgwI7hc8s6Q8EnqngcWbN3P0JVGB0NMBN5w3uAKLY=;
	b=VdszYkVLrWa6wz9658mNFlU4k3dF+WE+Z6Q7lIQ+LGEqp8ls1ChYsYtZ9ZwIO8i2uYhu
	 gbwmYYSvrSokDNgeQIbwaDXkfoypolyyTeDKoCZH1n2EncD0CJHamMkd+sTp9CXd3hva7
	 PSxjJsug4jZVMnU+f3/Wxq8pUxxSbg2mYzMddkgOImr3vEZO5JQ0X3b84z7qOZpqu1R4l
	 9Yh31Wo29ViFaKolYk/PtSE3wzxVWn2AtzDm5ZfK8lCRVedlzwwkiEN50MDefaIYezOAq
	 IvIaqkPLz5JWSJho7nLzvxA7rmgjnzCFLcQl+4Qiz7z4z7llJtCi/wrVhKFV/VAEAyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECAFE1F000DC;
	Thu, 17 Dec 2026 21:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542979;
	bh=GGsgwI7hc8s6Q8EnqngcWbN3P0JVGB0NMBN5w3uAKLY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OiI0mKuJtaIMEuZYoJwFySg7clD485AwBojsg/xhMBi7iu6GQYd7lPcqkrJxERul9
	 SM5awaCxWOcsBSxjG8YNXkTseQnpTSvhf0yxKKaFlU970/9nWJFJYxlASnn5kxfxJ9
	 zaR4n7Z+Mo8/85KRujl8/GJ2cB/lj3w6E92GNJ1W2knHDZ99LOD3cUv56DRJOLk6NU
	 q/cZInsWxxCVzzof/+bzMQOk2Y4+hmPXgE5K/hwUlGhGq7BZp5D5iWFhjIWxsH6qbj
	 RvOyTnxA8lQPS5y/eLGnAv+Ad3wCzuVuOz1ZBjBBHTW9cFbbjAGge7qTHx1EydzjIv
	 YcEEwnGbwWOhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B58C412B8;
	Thu, 17 Dec 2026 21:29:38 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH net 0/3] net: xgene: Fix three MDIO bus and PHY
 registration error paths
Date: Thu, 17 Dec 2026 15:29:36 -0600
Message-Id: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAEBUJGsC/yWMwQqDMBAFf0XeuQGzglv6K6UHE1fdtqQlMSKI/
 25ajzMwsyFJVEm4VRuiLJr0EwrYSwU/dWEUo31hUE2tJcvm5fJo3nTl1lDX1N4xN9wLSvCNMuj
 6n90RZMbjlCm7p/j5t8G+H74iLpFzAAAA
X-Change-ID: 20261217-kbug-l2876-2a30cb7737de
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797542976; l=1422;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=cIZ0CLdgnBllktJ+5wb48bRd0dw4YOj0gb716z2J6Ak=;
 b=Uo6AvGL3kktE/77aS5eltoQAO6g4UUC62d4MREno7Pe5RXcjxhO/m27DnunMeERb26ksEL0jC
 G+GPjs1nIuKAL7PHGKMRhHHXhQkWn3dL/kE+QIN9oz1YHaTzkLbwNdX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

The probe error path of the X-Gene ethernet driver calls
xgene_enet_mdio_remove() with a NULL MDIO bus (patch 1).
xgene_mdiobus_register() leaves the bus registered on the two error
returns that follow mdiobus_register(), while its caller only calls
mdiobus_free() (patch 2). xgene_enet_phy_register() returns a freed
phy_device when phy_device_register() fails (patch 3).

The patches are ordered so that each failure ends in a path that an
earlier patch has fixed.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/apm/xgene/xgene_enet_hw.o
  drivers/net/mdio/mdio-xgene.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (3):
      net: xgene: Check for a NULL MDIO bus in xgene_enet_mdio_remove()
      net: xgene: Unregister the MDIO bus on xgene_mdiobus_register() errors
      net: mdio: xgene: Return NULL when PHY registration fails

 drivers/net/ethernet/apm/xgene/xgene_enet_hw.c | 11 +++++++++--
 drivers/net/mdio/mdio-xgene.c                  |  4 +++-
 2 files changed, 12 insertions(+), 3 deletions(-)
---
base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
change-id: 20261217-kbug-l2876-2a30cb7737de

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


