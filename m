Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121158;
	b=r4DuDYmrw+/xnJZWg833wR4mz44DtftrJpCuwJz/hs89OWlExM/05X6dURYn27wBAiZ1
	 fgupjKL39ndCDaOXwANLI92jdwQySkg+r8QgoxtcJAcBUUQ6HpE+K9Has/A9awQWsDypj
	 sqGHEbxXuXoXAWqIzQzZOgTUMSKanpIgaBrqZnTyL0wcF/u7hhbQEBFt2X/JPoLaL2ftP
	 pf72M6UJlP4kzFU3G47UpBAVI8075kDnFj+phpqq2hxuCJrYkrhFyC2O+axltSpi9J2lm
	 YeBRDPfqoQxrxFS0oJQP2ihskZarY1RaIm+JFlMRAmdl6SGhdk/etUa94kVSYDBSl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
	b=zyDqQdnDqzVPWe2DWW8/l378GVrCAxNyz+4Uaap74gDUfeP41kQfY6ErqN9ZZzEvz7zB
	 f6xA8mrta1BXdyTWyaAo0qAMB6G6RPjHB6A29gQL6dY3BeBmNcUESlU5jbL4Nn3A/ZEKO
	 uobaYi+kaJpOkdnQwcnN5cX3zPepGT8JckQc1K+QF7QaDVAQPOGC5Khx5SndZi/JMHBVK
	 o5y+DHRciXcYy+3QKEhvotHzrOs+GHMmRbCgD+pPm0ubqz+uuQqTJvOuK7O+UAvdc5tTt
	 iaRLD+DX1h/wYW+uj0oW2978OR2ZSnvb67/Sn/2qHi+NPaws1X6YojbBHs93nC6YAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHXxumTC;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5FB606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5FB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHXxumTC
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3816927c88.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121157; x=1798725957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=MHXxumTCnmlxJYJi0QEDwUug02vTNY3EkbCjU7XVOgruCsdX4YgEi5DFHRURUU4q/6
         vT+xb1sEh+edF+lbEpWaMfnGFw4bGsaii0LPrppg7dvHWut/Qk5Z63Sy907lm+NZYF0G
         tvFj8oZUABt11O1x8G738g2M4FBlZt/5Yc72ZAixkw9MiyF4EZ3e+auJyEIWDEKpZwpg
         yIKP5fQSDCuWzu3buKQYmn6w6jvFGOgDLuJDLgsPpPyKiy0c6Z3HqLK95IpYQWY3bVWA
         wY/klyGXod+w6nTEmSgXio5DQk9sgNRCYcRox7/r4L/5ZCBjGPQ9S8GPOPWC2bvi91X5
         Ig6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121157; x=1798725957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=L+OLsvMcbVxQO1wPVJ9i9opGIx073JxSy0Sd9iHBUv0wrG2xUc9goG2b+EOG7t679V
         Y6bKIH5ATrZJB2A7E11G8MW41Xo3HQ4jX62fiSMcOvgpUuGL8NoXPogHTmXLmLHVUH46
         Je5MrXPnY70KSPHkEePbfcisfhKXODC/5ldmNq//H7Z6GjD9OExXksfq8No3+igBtyMp
         2G2XHpRxpUB5FOaVjrgY5EQIS2qtgOFykyiK1+trgZdWqGbqK+zemc2KqwUsGAUFxYi2
         W1hh9UHa2YwfGxMPJ6+g0py5FhiP/tTZN1WtmCQ20473iNd/hZpVUVRjDglhz9XAQ0kV
         ic7g==
X-Forwarded-Encrypted: i=1; AL+hErHuHt/tg2bfXu73rky8nwPkhhOfqF0/k7QqBXsG8b8aRgbmp3X6vyAqFAxrE8muXOHzMFFfQHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIIcOcMR+AmptnXKnP73Z4rhLEe61SS1NQ7kplRh1pyl2zHWbb
	R4lYXvH/rJF8iHfUprlc1YToT/wtKG8YIXvmJeqOPbdXpMYjwfmMbajq
X-Gm-Gg: AZFdTZdvJC4HrFFVTrh5OixW3z2iZSho8Mwoz2NI27uVaPQV1NWZ6EsBPmNxT4tlTi1
	rGGueEf181gxtWEXhJMZRfw6JAcnlLNjikLjs2WNYtBQ1/Mq1Qd9dzpqZP76EEASRzPOmCdeIeT
	tpWWSadgmTBpQWqJgLnOM3z+sUqtm9gfQpXXG77TWvtVr/KKCBtLWYqAN1rsKr1M0h2kC6O9DW2
	3vqSz3ZCoCQeSZkn+e+4/BRBwE6lPlKL+/nySK8ox277/SDFyVu9G95xmRck81EhDI/0SSBJg6Q
	Qh7kmxoWzY50mkFC3ASnNnHPxJ/a8adgZaZFNzqlK1g2Wi5vBxtepN+jN/VpQUW0ceD4EpyXL1n
	5J9efTEEbo5NAlMqFQ+YwOzIHEJWwvwj2cn5F1h87uXco9pDXTwIdJ2cwvAO1QWsxHgJ1QuuOqh
	YhcC2bthaGr/dlSBKsnysWO/45hqHL3lodvablcazivj9fHhk5kFgaydv02cpO/ztQYyITnwMgz
	RPOFqaxKoq1qecqy1TTtQawflqmyoKQDNoiAXQn6WHGpL4UXAcp/Kbis9ze5oKjuIE26jomohWs
	prMnBCLfoI/43c9aj+TIcQH1Qh+euXy6LQpcKu6x3q8zLw==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr7538455c88.6.1798121156766;
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Thu, 24 Dec 2026 21:05:49 +0700
Message-Id: <20261224140550.1456835-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Free the list on that path as well, like the other error exits of the
function.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/netlink.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..8ee7da80eb7f 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
+	if (!msg) {
+		nfc_llcp_free_sdp_tlv_list(sdres_list);
 		return -ENOMEM;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
-- 
2.25.1

