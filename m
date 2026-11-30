Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036679;
	b=lYrSRJPVbeiXFYAsE/z9GFL9DxK3mM0eRW/25nZjMvOyj3w+XesbZ0u1tK/4SDZyWsKM
	 ByWXuo35pnKQ0Xd/5tZFuZ6hgv1lVfAyuPEt75CQuEAwkG2DyveoWWQB7/tjQbkh7NPdD
	 nV0MGHbM//7RtCRRc8SBAs3pOrrS/yN474cDpm0ZdHYusbUcEFYPCV++GWFFZxHzyXAlC
	 yZ4fOCy7SjS4wrjpB5kR+63ZOOp4h88FnZrkLuD74ubIN3jCyUosAUyqs4W/S2MBUIyXR
	 pogzLifjRNoQF+OQt+JazEUBkWjZRBeStpVMAPmqTj9rp2dntUtqzMA2mqv1EUxg/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
	b=wOx9xFKMqtjjY91tAG26H/K9rq+LsfR3Dicvuz4gIXsSLJ1y1xY0ogfWxtyPxZUoDPeW
	 GDzgb5Z93KsFRkGu7MeR36LH4xzBhSTYLu7mdjwR/JH03PgRiF4Sl3GTucG21kr7QcAPt
	 jrER4zy1POQRXp6aJW0cGz5Qqxs0xLKVTbG1erW3daBq4onRwpxPZX52WUye9LBg2IE9P
	 Jtc2pRX2fFevoCIvme+wQPYzG6EfO5D8egYT97PqxjouTs7wXLl2qaDKUTwiLEr54dVHI
	 oV0YD9OsQCaqvKStr9iRFQXRWKVW/5xOPR1d+bibDcRwj2TFg9ysWag4L+P7aHjJocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJHZRZqc;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211B2606A333
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJHZRZqc
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ece3ab2e91so3580914e0c.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036678; x=1796641478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=oJHZRZqcRjILBPZB6ifI9IbCmCwFSiU2UGcZDwARFAJf6Jeh7mVACuEKh6h2NOOS4X
         Da472rBqPYgGlJNdp4Ww93YJZyJOkcwoToHPrQ/SrS8OaqgtGcEC3UrVUUzFMrqhPdZX
         BEr9L59j4clnPGBWdC8K9vD/0RN+deuxMyILq+CrhLHwpmTOgl7iu1cktAz8Zw9aPSfN
         Uaq5Hogw3sEIHqowepiSSjFQvjd3ZT6qACUXjXfmdzX5TMfhKOCO+LBIQB6FMG9cA/ch
         mDtaeOqiy1bAp0HSV6xhjMkc9yJ09dMbepdmGqxXqoqLt2E3T2Hxx/xDK+Sy/AHbUhAe
         K56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036678; x=1796641478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=IdTcvAxgrcihhaZHhO6EilM61x9NGliiHMLDjxiSWGYu9wvwc6AUcy0/3tzSO17u9s
         e7fLW5uKXe/9RVe5W2mkQGEW7GMZDVaPdKepnfjSJchIvjoheamqzPEQQKwP5dyJhkAw
         dPKpWaaookP5adqghT5HPWsx6fuLOXJtJmaGK7om5MoFSKyo2qOcXCGB7ClinLSh22ea
         M/V4QA9Y6orDcPbYFu8+uBv6sWTKuK89uZmKVoTuy0Es1cToVlSNk76/87gbg8pF8NdC
         Uj2vatbyt00DonH+hKv6J9Ryb7UcUG24q75pimkDYC7aohfSteJmzch7iQGWsYLHgvbC
         Lr4Q==
X-Forwarded-Encrypted: i=1; AL+hErF1ffM0U0SJze4EeqiSuzk8gA+iyEAeu3u4cdhJGskLmIHDFI4D8U37evHBDFpgzrL/Z2kK+1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z89woSgXWg594BXg60XRgiqAypnnc+isGwn8pEJUbD1bJXB5cV3
	xy6KFM7e7BCHBzSMyjUn2pdNU+ax/o5QfqDr8yWvJ4uDMdjhj3smZ+uM
X-Gm-Gg: AZFdTZcv+qBeFwomo1XyKVZdvOjYoqATItugc25xIN+Xq/32W6/UNW0Bsg1Rtdu/Sko
	CZB7LYpVgL0KAjS1uZ4K1L9prjMmHTyHi7D+tpBfCCgGwvVBhtr2WSoag21Rm3NpfUDMPptzPs5
	hlkCd5LA1JXfRtVIFYrPxwKzAqzy7R3jEUelcwKjyzsZcRthNhERkDYSZPL6N3g0FByNC+Bua6p
	LkaS6lGMCVmeyfYbbGFpUk9FyMJUfMQd7lGgG3ZuAmxoia+kS8YWLQnONXxeoktVS3qJzfGdS3D
	TWEuZFbDpCuKPV6jUY3zEVfrE9Mh41pF4zb1aC8Oiu7DtGG2DEL9rCwQee3A75D+en/0OtGof1i
	cxiDntHcLtB+/aBYDZymjxXHlQBBgck8HrKP7/kNFRT3y8K1nX132dEpW+O4+7fAlpoEzzZt9QZ
	Gm5fJYcmUbecEJy7JhAnry3wTVxJI5dIrJgOq9FLqLjsZkSXLfd2kNR257RhkcVmFaZqhUasdFz
	NErYZlYqHEZKEr7zCPVPoqs4+P42Zp1NYcC107wEDKQmjLc1tnFOSxpkfosrU7F2rrNyzb+SUl6
	NCoLPTVKxSk4v74MaBcDpwlmSzG0ewEr4V8=
X-Received: by 2002:a05:6122:7ca:b0:5ea:fae8:e69e with SMTP id 71dfb90a1353d-5ee8aefbc08mr21024469e0c.11.1796036677913;
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:47 -0300
Subject: [PATCH net-next 5/5] net: ethernet: ti: am65-cpsw: Enable
 10GBASE-R/XFI mode for J784S4 CPSW9G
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-5-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=986;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sfXiKMjJDPdO4rCnQ3Fzcb5U9yDy/J53gE5uaK4BNiw=;
 b=UDpkI6F2guUg5b1YZfE34qSnOfv14J69cgq82Nz08QbyJa9H/EhvdIVoSkiJ286/Ol/ylxlNE
 QLaDjsKey5EDRs5e9ErKUSHmaX/TRdPeI7QKqh25/VJJc6xeOMth3pw
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

The J784S4 9-port Gigabit Ethernet Switch (CPSW9G) supports 10GBASE-R
(XFI). Add 10GBASE-R to the extra modes of J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index c49e3db7f5852..6adf4c6a8ab72 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -3566,7 +3566,7 @@ static const struct am65_cpsw_pdata j784s4_cpswxg_pdata = {
 	.ale_dev_id = "am64-cpswxg",
 	.fdqring_mode = K3_RINGACC_RING_MODE_MESSAGE,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 };
 
 static const struct of_device_id am65_cpsw_nuss_of_mtable[] = {

-- 
2.43.0

