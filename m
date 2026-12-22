Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929804;
	b=IU8LGfLDnIhlK9ib5hiGTLqjtN8VFioFAOD286tpIfP/fio1nd4DlbM9O+5IQfPRsgvu
	 8OfSrvtGN/h5+8kn3W3ZPmiLMDHoyEHkjyMUNhD2VvqVfFNX1+rCJCCKzQvWOXfPcVg6U
	 PHD3uGhGCSIY48uFVNX2cQ7Kdv/AzGd8p4mQ/86i1he02Qad4lb0tlS6aw2SGEs+MGVqA
	 0Cg6PhCmHeYKS8TQa8Ixoby8CHKTVp+SK5uTbNiGpbJGiB687MTVtkiKixoVk38IjU6Yw
	 eBn+IWIuV5fgyg/COQ4OC8hDzS11qKzyzFBnvCq3fFbFL218Q8aAKtae3OFyuGU07Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929804;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h5XbEGtlQnr7kgd22w4lYyMf+kSWnN7J2Re9GdSH7N8=;
	b=0dry3wN78ra8T4vw/qSLBD5gc1dxHemLbMbnz9JUKeBrDtFx5s8m27tOjMKSjx6dgBDN
	 0GAakj8j02Sh7xLbZzHfO6l6brFD0NCZo9Bfm3/3XOan/tnBtYbo6NNp1EPjRfI0jgmBS
	 t8bHPoGtZysyZUTmrXVQV51CaSExzlTOzFENEtwNTvNDRriRopO+8l/85DYrEcVNPU04K
	 XGQvyokpsZftdAPzqMpdAuYMFgu1QWWapLACNbrvuc8oOSJBG2Pbz0jeSRZQwX7kRsiof
	 uax1h/DPz/6i4YmeIPtd1dQMWMWVC6gPBHsY7NMzkquLD/DX7QBKGOauh4+98pQLSGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLFpPN7F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75373606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLFpPN7F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797929804;
	b=nRBABwxAS6+rJhagIQFCIgiqhbTkJHREi7eh74OefrAdAjEy/SdlpKDFa5jAW2yfXICS
	 jiFZNQ146/+nKuekDU5mcTjvKlRmeKrFyVzW+hrlsl7eRz0DxiZSkDobzlGOTrhX1qpUU
	 TsZMVF/39HH3ww3IvcvCUSJe4A98kWG0Jaogms1iUqewuOcDBedH5Bdd5lNg+pNy88HMH
	 0tR4mFCbm8g+ZaIpU+vfh09TLE0EsV3wcAJich5TSamrbRL3h32Aa0i01x5oO1GTcFVnL
	 s17YSKVJ/ogZ8Ktqqs9xVYGw6xy32PUaFTGyuowNiXa5XOe0sn9oBbN1+FnU4ehoODQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h5XbEGtlQnr7kgd22w4lYyMf+kSWnN7J2Re9GdSH7N8=;
	b=hptp0Xx3ooNIMeDFeuAU9I5/AEIgUz4kecriPcwxqkxSByAQXnQ6F83RhjhuGor1VIsc
	 OQKctERMz5zJk90eybn2Qbn0x7e0QrldP/bdRIX7uQHGTkT3x03YfpjxKNMzd4XXbL+Hs
	 w9BD9Yr9Abb6lMyNXIVFhRKwMcHwQswhPJnuJmOHtjs+WkNJLuZg4bm+p9mVJkZ/rdBtN
	 9yskmEU84NsCBKwYE6Djy901+zjgcySizqg2CjFDBbh6N1ufL65RzExCho6ZPUkfLVGsJ
	 QvI38mBG1l53VAKF9TvnqHd7axtvrkdd4OXQS/w5Bd5aAO5wVXQEfH7uasEF8yczBwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C88F1F000D9;
	Tue, 22 Dec 2026 08:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929804;
	bh=h5XbEGtlQnr7kgd22w4lYyMf+kSWnN7J2Re9GdSH7N8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YLFpPN7F0LnLkPRMR+QHU+EnbhSsh42/Ivl83IVgZnDAKZGvNgaqQpsJuWGuLuk3M
	 WvOh8z1d+G4JmD7j1FPpFk4TgOIg4vQYRziCf/66PcZ0S/pHOivXNSY36tF+SqX97C
	 gqfWpRBysKDc/ucGwiGSPwc/nTOAlSfClpZDDUbqGESAIXDdZu6pZB4W2ToLUSk1+w
	 lYKqz7mewZ2kzJ+nvT5WrhmnDkHwQvgjYH2t52EYPSquiYLisay6uFTi+gnaZubcev
	 JzCgn3S+gXNVM6MOAAicSUQrQZmFUznM5c2Z5aTIGOlJ5N7q54lSlMdldsc8IDAwWM
	 Dqzlvx+zOUaEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C97E566C5;
	Tue, 22 Dec 2026 08:56:43 +0000 (UTC)
From: Damian Labudek via B4 Relay <devnull+jatosaj.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 08:56:20 +0000
Subject: [PATCH net] net: pse-pd: return the error from pse_pi_disable()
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
Message-Id: <20261222-pse-pi-disable-v1-1-ddf40b32ea9d@proton.me>
X-B4-Tracking: v=1; b=H4sIADM7KmsC/yWMwQrCMBAFf6Xs2QWzWEF/RTx0k1ddkRiyrQil/
 26qxxmYWchRDU7nbqGKt7m9coOw6yjeh3wDW2pMspdjEBEuDi7GyXzQJ3jUQx+ShpMiUotKxWi
 f3/BCGRNd/9JnfSBO24rW9Qs1a/CadwAAAA==
