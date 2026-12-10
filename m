Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922498;
	b=EC6RQwSS+/TiXZlrKdRvXFVIWKzgq2HUQ5zMUs5u3Ke3UR6t2l3FBAjtOZax6tVopnkT
	 z8hdZR+vHZM13cgeiOgooatd2r+4GNyF0vbrqnNP44RXqxFM3DI4SCRM/e00cFjX/zQZi
	 pdbhBxTA8zfL1EDKA0kT3i47n8ebeNSiHpqI6D1ri+mVLNqrVO56/PWS4sB7wTXSHt3pz
	 uLFk3oDRnqJPoI+Mpb6gBX+bmsXIZWaBOTopBfZC/d585cqdMLrRg8+3E1T2AlS442xV3
	 trLEq6mGQY0ZFgfj62+AX/vox6+4so3EZUId0wPFl80e8A/LCmVvCVTbOPoklDJCiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
	b=Iw22afNe5T2950QO3a3n78vNTF3WTM81uhTw1Kr33eWGAlohjAT8eRA2nL352Fe+GAHg
	 8zFZx984bVNSXMiFSHB5yQP7X88xcnBfZgMp3IyTkHfNuaU075+rg7vQYVco+e0JWJA6F
	 1KX2/jAUi+VKlcK55K1xFPXGOE4wlof85MlfXdR8iCjGqS6Dv3hR2SuEkmwFFfj25SLBF
	 r164i1hGkjVD9mov34M86jN6b53HqikawXa1f+OnAF7vz2iurUoXSGNNpHEauwh4Utt4t
	 lXmVPSC3d0z2rt7AkrZXyCSWUcbTTX8g8qdVhZYZvNfphe3fgldY/1KSi+FGt+Nt8Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcjNBzKS;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F221606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F221606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcjNBzKS
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so1110261eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922498; x=1797527298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
        b=fcjNBzKS0hheUkM5SNe7f1pVyJWT6lbFFRjCvZA7FHGCilr9Xye6fJM4F1fFsjfbCt
         wmg+gCiFWTtZ6AV7q/TwLraTjRqQw+f2ZbEeFwQ5mM5JtESn0uj2CN6Xw8lkBXjHQheu
         Fpl6NwXxOo7aehONEhX0XgKXD+ZXdyPQrXqYL80qlYyipla/hqrFg2n4LJWkZd1m+tTi
         s3WGqt2xaOzwwRZ7Z2tVqtybRtsJcMBCjIoZNXkmbKWHnSBnhRBpivc7gDDy5DPcRx6W
         5qfBmHJZ4wTKG+w6AGSEcugipE6AcQuaGhA1Gd2yAfmQ+5H+4LxlCwqsor6TOu0KaVNV
         WyAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922498; x=1797527298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
        b=a8EAGVB9c5+ucGC5p91t0F+iGpX6LD2FTt1xhDq7PDxxIhBtojjibsl/JO8XQt+RwH
         992dXvrKvkoyvQ4gqYamHG57ln+J+E2o2jLD47EDnS6+rc/3woANih2zVb6XHRuNB9gn
         GXQUiJISxjaCo29KkLnh2NGpxnLt866DXwHhWdqBQ/m5QfMtdj+2NkTUCmii70HNTzME
         Q3qL63eY7vf0tUtAbbDdb74pKYf6f9foyG5pqqJUYJp7sEl82B4+AkcM9VAsZAhzml1P
         9aWVvKQBaMLwYIAoaNqdhycc4x7hIK90yX5fhHXXN2kNQCWxiVwpTpoMMlZW0GrP/w5K
         VdPw==
X-Gm-Message-State: AB4q+uHEWz0M4dl0XMPQQmZd2GosVe1nxcQF4ZTuURhqILjx1RJeEWzH
	iD08uPMAGscA8Dol/VfsZql0k0sPLZZxxEC5BriM9PAHZoEfKlTCDllevuoxA+KqnGE=
X-Gm-Gg: AZFdTZdUDXoA7e/LDqOC4COg3cby3g4EAJNrZETHZlrmEAbleFidPC9S3y+cuEvQm2y
	T/ak47shFV61J8fIBFn8i8/qazc2EXHjINMsDz6PWfK0fHUhCNYFnzLOy9fuW8VL0E1G59ZDA/h
	geTgkJ1TOCPEnFnOBVV4bTfxpl9ppKmdl04kI002TwFF3dp7U20W8+Pj0DM5/G9GzvaAMy6uQ98
	ryDHNpyt4aL8KuGCWmgnHEe8DYo/1eGsoGVf2fvr+7FO+teugHqfCs8rnvvB2GlNWWl4Vtp8h+x
	02+X2fi0X7hPMfAl8WRCCqOVkc8Q2g8PC60sPQ2m7rNoZwmkIx4L9z1fktQUo1FOBsYgamMZ6zx
	Xfz/NUFpJAydHT7UeUuC5Kov4iruz+SGWtAz2kwhEPj7ogy7JtsTeiMp3xccmrioZSJcTgkZ5wL
	Eu/2Z0HziOr0F1St/WWsp3vq8UYszpS2bPt+8qOWZLrBE1HS0UzRc4sOkCA62EL9sFeWgRHbMqP
	gerxTT83n65TtH0RhgKoGIVwrSHN6d4Z2Ig8eP4mjwu9MsHx7IyibGo1Sa0VCNqKfldD9/fhrkf
	gpyvo0RHReEXRx4Xl4NBrp+oJEUMc3IjjBRHd+3ZMuu9oeGeeIef5uUnoikJsVuElCGGuV2j+kK
	VpKPGiycPyL+o2+QGtTttP1tTZqY6ww/IpfAxM3lJhdgnMdOiv3bFl6A0gKK6QzKoQalMh2/g7n
	Sr3mtJAPGonO/+W4BQ8g==
X-Received: by 2002:a05:7300:d195:b0:384:fef7:5876 with SMTP id 5a478bee46e88-389ccc13087mr3010603eec.24.1796922497535;
        Thu, 10 Dec 2026 09:08:17 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:16 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v9 7/8] ptp: ocp: correct the ART 10 MHz input selector frequency
Date: Thu, 10 Dec 2026 09:07:57 -0800
Message-ID: <20261210170758.5783-8-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
References: <20261210170758.5783-1-ahmadexp@gmail.com>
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

The ART input selector named 10Mhz is recorded as 1 MHz although
the pin advertises 10 MHz. Use 10 MHz so DPLL input requests and
readback agree with the selector.

An out-of-tree host test checks the ART accessor and its fixed-pin
default with modeled registers. No ART hardware was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27456771/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index df4cb5e90c536..d42acbaa66353 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1386,7 +1386,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 
 static const struct ocp_selector ptp_ocp_art_sma_in[] = {
 	{ .name = "PPS1",	.value = 0x0001,  .frequency = 1 },
-	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 1000000 },
+	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 10000000 },
 	{ }
 };
 
