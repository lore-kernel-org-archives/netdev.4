Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892959;
	b=GR8LQhNRVTe163LcBsWbgQjaFMqbsOgTY372y707/YGRFcKqNCeVLefTaY7ddcAIVaLY
	 7lN245sBvfl08jIcSLXSNnqw5x3nbsWqfwx/6d7ez8BBY8pXdNghjdgFOs0J+QDXGGR+q
	 IE7LXzwpROxMn/xKjnsdw7+ISaTfka915ZuyjqKSYbSuLRGPT3JIK+qDisgJUmD6B7A0n
	 Mte93fxW+UDklWRMgAcMU9f+V/5ZRgWAN37eVORgJ6jeuDBrFGouE1aJif1mIamNuYI/s
	 zJG36T+5wES3xir4VHPGsuHSyy+mFRcNUIXrbHe0/+nDt7OVt7AMklQ0WjJPS79aa8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892959;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IwTDosEewZVBFjfPiVvW0NJudJ5no6I089DpUPKMtEM=;
	b=ALgQ/0Effn3/wh8X2Qz6kq2ssGGyrSukF8KtDlr30GorADwVgiPzOjM8JuDpX6W9zxVB
	 +RyPuPITLE0Wi2WhTdPIO5w9FmjRpcOgfiXEi7DMaaLRESutDMMQcMHRw1Unmn9dL5qyU
	 wRDRCSSE4JaPchA06Ey0g1RBrLQj+VpM6XVWlc7Qk0OWJme36p4B9v4Lxyck4D5tG7R2T
	 WnQBFRleGUrJo3xrunohQiQiu5gKgbDMl7C+RUbaRLf7sggsqq+l9pUFt93FmuojHvhi3
	 cZGBPlCwClcuwRStN1p4FSpkegOBuM3ut5oQpcV26PTNRCRJhA52r7fTNGm+qDDz8Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9oVEobS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB81E606A330
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9oVEobS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892958;
	b=ygBRq+OgFiJOe1ecbIg43LNs5yzdFe8jHBkV+uPPpU5RYteuoAByH1L3qaPo5WtjcPbQ
	 U8Y0Hb4R0wjhr/XaJPWX+AjqBBP5gxbPNLCm1i/CQPCghVGtjZI/78ZFCasPz22xI7ub1
	 BAN4WxOl0bqctb/JvXAOdR6/TKcmzW62bymssRWhkdWsNL5u+Key8md0kb1Wfu9o3E6YV
	 XCD1JsNlF1+oIdvR1OS0W3kX2wNWN6GCC6xdssO9jZF1uozxzEIEUITZ8EhZhFr4TlEOC
	 y0uk35OvSpdhka+Pyjao0kv3lfPZiGfvPlsx/fOyx6dJz2vzVBlsFD7w1/eOWSuCmbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892958;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IwTDosEewZVBFjfPiVvW0NJudJ5no6I089DpUPKMtEM=;
	b=P11YacW3KGdIVgEYuNyI2UXZKuhSJqnwF/hHeVV/OOU6SFPXpyyuWP5MPODp1SynNEQi
	 AV4gcCxQxdFq9AkfXHLEOV5x/E9Gxo5vBEmfYPm4RxQAVdPi1RFa2MnzwEmmMCmgHCV4m
	 qcPmMadWAYw3Q0nR9yQNfACYc6gjeqeZ0K289YZ11o/7b6r9NcPoQk0q5bqAaJIBQ0fro
	 KHdnWQkB2oH6wRt1iGejK01OzxdT5KqUYOVS6uj0xZvbIti6z5688eIuP/5eUGo+/31jF
	 lPooLu81rfuksRCzSt/Fx4Lm+BrqimRBYoRZR0mp6EU6agCQjs2MW9l5z44gW6BtZPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18DC51F000DA;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892958;
	bh=IwTDosEewZVBFjfPiVvW0NJudJ5no6I089DpUPKMtEM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S9oVEobS2/rvy7sDLOEbeK9x31kGl5EyPMAc81QDx48OF+YSPGzn9IMxNI1XyFmd+
	 A0dnGjUDuG+F9xWCuSg7n4rffAZ7Cbo100miAllUOy32hPuTBzwyz9X6dZrf0osHAt
	 E6nrnE1+vNNuP+SiOmH/eUiYAVfFbZnp85PXkIaDdBUGhdhLDBJEnE9O3v92eq3Z6s
	 cG1MT8UuJ1oXReyK6sGDHucaUqUwYzvZaWpTVoJxVrJZyINS1jb3EKQvKn/eR8ACjA
	 VymFVwprH/ruPcCAZ5JJUfztOvW/0EXmGGHZoEYrjoYO0Dodz83oBlYlLmTp+XGkQx
	 0zICNSDyzidVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DBEC564DE;
	Mon, 21 Dec 2026 22:42:37 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH net v2 0/3] net: xgene: Fix three MDIO bus and PHY
 registration error paths
Date: Mon, 21 Dec 2026 16:42:36 -0600
Message-Id: <20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAF2rKWsC/22Nyw6CMBREf4XctTW0PGpZ+R+GRaFXuEqKaQvRE
 P7dUrcuZ3LmzAYeHaGHJtvA4UqeZhuDOGXQj9oOyMjEDCIXNRdcsme3DGwSF1kzoYu876QspEG
 Ig5fDO72T7AYWA7S/0i/dA/twaA5sJB9m90mXK0/wP/vKWc6MKnWpdFEpXl1pmsjO5M9oFmj3f
 f8CjIzJs74AAAA=
X-Change-ID: 20261217-kbug-l2876-2a30cb7737de
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>, Andrew Lunn <andrew@lunn.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892957; l=1924;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=971DCDu4TZmxIfme6qyXM9jIfy/SWRQywyh1BVe5Bcs=;
 b=mc/losmP5bRVDMbLG3sosmMV7BJJeCw7uPNHiuhBuiMlPvIXSYV3Xe6vmQWcLhHRFxrCG9QPY
 22MOUiA1O7jDZ0zWB6S3M409UMEQg7fvKaewXJjrH45AdBdajKULC86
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

Changes in v2:
- 1/3: fix the probe error labels instead of a NULL check (Andrew)
- 2/3: read the PHY address before mdiobus_register() (Andrew)
- 3/3: add Andrew's Reviewed-by
- v1: https://lore.kernel.org/all/20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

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
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261217-kbug-l2876-2a30cb7737de

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


