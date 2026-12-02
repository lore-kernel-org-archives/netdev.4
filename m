Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204052;
	b=dPOXqrQRUP+U+r3OTKY9Z/wUKFgJ6QN6XtmfHISXnCy9f9yLl45he08/SFLgIX22w+UP
	 n7SPB4kXTa1yqbsV/5WJlre0HCoX88AeqtL4ia3+PGCKkai2/o8oy8D8L25xlHdwLCcWA
	 mubJ2cnZxvK3s8e1QxVCzcVhCgg7T/uj7pqOOA9EAxJZKwnLMOg8TP5i//rJG0093Asrt
	 VDazBnnGylWRNStSNEOrEe+B2YLt3+5XgDIO7ieWpBhnk40kd00OwbsSY2tGVP6o/Kskm
	 As+8alCTwfSszhStcw+vZ4LrU1FTbbUCSRWU/40N15GwD/sROm0DivAuRpDG+ZOEhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
	b=m1CzNNw//sWrKLWoTJeIlZlviaxCB2S8s9WSY2P1vqwYKHTbHgnRfO2n2gsZvjzqLbcl
	 iYMzx0rmwObl2opkrdnESbcOGM6dRtqtZizTTemI6BHN9iVoWbyORgsRJp26Ht810r2r1
	 z/uD/XTM6RqspEMr+JJSQypIrwuVE17pRYcMiWLyB3u1Y5VJWbG8fxcxNTRrS1SeuQzq4
	 8kRCCKgy5aAI3E8lUKPDBLwpdYt2NNwiX8J/pn08quHXcynfbngmEaY6eCij645WcsmA2
	 kAMefedZza586nclLOWZyed519keJZE+eYvrPg7m5+4s0Hvu4vPyQtnrTVeM6/CZUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE0B606A33E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE0B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10827031f8f.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204050; x=1796808850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=UGfGQS6dXqa/kTrHBuwMGTaENGImfnxx8HA/T/xJfF7aG6fTTKBJWNms8zmdAI7MHh
         33uxvC6FU3jAqYfwlNJ0VWWfcsFanKcHlTqeM93in0J9kCtXzg5fpOZJk1HChlgPONtt
         B8Kq3aB+9BRF8iUuddHM3HTQ7kXbQa9Hf54Zi/ZH9By9YhVRpB5Bt7m9S9HujsvGso+3
         h52nJjyAynoXHAcy8OAkiJ5MmYcL6bckWpVARf9Pfft1K014R+I+j2PROjD7+b7LUI64
         7OMEEjCD9MfGpF40WIlp7ArkMAC+0f5iaJcj3FDkf3h4Izb46cTWnDs53nl9rEH+/MqF
         9zYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204050; x=1796808850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=GubKSuM7xZbFtmaKP/erTEwfGxJc0o++ii3R/pHCjvc8PYs0hMds2UyRbvP9FhWZwr
         vO1lTNh4BIC+a+3REocMnjL4s8WBIgx7/oWCiobk9n0F46WMjzk6lwYIiv08WYNM8MbU
         qgshDqoBpK7gx+pLb6FT4BwcKLz2itkrkMWTyPl20vtOfuAUjRoxpryMON+cU7FEiQWU
         T6gnZMeyt7jfM2uoYlOLQ1DhVVtKD5rH1noXvgxEfN6WK/1N81HdDsvVH6GlU4r3aEB5
         QPBnYakkRrfa0wJk7N+lk8iS79xT7CVb37xAgRVKGik7K/r3NZdMSd1ymsg67XHDYXCX
         oCpg==
X-Forwarded-Encrypted: i=1; AL+hErH+DXIDbs9SKQT9YUU52TVxK+3FsKA+SD4BIRdO4/jnDJoEUyir2SMULgDxs7NG5jnUoy2OW1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z83lU3vQDiqvi2gnMu2b51i6ypw2tPZ5EErVrtuJkVp6KMwgoHv
	AHE/r+47efWNoI54eXP4ebYvevuoQbcvEsiVR/U1nS1q5vLzoVI9hwzM
X-Gm-Gg: AZFdTZf8iKPdl34X5pbhIltQ1akYBFRd5+gQveTn/Yw1MO1wW+gHfWZjXVt2EtRmn0A
	f0zwcLHM9vmZzQVq5nQVhmuEirH4iSXAUM/+GjbC1R5znCADBGlQTrveXWAWwV2VuauVA5gke8I
	vChxMmXEGHLnzwvQkAYtnUzDkQ+fjJSQFAyp7rfchacIHe54gbKFuVPgenmmAXn9iHiLM1YOFQ7
	EmJFOHnzELI4q7pBPjJQC+4STk86R5OlQXL2vnLPY+OM2t0wGze4Os5Vw1vtNxBA72uWsIZsS2S
	P/1Z41zyRDnqAO68PUrcSKDx8rgwLi6EpJVVLlHHihd3eKbwtewFMhrdCv70EDSQlSxdJtQCWy6
	72og2LkSRp267ZqPExfJbxs77TYze/I0VwHCnE+HmZXTl37BmjOoj+T5UAUp/bM8kaghAvUa8ff
	RTLHw3lrvFkZFWXCa87M1mRr+6ptuBffX+8+khzpoDsGHraNcDXnppdCJ1HAYl+Q1yHigRy5o/3
	PxBXSR8o3N55QxWeLjW1MF0zNYD7q+CcguGOhqlGhNLiWKVw1X2EWH//DvoOHKdOVV44vT8t0Xv
	B4nWVK6KlRc6nXzrxpAIfk3VYpufTH2fiE+7vJQyTT1HA4VwGsxE61Yt9Z1dAh+kAB097xrcvtO
	Lu//m8Q2biNN3XzJkg9XeZd4kzOdEVwAgVND41GYYU+y5TWh+BmseRj3wfLy9Z4mKVX1gxhL9rT
	U=
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4abaa976b7fmr71744853f8f.5.1796204050235;
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 02/15] net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
Date: Wed,  2 Dec 2026 09:33:43 +0000
Message-ID: <20261202093357.15693-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The tagger uses DSA_TAG_PROTO_RZN1_A5PSW, but its module alias
references DSA_TAG_PROTO_A5PSW, which is not the correct protocol
identifier. Consequently, the generated alias does not match the
RZ/N1 tag protocol, preventing automatic module loading.

Use DSA_TAG_PROTO_RZN1_A5PSW when generating the module alias.

Fixes: a08d6a6dc820 ("net: dsa: add Renesas RZ/N1 switch tag driver")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
Note, Ive not considered this as a fix to net and instead posting it to
net-next as this issue has been since day one. Other fixes which have
been lingering from the first revision were also applied to net-next
see [0].
[0] https://lore.kernel.org/all/20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

v6:
  - New patch
---
 net/dsa/tag_rzn1_a5psw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index aab0ec143c77..957663c7c101 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -114,5 +114,5 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 
 MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_A5PSW, A5PSW_NAME);
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
 module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