X-Change-ID: 20261222-pse-pi-disable-fb451db19bec
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Kyle Swenson <kyle.swenson@est.tech>, 
 Ross Cawston <ross@r-sc.ca>, Damian Labudek <jatosaj@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929802; l=4715;
 i=jatosaj@proton.me; s=20261222; h=from:subject:message-id;
 bh=acLbiwSM78VQRt/DpK7pyGhMERSoEr3b9uA3u18A9Vg=;
 b=yB005xQsBqydu2/KCOpqbDsbOk2NqJyQomnWk8LZoc54OHBdIt/Jm0qTQ53JwnJgKybC8KCq7
 FMfty66Nq0DD/8GV758dUVxuV3+68cpAadoaF2lt7SZAIMefuiXuO4g
X-Developer-Key: i=jatosaj@proton.me; a=ed25519;
 pk=/9Web/PEicEqiYtU39ydJPGLG5Q4Vnw6oFnRu0+L0ik=
X-Endpoint-Received: by B4 Relay for jatosaj@proton.me/20261222 with
 auth_id=1960
X-Original-From: Damian Labudek <jatosaj@proton.me>
Reply-To: jatosaj@proton.me
Content-Transfer-Encoding: 7bit

From: Damian Labudek <jatosaj@proton.me>

pse_pi_disable() is the regulator .disable op of a PSE PI. Since
commit ffef61d6d273 ("net: pse-pd: Add support for budget evaluation
strategies") it calls _pse_pi_disable() and only clears
admin_state_enabled on success, but then returns 0 whatever happened.
Before that commit it returned the error.

When the controller fails the request, the regulator core believes the
disable worked and drops use_count to 0, while admin_state_enabled stays
1 and the port stays powered. From then on every admin change on that PI
fails:

 - "disable": admin_state_enabled is 1, so pse_ethtool_c33_set_config()
   calls regulator_disable() with use_count already 0 -> "unbalanced
   disables for pse-..._piN" WARN and -EIO;
 - "enable": admin_state_enabled is 1 and the regulator reads as off, so
   it calls regulator_disable() first -> same WARN and -EIO, and
   regulator_enable() is never reached.

The PI cannot be switched on or off again until the controller is
re-probed (in practice a reboot).

Seen on a Pakedge SX-8P (RTL8380M + PoE MCU on a UART, realtek-pse-mcu
driver in OpenWrt, kernel 6.18.60): with the console flooded, the MCU
replies to "port disable" get corrupted (-EBADMSG). After one such
failure the camera port was stuck: 10/10 later disables and 10/10
enables failed with -EIO and the WARN, also after the flood stopped,
and the port ended up unpowered. With this patch the same test reports
-EBADMSG for the failed disables, use_count stays in step, and once the
flood stops 20/20 admin changes succeed (two runs). Re-tested on
6.18.67 (OpenWrt main as of 2026-12-14) with the same result: without
the patch 0/20 admin changes succeed after the flood and the port stays
unpowered; with it 20/20 succeed.

Return the error so the regulator core keeps its count and the caller
sees the failure.

An AI coding assistant (Claude Code, with the Claude Opus 5.5 and
Claude Sonnet 5.5 models) was used to trace the fault to this function
and to the commit above, to write the fix and this changelog, and to
run the reproducer before and after the fix on the hardware described
above. I have reviewed the change and the test results.

Fixes: ffef61d6d273 ("net: pse-pd: Add support for budget evaluation strategies")
Cc: Kyle Swenson <kyle.swenson@est.tech>
Cc: Ross Cawston <ross@r-sc.ca>
Signed-off-by: Damian Labudek <jatosaj@proton.me>
---
Tested on one board (the SX-8P above), one port and one trigger (console
flood), on RAM-booted OpenWrt images only (kernels 6.18.60 and 6.18.67).
Not tested on other PSE controllers or drivers. Build-tested on net
(548a0565220) with W=1 and sparse for x86_64 and big-endian MIPS: no new
warnings.

The missing error return was also mentioned as a side remark in review
of "[PATCH net v3 0/3] net: pse-pd: fix use-after-free of PI array on
controller unregister" and flagged by the AI review on "[PATCH net v2]
net: pse-pd: don't enable a PI again while disabling it"; I found no
patch for it on netdev since.

Kyle, I have Cc'd you because of your RFC "net: pse-pd: Don't be a
regulator provider". It would remove the regulator counter that gets
stuck here, but as far as I can see a failed hardware disable would
still not be reported there either. This patch is meant as the minimal
fix for net and the stable kernels from 6.17 on, whatever happens to
the RFC in net-next.

Ross, I have Cc'd you because your planned v3 of "net: pse-pd: don't
enable a PI again while disabling it" moves the power delivery retry
into pse_pi_disable(). This patch only changes its return value, so the
two should go in either order with a small rebase.

How I found it: while porting OpenWrt to this switch for my homelab, I
traced a PoE start-up fault to kernel console output starving the PoE
MCU's UART (confirmed by tapping the line), and wrote a console-flood
test for it. Running that test on OpenWrt main, which uses
realtek-pse-mcu instead of the userspace daemon, showed the problem
described above.
---
 drivers/net/pse-pd/pse_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index a3d4a3d7e525..f27a0bd787bb 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -713,7 +713,7 @@ static int pse_pi_disable(struct regulator_dev *rdev)
 		pi->admin_state_enabled = 0;
 
 	mutex_unlock(&pcdev->lock);
-	return 0;
+	return ret;
 }
 
 static int _pse_pi_get_voltage(struct regulator_dev *rdev)

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261222-pse-pi-disable-fb451db19bec

Best regards,
--  
Damian Labudek <jatosaj@proton.me>


