Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378082;
	b=qUd88u9knf+c1h57VsGgNGaXJ3IRKisKwS/HfeHmS5flwFG1Z93jmEhitEMC75iyf+y/
	 mq6SrFmpy1L3GYcw5kkrcr3rgWHQG5d2KUd67UzjePW6+VqqAmmgYJ7Ygeilc7VormOKj
	 lyGqZ+ZZ2ebisyp75xzsgcJDLqg3XUdpaeBqqq/i/59vU9CxO/VZrsOUIqdBOGJNSErbc
	 0Sj6QXZMCuL9+wkyuKV6qpCe/w7/rusPUl8FULlKBADD3yHR24tNR3yqprkk2kWdkwb4r
	 RYFQQ22imzaHkcurhnSclb2ayJ5CwnSowQiGK2Uk9ZSzl2Xaift7ZbvWGjzn4MzS2gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378082;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=mRjv3kkkPUSTCcohqT9B/layCR7Y2bqTn31NTkdIxl8=;
	b=fH19l6zRmW0AEOHD1ZNLMBIrN8HzlOrHWNQ6UU1rh1QQHRrNuYmsfB1ciZtsCscrF0LM
	 xXHUPS2Ig/GkYzCwkucCUge6pR7fv1FO3diSwA0K80/3CSXBLMBKGa3hHFd7K6L/dUsSm
	 z8GejqnwiXTZHuJDByHPowjoALO/kophjD8hsEnPVnw7v4Kx6rHxceFN7/czNOZnXevUg
	 9DoCZV/LE/KJVxcmXuG7e6JpKB+LN3LlUfZr8kM1V3yF5DCLPEZKTx/uTgYiLS5rilp+d
	 mw5hzFZJp95xE0UyuwTfaLhWWkV/hyFZUy7v/8/whIYlEw3C4NbdL6Fxz1Vo9APabTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKqTlzmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E11606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKqTlzmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357B11F01565;
	Tue, 15 Dec 2026 23:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378082;
	bh=mRjv3kkkPUSTCcohqT9B/layCR7Y2bqTn31NTkdIxl8=;
	h=From:Date:Subject:To:Cc;
	b=DKqTlzmN4rKaIifsEuFfJ+uqEHpo1CXrZbfLL+eqwITWk1qCjOeMa6bL3qwkXSa8C
	 RHgDKuyVMH3rwyWdpdu0WeeHWVB13bdC5CaUyNRJXUITHVTEcnuwiAveqbB4etdM9K
	 cZoA6BWWBJsehkIZgKfidRRgQitORl0G8j1tYdqELgPL1CRNm2XxV0LWI+OdYcLxv2
	 Z7ddLcQlBGfX9FRf9iGXQTwBij7y52o+cPKD/5Mxug9oEbqt3nBLLB55HLlB2TeE/C
	 +P4VwKkBnoMpRWeM9Vvo3oGUaHWmYVfR7gxW1FesXAZBy5hGOMQ2PVzgy66zD2Umpv
	 MIMo/zETVEgcg==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 00:41:16 +0100
Subject: [PATCH net] net: dcb: include all matching priorities in the APP
 mask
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
Message-Id: <20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KsMf52BaFESr1K6MDpph1ArWkoh5
 O6BvAO8HV2aSkegHU1+2vVTEMgMhPSK5SmsGYFgR+uNNZ5zWjjWyu/YN/Y3t6TJOZnzioFQm6z
 6v7o7inzxOI4TqybHaGMAAAA=
X-Change-ID: 20261216-dcb-app-mask-635bc855e9df
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Thomas Graf <tgraf@suug.ch>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

A selector/protocol pair can have more than one IEEE APP priority. The
lookup helper returns only the first matching entry, so the mask contains
one bit rather than all configured priorities.

Since new entries are inserted at the head of the list, adding a
lower priority can override a higher one in callers that select the
highest set bit.

On an RTL8366RB, replacing DSCP 5 with priority 7 and then adding
priority 2 leaves both APP entries present but programs priority 2
into the switch. Deleting another entry also fails to recover the
highest remaining priority. This breaks the DSA DSCP APP update
and deletion paths.

Walk the APP list under dcb_lock and accumulate every entry
matching the network device, selector and protocol. This restores
the bitmap behavior that was lost when the lookup loop was replaced
with dcb_app_lookup().

Clarify the input argument and bitmap result in the function
documentation.

The failure was reproduced on DIR-685 hardware. The fix was built for
ARM and verified on the updated DIR-685 image.

Fixes: 716b31abbd39 ("dcbnl: Move dcb app lookup code into dcb_app_lookup()")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
An LLM assisted with diagnosis and development of the fix.
---
 net/dcb/dcbnl.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/dcb/dcbnl.c b/net/dcb/dcbnl.c
index 95250658ecc1..047e895af4bc 100644
--- a/net/dcb/dcbnl.c
+++ b/net/dcb/dcbnl.c
@@ -2093,9 +2093,9 @@ int dcb_setapp(struct net_device *dev, struct dcb_app *new)
 EXPORT_SYMBOL(dcb_setapp);
 
 /**
- * dcb_ieee_getapp_mask - retrieve the IEEE DCB application priority
+ * dcb_ieee_getapp_mask - retrieve the IEEE DCB application priority bitmap
  * @dev: network interface
- * @app: where to store the retrieve application data
+ * @app: application selector and protocol to match
  *
  * Helper routine which on success returns a non-zero 802.1Qaz user
  * priority bitmap otherwise returns 0 to indicate the dcb_app was
@@ -2107,9 +2107,12 @@ u8 dcb_ieee_getapp_mask(struct net_device *dev, struct dcb_app *app)
 	u8 prio = 0;
 
 	spin_lock_bh(&dcb_lock);
-	itr = dcb_app_lookup(app, dev->ifindex, -1);
-	if (itr)
-		prio |= 1 << itr->app.priority;
+	list_for_each_entry(itr, &dcb_app_list, list) {
+		if (itr->app.selector == app->selector &&
+		    itr->app.protocol == app->protocol &&
+		    itr->ifindex == dev->ifindex)
+			prio |= BIT(itr->app.priority);
+	}
 	spin_unlock_bh(&dcb_lock);
 
 	return prio;

---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-dcb-app-mask-635bc855e9df

Best regards,
--  
Linus Walleij <linusw@kernel.org>

