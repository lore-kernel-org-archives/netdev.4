Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689566;
	b=vIdowh/0aA0QJWini2h7W5lmiIrpVuKoHNEt4Wj7j1xpaZ+g55YD3kzBvCURwYpY1YS8
	 32oLMeKnrTtYAepWMDDOE4Jtl+F4M+rOY4ZcRnfqTORC41WLQ/Y2109Zkix9PAZnujDLf
	 KL/Bl4Rqm0ZE32q16Kmfj5Z+NwWeN6klPZNHmTvTpLaTZ5XxBOnoYL7J32kVW/4wcbgI7
	 O77IP3USWWgWDtjqcxkyu7f7lLrmgndfVQ5GxO9XjREdEKTzW4nrrBQ+TrheqRuUGCX/R
	 0lP0KDWHFfKEk5hBHIsT2FR/mXZMR0glwYQWq7L+hdiaUCqMBroL3UlXtXRmvKcjgkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689566;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zX749uxSSDEU2AIXS654SodxhoVXtc8OKp5GQPcwHAM=;
	b=zykv/dPOjLTWNygh+MwAmDy5GXYNWs9/KTN/3H/HHhplag/NA9/PFOsbyqZPUyeUV1py
	 uqvuinww6FomN1969Mm/MhNGA6OgvCJvB9U8jrjiIRnAIDI0TtWNwdYQgKAjbUeECBaP8
	 CBZ9y1OmfqKMrnOX5Snzx4m1oNuaoSsFljX+uzuJh/r9gz6E86BAUOhfvmDeBlezSjjEE
	 Ec4IXeSmAohzZcnpW7VoJw80RplPt7nSsfye8Npa1dwObXHqZBZkH2VdEUk2D6MP55ien
	 PQpTqNxB2ybyNMCCHDIHd+n0Zes1Yw/oYpT6vjn2fNqivtDBwmtImrdbn71u7BQF82w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2+UBmZV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B114606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2+UBmZV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689566;
	b=TqLWv7+SmiJ0yMVS5caq17QE5EZaOFstOJP1srkjU/+UZ2LyeKNm5+vPP786rm3r1FTa
	 MRg7da9gj79KxMxc+EZMeO7sNXCLHxFUkpgX2cx3E2FGFG3LTsPNZq0oTpEOxHRy5a6Lo
	 Mk0+LLzqUtNEp96z39YQ7V9mAtMNGkcNjmPBQqc/qDejQyqVmh4SfX/sYAwIW+SRpvBA8
	 CpRg4RzizPgTdxwY2qYX/zCQqbESc1YE//bTcLwXWNCa52AEEakfDN2TJomZb8RXTQaqA
	 cC1HaI4fC4WundNbc4fFqXki4SJA+vSgDcs+tAWOkaIj+NxdtO1F/WZM7hjcbZ+GwPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689566;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zX749uxSSDEU2AIXS654SodxhoVXtc8OKp5GQPcwHAM=;
	b=xe3N9NIrSOyzA0X++a38IVkedNIRsVpowm/cQrwmIa7Csx9Q8ho0YoGHh1rEWG/7kPnn
	 wVPHCCXCEMlD8Fe/dNtdRk+nUSxbQKl40r9/oZbjnN5Zyy6eqybah6wnB+qqCslh9mdQ2
	 /ARASdoLhOgYH1X1lU/WZGaz2Knus91rqQ7U3ts4wKO71MqJAUEsx+30R6ELzZcoU+FsO
	 U83tSCsFHXbQvVHHuezspHGELCd1tBq3MZygLSPyLAqotuXBnwoJZkPWZ4aIYr2JFR8GV
	 X6jaoKMtPMrt8AJo0a4WY/YddOFTrtSXcrPZPwURMpq3QA31vbKwjX7HdX1WWuynovg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88F091F000DC;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689566;
	bh=zX749uxSSDEU2AIXS654SodxhoVXtc8OKp5GQPcwHAM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z2+UBmZVmbHERdbI7Hn0x66TYaWAOH3NbqN2BMnmdK/d3gDwnM/89HRhzZrR0BmDs
	 AXVk08C/eBte7zTuv7ZHmFcseHBzxIM9ieZEU6pnOc5+LgPvrs9NSp677rnO+EvLVO
	 3pnrkfTvhqmq4icMxk/PfEla1sf4djJjKv2o4PLuyp8G4zb32ZcXtVa+0zoENjEU6V
	 MC2Cm903alzLKINQFcKAtbJcYyjFNegTs4irGOMNWX7vK4SDAGX9r6crv+C/wXyfon
	 kqN2OZlY0o5C0obHuFAQlCRd3S21GH4L0lDVeKRPZXY+uu/fQ9dAeoJ6GiEIi3ZgfB
	 +XznCdK1Qe6mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C77E58D48;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH net v3 0/3] net: xgene: Fix three MDIO bus and PHY
 registration error paths
