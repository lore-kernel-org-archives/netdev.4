Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222616;
	b=qXjohTfxTQ3SbOKuTxtvX5ZRt7hpuNi1TePZO2vwUs07Q7AmKK2Qc0gzrcChvDAhA6xo
	 mzybDqnmCGQhGCgmpPC3NashCzeo3aD4/xA5M0LXhbjlDFrCoZHqtJ04+XxZjiyPSKs9U
	 guA1P8+50H7/hxMZbstPBcZ8OxulGndm4NHa1OUHz6mIPRl/HWjn1NHwgOZWvqMnorrKV
	 OgWl7dKJLTzjB2Fl0q2NqYxij9QYjbLgRrh4jmi2khOk+HitW3X5r9SfbqDlFVWBFE0C3
	 UVGw8MoCzTbvsAEi4mjXfNMvOEmR/jqFclL8MxkRF9L/CgKcF1SzMOvg3gopgVCFJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=2ps1sNbeKLVtutq9cs74nDJUZW+qLkDHp2pYAOhstvWEHLCHhVhJDTMS42L05pn8IIjP
	 Fa2DuH+tHfzs1FJfn0Dg7kVUhD+4Ub92RvOsHs/4Rjtgad1T577GNbbq73dXKGFhTD1h8
	 8lUlTigyRBTk6nOm3bwwrSx13fJGwfzCQf627V9EBuBU0RkuwIVrZXFoOrG67mowP6pIX
	 MIYOLcZrx4RR1oBKopenMTce5RGn7irb0+XzqB4T9kth1xRGNtcAvLIrNxQyLlO2QSeYA
	 aa9cn5o/38WzSpiy8V259yr4liNVLypl5dJ3gbxV8OEBBrKYqgXprDZyZKbSWMvPS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD17606A680
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD17606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso90212681fa.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222614; x=1796827414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=Tcib6lBaKyNO55W3x2hRiYk44LJz63wBtfKfrzFkZ6BkaoGJLRKRli32oIXNyHvmR3
         duVFYNxJqesRR7dDTfK3g2SK1dq7NHrvC+os7fzKaWK+ciXBVALOeYPC+ZxD/KLoZYpZ
         YNqGl9uffZgNqJD7r02D3Oh0q2/dO8Ak1tM/k5LWHczsfDe+h7OTCV44NWa8fzEMYKfi
         oXoRDsE3oB6BqRFPiDOziyiFy8hTZ0gPVBhMMWdGqjRne2Z7zQD1qPMt5U45CFUII7N8
         fTAkUVeAO5FkESRvTrGYR8pXVLMpr99n5JjDzgq2Ugi4YDNL+//DvR6STFxoAI8jQGor
         cnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222614; x=1796827414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=Vc69OP8YTQMdobEn5NqqewJ3+LFGO/lD0HmCBehwryXTaVNiyZuyHwPtE8NYgV2GT5
         SHXUbQloFWl6OQKLNzrVK29EoQ0ieMjUj0EIUWGRaUlNhn187fofyKCeBsQe1rDXO7c0
         T7Cu3WD0832n49vlL4eeYfql17p65KPvESjQ88IU0wE2kDwRfdUXkGqeSpBu7LJ/u+d/
         5ybq3B/XyEPPrGIDy8Q/sjeq7ZwxwzPy0xI/VCWAdR+w1VKEbqyhmaBxaZRkO9BTHIrb
         cbJYuNCxq0ZcT1JvQQNDFXAavV9tZVb5sT4N0+/Do3OM9T6SgkqKC6L3de+5KaAjtqgd
         iNSg==
X-Forwarded-Encrypted: i=1; AL+hErHNvt0QXn+MIpI6eF6p7D8ZyMl/jGSaIZlW+RlouPS9/qkigy4i3589HsS96hEpuew815AhTUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YPQOfZmRHsB3ijm1ZF+K2Kl9C0y+2N6R8KX+lldx31QOLEjOf
	LtTybfed0+5RHDodKFBNHqW4OOONw7Y0AnxBroO2XmdduwlozP6QIYf6
X-Gm-Gg: AZFdTZeWi9wsQjwRCC/3oh2zq0PlG6EGslzVi3S2Y15JJRnXq3e1+bTLvHdRYaTCyFA
	LJRsm07pYEueyMqgyMK+sNX8Ttsp+iS8VDk53Ppra7nKoOjyJEvr+wJ9R1BjkwNgvucnEdpDCtG
	sVkhKdP7LcPQm+8H0P1aHST2ob6/IViQV2ZU5dcQEC1c8bV4hv8F74IP6zVdlNQoj2obfRGGExf
	+Hvul+uZTtVF2KB91BVahZchj5/heWn2RqcEUx03Y7ow5o/A7c4F7JVCzaU1WjeBSTJG2kfxBCN
	wrluqhm4cXJPvhx4iMCb3YC2ahx5N3V8NpYBzmhkTs+Xd/Nuu6mxu9N3GnoKSvEF9ye9+/t0y1S
	dNASCz3SOgDSbvY7dcHdDMIK71B4Ej7LormoP1d3RmtN8V7qwcB/xhacUG97UTMilirC6xj0tRG
	VEK8ERYIq4ZwFoLFLYEHwgHuX3jr01ycLTOCFWZLzj6uE/DGvvGPKpdkZZCqu0hnPRdp1iA2U8i
	9XP1IPZvXNWrm7PaYFh1BLJp6rgY0A+33ileBpqejtnTHEqxCqHymKfvJu3w4qqdzXPL4oim/t6
	xeMTjIIywCDQWynlC1hlf+aQ+61zlKf2buWhjQkebEjteeo=
X-Received: by 2002:a05:6512:3d10:b0:5bf:aa60:26ac with SMTP id 2adb3069b0e04-5c1bc86137amr11829662e87.67.1796222613972;
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v8 1/3] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Wed,  2 Dec 2026 17:43:24 +0300
Message-ID: <20261202144329.3167956-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

