Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487582;
	b=YOKL85OoSM7hLtGNoVn5RWLXKG6FSoWNFRdFtJ+uHbQ6N0RL9OYgdSxDjzBmR6qOsrmj
	 G3cF7NXg8Ho9lDqMqGeqmG++ebcxUxTR4Sra5q1STyflNvunEKRl5DfYUMQG/IgM3wVKb
	 p4Y100CiHtvrAJWrQZE+IUchwgJ0G8oi53KjCgtoM6mx+eBLl1SNlH/oC4OmfZ/A4TQ86
	 OTwWsHOmxggCYKDpYgtTjNkaN9UIesiABL+yICYtjq5JDxp5I5E04Tjuo0bT+vXI9a3z/
	 +X691Jj+nyRXa9OERUdTHnBM6h5d9QJSNz0HU42LrYIa5pLLNp8Pl6P3zHSbB0iS6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487582;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=C0KZO/2DPcetxpPc4HcVGg9Ix33qVOxm3Kg87TY0Bzo=;
	b=4KjTKfAsb5O+xH8P1HwGk9Kvz/OnswUvOEuZNjDLLJz3PTz/FfhfiQPiOmDRciu+kF9J
	 na6RVDFvxGuXmhGcE5Q+Z8HJ3tu4GUZrfC55vJfPB5QZc5EkxiBmJibP34u/tfekowEcQ
	 TWH/zvELEDTx23EAAuy0XFLt8rx9XwIG/4GZPETf8bpFkW110FSoaQio5i7W/qJ8O5R6S
	 74H1laV8fhXhMBGskb/WTAJEGFseVRfRZIvwaNoc8Y7Pxrg/US2AElF8OqS8h0th0W32z
	 J2Eahfjlup1rkVtNjQaPlZIq2H4WvBGFyJGPJCp5UCkJu9aLbvOHAL3MLQ/AFS3LIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHMJbcs8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6B6606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHMJbcs8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271C51F000DA;
	Mon, 28 Dec 2026 19:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487581;
	bh=C0KZO/2DPcetxpPc4HcVGg9Ix33qVOxm3Kg87TY0Bzo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WHMJbcs8+23gPP298KRINrxUsA0/f6r/Kf190pHayywnWfqui+LjKPF/fkYKVd3wE
	 A2Z1iZYBWfGJB8FR2ix2ID3tb76k0cM8yIEHUcmIFonIpdBBYrMQpM+x+MjePoQK/L
	 KPUm4Pw+Wb51YA4WqBCu9ZBfCNRAAw21UEPEUryuYhokVyu8SugMUqUZKf+IzjKQHU
	 cs6WFwvf83fX0YN3iKUEBmqRI1v8h5rhUDca2nnE6LpFnrFniO1OJ2Aqh5c8Y4TW+q
	 TQf7IGV60+jE+rvFH2ST3TwKSC7wai2JgB9iojkPP9rl+0m3zuVHenkQG3QtoMaN7Y
	 HpMUwHk0qYanw==
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 28 Dec 2026 20:52:47 +0100
Subject: [PATCH net v2 2/2] net: dcb: include all matching priorities in
 the APP mask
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
Message-Id: <20261228-dcb-app-mask-v2-2-77f6b3258096@kernel.org>
References: <20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org>
In-Reply-To: <20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

A selector/protocol pair can have more than one IEEE APP priority.
dcb_ieee_getapp_mask() currently returns only the first matching entry,
so the mask contains one bit instead of all configured priorities. New
entries are inserted at the head of the list, making callers select the
most recently added priority regardless of their intended policy.

Walk the APP list under dcb_lock and accumulate every entry matching the
network device, selector and protocol. Restore the bitmap semantics lost
when the lookup loop was replaced with dcb_app_lookup(), and clarify the
input argument and bitmap result in the function documentation.

DSA selects the highest configured priority. Its DSCP users include
felix/ocelot, ksz and yt921x; rtl8365mb also uses the default-priority
path. Apply this together with the preceding DSA delete and rollback fix
so that removing the highest priority selects a remaining entry.

The exported helper also serves non-DSA callers. FCoE and iSCSI users
that select the lowest set bit now select the lowest configured priority.
ixgbe can retain its current FCoE priority while it remains in the mask,
and its FCoE fallback and VF default UP selection see all configured
priorities instead of just the newest entry.

Codex assisted with diagnosis, development and the revised description.

Fixes: 716b31abbd39 ("dcbnl: Move dcb app lookup code into dcb_app_lookup()")
Signed-off-by: Linus Walleij <linusw@kernel.org>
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

-- 
2.98.0

