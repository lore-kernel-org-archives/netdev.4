Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755890;
	b=kuKBDbbF/rMORVa5xE7PcPhq00g+vaYGttEystGxFnnijTcmukC2mvnQBBKx4yKSPr5r
	 VhVPYcs84FcadQsYzeNA0JVNMMpoYxHxuriT4GdZIIGLwHH2qA2AYM9DiNadQsE8QaiHc
	 A7ESOR9TtiWgmdcfP5Q9TFk3wSBatfwf2VJoGZdZcQHFg+d7imuVlF1iuXz0OIlll52+i
	 2Y+3WwhWQlP4iISdxJIADy29zHzuyC2JhJAgwKmRqqENVZ1nG/Kqp4I6dNaKXz9pj40fD
	 GxFm69C12XLuo1tyzTNUF5RhQtpqDq25cz81S2hBUHVYYtwgrcJZOSX2Oq31hbveELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
	b=rwXY1lUrqsqFI/rWqQw7jppOhg0uYou4Mqe8T4wk1TQPGOckjVZQYhBE7xIVv7CcTgfe
	 410nfUrQN9e7HoqfGe7Enk8nP0T1WIc1V8cCntewlFb/QmjKRNCkbnzHrLqaZhVAYgugy
	 CSdXmmvtkWrAcHimL+ayApJdicCEytjVOVscxnwZA7q6y0zuDInjbS2Wxo0RjzcO1gXzE
	 JL268pdDj8qDqKYs0SIsORxTWXRE/tQZ4PDka2b5VWmZkN8HP95q5BqdGEb0LCEArzfm/
	 lCJ6c1vqwZMG8goW/Ti3eh1o9NrzXFoAWeE86PQRIyBJifTTwrLnJcMzTxkt1WNMeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=urwrSK0a;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A14160A383B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A14160A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=urwrSK0a
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f53ee71e36so19902945ad.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755890; x=1798360690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=urwrSK0a4k3SgAyHc5g9/6YlITLhK+Je3VclD1lE32SK0fGLD8Lq9DEjTeQwpJ7W/H
         docP88KHBfSDcrYtDxU8ACYMXZt/VIFv/MZJXf1E753Dx+jUf4P7EUi05skvSGcABGcM
         8TISUKYm17Qo7zbotGQlHVYbozN/Y4XPfIDUo0pZg3fnERO/j/zPvP8bw1G7+e95V5SG
         4Ic6RSUSnp/k6yaTTH96O+RbW7zT9xtQ3rtqhrQdFc24yPxR6bJ6MXiNkzOduSpyOrRK
         EWGpZ2kGOGEe6kIJhgr0VQGWZlDwTyHV+KAmiDJAf+UY3msIRXl2kZfrt9YHnlAWFxRo
         0zvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755890; x=1798360690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=uruDJdQJgXvsBUMO/lyB7wK0swX1xxxhypiZQzoKXWXfOZ+ohmMGYDyDn4+6pJpJXd
         U5J8mIyeZ1PDncZZoosq9/KYBrVQ7GXNHpFrl+Jnrz/je91ArqnMVlKT4YGlR+9yL72x
         LoJ5MyuiCeU0nOMcO+EN4EJsrm06tlcmoUlbVmTEb2xqXwb59wrRjhDlzb09kxOF/ktU
         7I767FA4SVw07XfP3/nmAMFcI89utefBQh1vN5ObfLtX01/nxifIrRVTq105a3mg8VfH
         arACkO3ey7u1DT5ErnbXcytWqC6v7KxzcPw0vWkoFfds6As/jokP5uZo3CNd9FJuFtf6
         RfLg==
X-Forwarded-Encrypted: i=1; AL+hErF66oomZsZUdPUplUhelf6Of2x1xQwnqn47osZbCJ2k58LwpjCroazP7uKetY5IJrorqxMJM0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2OWRQbZYPgdBS386edMzBEGjsYnqWiUcZ4KVI+YidUJtPayNi
	Wb3vwZwP+sxRdMlWAnM/FyF227qnqTqZ89B9eac9CE91b2T/YytBNl1DMDSoeQCNH2A=
X-Gm-Gg: AZFdTZdxdsY3kWIfXR85AeptqAo+QF51LIRfNZ26qxQCIIxb4oF9Gh0H717yAu+TIXG
	5rUaNhCPEG7CeN9M0D/lg7CC50MGfXWNx7llDkpFtP/KQvwq6MkfH6kXZbh7YPuuNP9DHik0pxa
	E4pZ21DXGE6rVfA5H4sP6dIV+wsPStqv7tulFuWSOXZ0S432+jBZW95nmY9YWCAIVxZnezq4I/a
	5SBzfZPnjJYc9KaODi4rj6UHr5TEJPauL+18ucKbMUSou4mrmCwuoh+SSOWAD/V5PTUyi2bYSU8
	RR9IXGOzSVglwS4v5s3b2ANC6/ovxMdnUL7plDm2SizgVIjWFcawJwuOi3R419h5y+dCyXY5AMO
	kAE/wha+phN8b0DLNoRY2LPDglZ7fpawgHGZQBishqpuj8/2GetZsQEZ+dl/ASz2WtHzaP8lIS3
	b8ejC/0w7z6BH8/YObOb3VqgoXnEkTTD78LA0ixJHIWM0nA0sdjVB3OEwKchKgw/SfM86+81sZW
	qD0AIpAnfcp4++TuOJMASOM5EYJnKDryIZvprmft4XwcD6m21NP7vqal5owaLjdg5a4eO3sXCkm
	BnbZ3a+NhsmynRSTIUjadbDAuWZICGINBj8cJFRcnvsiZWQa7ku/ynUgW2UmNtPTBGCGDVCxGws
	PHznbF8ZRcdu65WqSnHyjAvs3H4D7L0KPRMc=
X-Received: by 2002:a17:902:e883:b0:2f6:a2:e62e with SMTP id d9443c01a7336-2f600a2e738mr18706705ad.6.1797755889921;
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 10/11] net: ftgmac100: Guard optional reset control and phydev dereference
Date: Sun, 20 Dec 2026 08:38:01 +0000
Message-ID: <20261220083800.1-11-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_reset_and_config_mac() slept 10-20 ms and called
reset_control_assert()/deassert() even when optional priv->rst was
NULL, dereferenced priv->netdev->phydev without a NULL check, and
would pulse the external reset control even when the MAC hosts an
embedded MDIO bus sharing the MAC reset domain (Aspeed AST2400/AST2500).

Guard the reset control block with priv->rst, !priv->mii_bus, and
priv->netdev->phydev so platforms without a MAC reset line or with
embedded MDIO skip the reset pulse safely.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..b0c74b3392a7f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -164,8 +164,13 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
-	/* Aspeed RMII needs SCU reset to clear status */
-	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
+	/* Aspeed RMII needs SCU reset to clear status; skip when no reset
+	 * line exists or when this MAC hosts an embedded MDIO bus sharing
+	 * the MAC reset domain.
+	 */
+	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	    priv->netdev->phydev &&
+	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
 
 		err = reset_control_assert(priv->rst);
-- 
2.98.0.rc2.307.g244b56dba8-goog