Date: Wed, 30 Dec 2026 21:59:24 -0600
Message-Id: <20261230-kbug-l2876-v3-0-7708486d51db@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIABzTNWsC/22NQQ6CMBREr0K6toa2QK0r72FcFPqBr6SYFhoN4
 e6WulHjcibz3izEg0Pw5JgtxEFAj6ONQewy0vTadkDRxEx4zivGmaS3eu7owA+yolyLvKmlFNI
 AicDdQYuPJDsTCxO5vEs/11dopk2zzXr00+ie6TKwNP5nD4zm1KhCF0qLUrHyhMOAdkS/BzMnd
 +AfNGdfNI80ayNrWlXnoH7odV1f+CQLcvwAAAA=
X-Change-ID: 20261217-kbug-l2876-2a30cb7737de
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, Andrew Lunn <andrew@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689564; l=2077;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=5qk55wycTuId7x6d5XzRkjw/ONMHbkaqAcmRbwbVL9k=;
 b=v5LAFiryuZ/HXimg+1Q32BZc1gL2IYUl7B/xtk84iBdE63si5M2eaa/DcM8mHUqVv5KfO52QJ
 XAWNKsyZ862BzqnPMdMcyRX2TiqEvWDT5qnB/k33ImSJdlnhonH9E5a
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

The probe error path of the X-Gene ethernet driver calls
xgene_enet_mdio_remove() when the MDIO bus was never set up, with a
NULL bus pointer (patch 1). xgene_mdiobus_register() leaves the bus
registered on the two error returns that follow mdiobus_register(),
while its caller only calls mdiobus_free() (patch 2).
xgene_enet_phy_register() returns a freed phy_device when
phy_device_register() fails (patch 3).

Patch 3 turns a failed PHY registration into an error return of
xgene_mdiobus_register() and xgene_enet_mdio_config(), so the fixes
for those two error paths come first.

Changes in v3:
- Rebased on net (context change from commit 093f2c353462); no
  functional change.
- v2: https://lore.kernel.org/all/20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu/

Changes in v2:
- 1/3: fix the probe error labels instead of a NULL check (Andrew)
- 2/3: read the PHY address before mdiobus_register() (Andrew)
- 3/3: add Andrew's Reviewed-by
- v1: https://lore.kernel.org/all/20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/apm/xgene/xgene_enet_hw.o
  drivers/net/ethernet/apm/xgene/xgene_enet_main.o
  drivers/net/mdio/mdio-xgene.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (3):
      net: xgene: Remove the MDIO bus in probe only after it was set up
      net: xgene: Do not leave the MDIO bus registered on errors
      net: mdio: xgene: Return NULL when PHY registration fails

 drivers/net/ethernet/apm/xgene/xgene_enet_hw.c   | 14 ++++++++------
 drivers/net/ethernet/apm/xgene/xgene_enet_main.c |  9 ++++++---
 drivers/net/mdio/mdio-xgene.c                    |  4 +++-
 3 files changed, 17 insertions(+), 10 deletions(-)
---
base-commit: 146365b7a8ae10f9e6999e057e25fc890288c20b
change-id: 20261217-kbug-l2876-2a30cb7737de

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


