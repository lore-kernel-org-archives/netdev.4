Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359462;
	b=YCbHd0fHH8OvqUMwuR2+SI4hsSyGVGvIix9PK6SPZlsdYb1gpbum9ysG8v7UMS2dGDH0
	 PnovplWmmSuJmpU73ITlTeLplUnNJ9kZ2p6anLWpt2fR22T/OpW34aBlFTwOX+MQZqVVF
	 9gs7ybtJxKSmRdVhGXa7MiF0MtiJU+fn79Fh41njiHGGpT3aYs3inUGWeOC+YrelpT9i8
	 I2GuWlmcj1pSwwBYWZ1AbAIns+Pls3OXUGdeTRjA1lp8DYqy1ZcDDCAFVOU7HeRQKI2Gt
	 ZSdk/t27QX5kg+ZVqGis5o9RVZdKd7VqGkW+FoCzLxFdEKKG8Cjib7BgFFQ59olSQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359462;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=aavWcRwa0OGRMWXJkvPbq5Y459DBl0+o/VP6Wj0b+hc=;
	b=0orYsqQAIkGUj+DJ4Vw2RXKzV4WDO+z+vv28Qo3oihZwppt0kdGwELlswD3uB2qwvZ9I
	 icXcSLDThHETAxbyYkxIZeIP8XrNkPgryBUdjNsiudhdLnjQYhvxmyJKogutKEpMF3OFW
	 hNMwryHQkgYlMTFDTZ26Su5OoUoJhV5UaAucu3RbDqmHutya2f9BNDl8eDB26s+Km44fZ
	 J8MIF9HaXquBdCtPVF41zn7riKJkRyRD3QTg6SfVECEVpmEwOJLgaFpEdOMSXpxXbLAhF
	 hrk9sBlUjJKTdt08v+buGoQFcWFe8e9eZsmw2TiuI4uOqkRbvFbVNdfFcXeS1vfYOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="whyk/HXw";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DF9606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=whyk/HXw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 91D43C08CBF;
	Tue, 15 Dec 2026 18:31:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BFDE260498;
	Tue, 15 Dec 2026 18:30:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ED500103C116C;
	Tue, 15 Dec 2026 19:30:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797359454; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=aavWcRwa0OGRMWXJkvPbq5Y459DBl0+o/VP6Wj0b+hc=;
	b=whyk/HXwzHBm8/2MbLBYPYobPYqhI0coxIlO2QXvVjlLWTK1aBs7ExX7C7CLq1gvc3D/Hs
	mLLwxzPZ5ir1Bkqdrj7nw+2+e4gqF8skEUTbW/jPfTDk9DK9s0uFPtKlAR6fqzaZmGYXlS
	YwfWOlhzlqEP4u9s68tXIPDENMakCljXp+COpKzbTzk2K3eX2gx1ZCdu9yQeaO+aWqFtcz
	syaVN0HSvjb+pcg0BJ/zbZO+JjaORTAE8VVwtj8N0Z2q5NGQmk1Mvn1GnwD04MlP0N9Hwy
	EgwDHwB81VB/49H+baC7Y1JpdDQ+B29VBxQD98aIOqj2RVt658qmmMgdSSLX0Q==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	matttbe@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v3 1/3] igb: set up flow control even when the PHY reset is blocked
Date: Tue, 15 Dec 2026 19:30:37 +0100
Message-ID: <20261215183039.529753-2-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
References: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

When the PHY reset is blocked, the current code skips reading the
default flow-control from the onboard EEPROM. This leaves the requested_mode
at its default 0xff value.

Let's populate it with the EEPROM settings, so that it's in sync with
what the hardware is currently using as its pause setting when the
device is setup.

This will allow keeping the .get_pauseparams consistent with the
hardware settings.

This hasn't been tested, it was found following a LLM review and
investigating the code.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/e1000_mac.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/e1000_mac.c b/drivers/net/ethernet/intel/igb/e1000_mac.c
index 2bcce6eef0c7..02d3032812f8 100644
--- a/drivers/net/ethernet/intel/igb/e1000_mac.c
+++ b/drivers/net/ethernet/intel/igb/e1000_mac.c
@@ -679,12 +679,6 @@ s32 igb_setup_link(struct e1000_hw *hw)
 {
 	s32 ret_val = 0;
 
-	/* In the case of the phy reset being blocked, we already have a link.
-	 * We do not need to set it up again.
-	 */
-	if (igb_check_reset_block(hw))
-		goto out;
-
 	/* If requested flow control is set to default, set flow control
 	 * based on the EEPROM flow control settings.
 	 */
@@ -702,10 +696,17 @@ s32 igb_setup_link(struct e1000_hw *hw)
 
 	hw_dbg("After fix-ups FlowControl is now = %x\n", hw->fc.current_mode);
 
-	/* Call the necessary media_type subroutine to configure the link. */
-	ret_val = hw->mac.ops.setup_physical_interface(hw);
-	if (ret_val)
-		goto out;
+	/* In the case of the phy reset being blocked, we already have a link.
+	 * We do not need to set it up again.
+	 */
+	if (!igb_check_reset_block(hw)) {
+		/* Call the necessary media_type subroutine to configure the
+		 * link.
+		 */
+		ret_val = hw->mac.ops.setup_physical_interface(hw);
+		if (ret_val)
+			goto out;
+	}
 
 	/* Initialize the flow control address, type, and PAUSE timer
 	 * registers to their default values.  This is done even if flow
-- 
2.56.1

