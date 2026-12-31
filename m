Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751848;
	b=Hec0HF7yOYsDt0g9G/Q5erHCtmxklnpx4jZcOagT1h8V63gGZpgsuAkf6OO+G2jkci5j
	 2J5P9iQX0H4aj29/E5ksC5pbUPzPHNB/x5OZ9frB/D30uDdazdSwMybVsjyuxyHh0/ZLe
	 mjrlweWPs/x6Qpq7bkk3eY5j2gd/Gg+cpJiLor4iqjH9XrzBAHozRB2wsPFviExxBurXA
	 c+QU5Ek7WqMQNQgJM26wiTUQe4XwQWGKuBYShIqCs7haQ9tCsIttNMVaZMwe81KlNayKo
	 lAtft425+2h7czAJfYuGNduWnkOeJQy0NIQMOreS0YIwgPjMRX+YNYgcI1QW4Ni/Yfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751848;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=eU3XF/yQ/5NMQ0Ey274TEBh1Bk6zvvtHFfpJ//+Acxs=;
	b=aiZR48RyYgsbL5ma7AA5ayVLHEtx6u3Yiawlm+L6kK+BGU3gPUv9phy4j3w/x9d1OMZr
	 nhWemHq6d1Ghy1oPR/hxAGVngl+WyxM+oHwrbEHg/xr3mScncyzs+UTBYvcp2HF2Jt2id
	 IegYtXgAFhFRh9l2cnSEPOF3i33vtlEfN6mMVO2U8da3aeubw0DcEFMqZ0scckc959fXN
	 QE7hOB/+hGFT+KKWCFU/onCEM0kUsWn336qAN6HnJQ0i65QCaR61dpCXwEx7qaPeCq21Q
	 AadWKo0qV5+bi+lJI2h9dva7LFbC5HVGlMJsO0xk7Reo9or1suqVhMbUM+nR7ZKaYWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw32J7hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CE6606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw32J7hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BCB1F000C4;
	Thu, 31 Dec 2026 21:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751848;
	bh=eU3XF/yQ/5NMQ0Ey274TEBh1Bk6zvvtHFfpJ//+Acxs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pw32J7hZlq2JJR+35rbNGFNrlaodFLw0uh9BLPxdXbG+CFgoPRZL4aKC8v6EI+d4r
	 en9MwbVVtgEbGKrg3AmgPR414ryTddKt+HE4F15v9XwDjnrntsvSW4dh8Kq0TA6qnV
	 4chWW6V3clwuGgGJTRVz9ltphQu+cdgBahqe9tzH9n/pU5p+BXmQ2o5r/+N2Ewzei9
	 tiESbQSOmQxu8DKoEiRxsD30/7Nchzt5xO7IaE8jozWtgjOX3mIKuBLQAowgLecegK
	 nO2TJ/u1eo0xRZ2KsVEkKvR92O5G4jASS46sF5dTuhthIgQoM4qvFA3Hv999yzxjCu
	 QelAoI4AG4KrQ==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 22:17:20 +0100
Subject: [PATCH net v3 1/2] net: dsa: select the highest configured default
 APP priority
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
Message-Id: <20261231-dcb-app-mask-v3-1-463ac8fb02d4@kernel.org>
References: <20261231-dcb-app-mask-v3-0-463ac8fb02d4@kernel.org>
In-Reply-To: <20261231-dcb-app-mask-v3-0-463ac8fb02d4@kernel.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

DSA uses the highest set bit of dcb_ieee_getapp_mask() to choose the
port default priority. That helper only returns a bit for the newest
matching entry. Adding default priority 2 after priority 7 therefore
programs 2 even though 7 is still configured. Deleting an entry can
likewise select the wrong remaining priority.

Use dcb_ieee_getapp_default_prio_mask() on both paths to consider all
default priorities. Keep the fallback to priority 0 when the last entry
is removed. Reject invalid priorities before insertion since the mask
helper ignores them and __fls() requires a nonzero argument.

Fixes: d538eca85c2a ("net: dsa: report and change port default priority using dcbnl")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 net/dsa/user.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 041f9060c8ef..e0e583289640 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -2222,11 +2222,14 @@ dsa_user_dcbnl_set_default_prio(struct net_device *dev, struct dcb_app *app)
 	if (!ds->ops->port_set_default_prio)
 		return -EOPNOTSUPP;
 
+	if (app->priority >= IEEE_8021QAZ_MAX_TCS)
+		return -EINVAL;
+
 	err = dcb_ieee_setapp(dev, app);
 	if (err)
 		return err;
 
-	mask = dcb_ieee_getapp_mask(dev, app);
+	mask = dcb_ieee_getapp_default_prio_mask(dev);
 	new_prio = __fls(mask);
 
 	err = ds->ops->port_set_default_prio(ds, port, new_prio);
@@ -2369,7 +2372,7 @@ dsa_user_dcbnl_del_default_prio(struct net_device *dev, struct dcb_app *app)
 	if (err)
 		return err;
 
-	mask = dcb_ieee_getapp_mask(dev, app);
+	mask = dcb_ieee_getapp_default_prio_mask(dev);
 	new_prio = mask ? __fls(mask) : 0;
 
 	err = ds->ops->port_set_default_prio(ds, port, new_prio);

-- 
2.98.0

