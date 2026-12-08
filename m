Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747588;
	b=oeryTHk/BGvnHGzilgdwoiVJHCPDB6wb2yxqDyqfsDbiy9pNwW5jOkB+WlR8JbkPIBaA
	 JFZ3qOWfV/Z8dnwZYLWq+z8VZn4moEaW4ZDfPhFaAaeGqAZIzQcSUThBWudnAORyEn1Ee
	 qOVEbZYnueqQ3h/GTIScTMaYVe2y7G9DvsVIVQV3oEIkBli6HtRoj6M2lySkBWRjrDwIt
	 lYRfEfa2y6iWefR+tBMmZjt49LBjbzfDoeN+68L5TczRINRxBq00la+3eqwrem+ROdvXk
	 OABoinoak5Cjz1DkplAIxZfTGNe+AlgEw0c2Zb36qFMdqX73mR326scsUJO2H9Oz1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
	b=q2Kvu+snUQdLbDiH9Lum4mtv63C/KjTp8mveeiiDTpCFlChXiYbhrVN5rdFWF4ChNfZT
	 dr4hZirNvTFQPlDXcLszHI4E774Bont67xvnVj928dUTkJ8D7eYcGyNa8RmWvPzEJIf0w
	 HLFGGTJECGefPnErhFOKLCPPvwmwXGaZxcok83h0WX1jSjmxIXSZprxN5FJE29/T4iMmv
	 pKpecMVaniU+spDJe69m+ezydgR2UzaklccMXp8moVy9B2ipRSAfA8IT1JZz9STRuZUXE
	 91WxUIuIOQkL95+mJlmFslVpBJ8PjuBuNP82jc5ZmmeA5ML/dsOquIqkevXLl5cz5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d2Q/m5d8";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF978606A695
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF978606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2Q/m5d8
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so3669b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747587; x=1797352387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
        b=d2Q/m5d8AHItN0X8+yrTlCz+fZv27WvV4dquDFyKbIMhjEQgfp1pf/gVqZk8Lk3Gj7
         vu/0wDjzYNWW5DTDwpp3g9mjcU84uOk9CeuWbF0/MQVpz+biewjqV6Laezn7q9+TMJax
         WUx+wC4e0uYgQ0Lw0eEQeVr4muK+9GnAT7lDZas9dqjbyeSh/nQIQ+IWV0PUPr+qAJqg
         z8JjxHCkoDnaLks6AZfWvSG5J4ndz3w/5rmfTGVNQ4uWh3kb2/z9MGU7aSk4lxWha5V6
         ORoy+KjevFsGQcepyiosT7qcVyHMs27bs09WLU0EkUqu7+C4npff8w7fpOtYhQoxp8DH
         oghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747587; x=1797352387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
        b=jsywGGxqO9Rd/XpWgh7HFjQx2dGhIbI40Z8js8aNA7WH12+UXwUl+oAH0FGaPR9ePv
         mABfl+CxWUeXipVYARdonMtTlwVAVGTrcXNhLsablaojnvbAPoysTUoADMpe/7T71TxV
         oUo8fPOHWBdjSIRdHXmycTZIqm+o/cG4C4P5UEUCcKkaTlwN3Zgcc0lemfcDpJi1kJfU
         yexijfxX6NjNzXKma6AegmpORs1sBQ/RbzDk+K0/9F3DAEulK5x7EZGH6KHGlgPhiK5W
         i/TWVoj2Z+bwLlYbYCtlmlyvnAol/6qOhYNchB/T7XIKl9KduDgzmH+yFMxmi0KZGRBW
         GDvA==
X-Forwarded-Encrypted: i=1; AL+hErE/C5n6xgQwK9/DzMqOJB0NrGP7M8H1kH0G7WrmC4wQviu5NBGAfuBktkTiAaqwE/oOHmActP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWS6KB7fqUosHi9wJ5BTA3Wi/klYsV5ncnWnuo5xdt0LdQLmcN
	7ygWj548A3AUSGXBoYfAHx0XnPFNf/i3haZ8OtRun0qj85MtRz9JsJeW
X-Gm-Gg: AZFdTZdB1OiOGfropTB2tBXJq4/x1z56mnFbF4hofHRtHm1Me6b1FJOMxi7NGVAmn7z
	0KAgy1WtY8QS0Sbpfo1yFrLxxPgXalj6JnjLHYeJm/4N07coisCJueUkvpj7FXaurx4mGVB0FOX
	IRYKhbik1k22ZcAjYLYMYwhONt1K0/Je/4bkVlVdnfF4sTNU2au1PW7Jn39zhQ6KLvuQoz9eyYA
	Vf5v1tJIDVnnL8fUUbBMczPX/KB2r1edzkJPZ5f3dRPSlZpGMFkLPChrE3734Fgmp/jifnKnD0W
	A2cQnvTpigOnq04rqQpsqpaOsfELbEnb8X5ZL9i4J+Mg926WZbtox4HfXNkuERfpIl8uR3ky1n1
	8vw9SJUXaKWSBMV0WNrJaOLR9tw780NKWryEbud1D8WCacSgJiYfwEPBlh1OAVj9E1b3bzvoK/P
	0p8OacImFitJwEUgXW1e7FpsGq1Mv42XopE+ZZGxXedVLQcMfQw1r097qgqGjyAVBQ/vViMrcPQ
	aWQF9VHyyqyyrRit+uGJr9AhyL9PVCrFjCjxJT9e1VKuI2h1bFo4FFGE6ThtQtQw/ZDgCJkVUyH
	vWQISH/eSPJmXy6omwgOqc0+9Dcx91oAiVB7M3usS2SPomxnQbveiL7d9aZ6K8f8V3JLNA==
X-Received: by 2002:a17:90b:4486:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b86f732c0emr31277a91.49.1796747586920;
        Tue, 08 Dec 2026 08:33:06 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.33.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:33:06 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: sfp: remove hwmon device during SFP teardown
Date: Wed,  9 Dec 2026 00:32:29 +0800
Message-ID: <20261208163229.47942-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208163229.47942-1-enderaoelyther@gmail.com>
References: <20261208163229.47942-1-enderaoelyther@gmail.com>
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

sfp_probe() can start module probing before it registers the socket.
If probe subsequently fails, the hwmon device may already be registered.
sfp_hwmon_exit() cancels the probe work but leaves that device
registered with struct sfp as its driver data. Devres then frees
struct sfp. Normal socket removal sends SFP_E_REMOVE and already
unregisters the hwmon device.

Call sfp_hwmon_remove() from sfp_hwmon_exit() to drain the hwmon work,
unregister the device and free its name. The preceding patch stops the
state-machine work first, so it cannot queue another hwmon probe or
race the removal. The same cleanup runs at shutdown.

Found by an AI code review agent; not seen on real hardware. Tested
only in QEMU with the mock SFP and hooks from patch 1. Patch 1 alone
still hit KASAN in sfp_hwmon_read(). This fix removed the stale device.
No kselftests were run.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-3-enderaoelyther@gmail.com/

 drivers/net/phy/sfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index d8685de8e236..17bd152d8432 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -1985,7 +1985,7 @@ static int sfp_hwmon_init(struct sfp *sfp)
 
 static void sfp_hwmon_exit(struct sfp *sfp)
 {
-	cancel_delayed_work_sync(&sfp->hwmon_probe);
+	sfp_hwmon_remove(sfp);
 }
 #else
 static int sfp_hwmon_insert(struct sfp *sfp)
-- 
2.56.1

