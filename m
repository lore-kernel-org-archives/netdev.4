Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372096;
	b=qhFJByFABlcKmetT63nPEg2XuqEWUbPxa0sMBfBumC401lTqHblCBnUygyTj3+l3rNPx
	 OoSo0K1y2AsXBTmGufBxJ8WP2pzuS8M/uU9JHK6oAZn4E3QzEg90vz9yI4MvfFO1wvIAV
	 OIeJWFNLw5mIOcn5JZBjATkNOgtxn7+TVdiQS+4RuhIF/HGkDXFK4bBYdvX4GDHFb5quo
	 NQRUsrHYs2cHhUfS7uOxQggdOop+/NNudvn2MIkgTD6pbDg/pl/WvfgRYxhnH1fSK33N7
	 1x+zKXsJsXdjOTniB5ZDnC/05E58fVvsHpnvsKZyA3Rvpq//7pT7E6+bqD66obdVxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=jf188JwgjgtHgy7OfDin3bSayPK/yJWpV6GgKhxyu7oAnod4FDi2np9nOmi0Key5S8m9
	 IiZR+Dwy2AJYJ7va1OL9/dEvlUcLD9077WW5I1leiiA/Oo+xFJcdAJPy2rzn82bCmK23m
	 8TIKGYHW1K9R2f2f9XuXsPoKKnVcUNed9Lb14OB8oxjwuBeutDDrtSg6ybOyHQEJksjAe
	 CmQbxkI0AJlpfM3G05frlEjcGVRZGhN0QPU+471BX4LOQOLw9SxxWvVuEdjZ3v5tmIG4m
	 o7Zf0KSwMSYZjspFEdV0IZT8HEdy7vTVV/TzWl68xufzeABYNsxXFOvhdmL1ek7b4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0QKOiIv/";
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1668606A33E
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1668606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QKOiIv/
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso584245e87.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372094; x=1796976894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=0QKOiIv/UX3y69PuA/+1rXAs1rwo4k+HP5kbmipKUUjOLyFHazdZOmaHkb30cZoHZ5
         siqZ0V+QByv3N+wHK4M7JJZmWowYbY7NljBuWWk5DcpWdzMvCX3SNVObto4xXPaeqXn2
         XYFf7h8wZQk0m1G/oA8MxS2pMkb+AA2d6PbKDrHtb2zRL4Zj8MGIKGiUjk0x0RtClSm0
         izF18bslxIHdWZEUlmlm2qTPyfArM38ScBUQrAiNsvycQYxCNUS3gLCkQWpYOCGYMm+8
         slosGyKLm6qjIM4YGehI0iWpKBnv4oQcb40A8WknXMtmKQG/tIMBV4Babztxd1BhNSsr
         PlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372094; x=1796976894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=KAOgaVwtMqFbXdGDfD3WV63ZGa1bdUc3M1L5KjuBB5P4xfeYQ+P7FTqNmUZxflr0M2
         09GcvxdDVWAqphnu1vFLSXA1Nb9aztgCFB/gSYi03aLKydAHWPg+F1epL1JfeMbPojSX
         JQci41n9UZqHLkAm0hNxlr/EoE07ZSx4Tuizps8FJc6YVWo2/nxJ5rR04CZPloOBKBzL
         6CHt47vdcguVcqAVAkYBt3zecTrqDI57DvpnYf008Fr741nRJnsJX+/6H+KSJh6miBsh
         helDOpBwXMc05CQPtrFmypa8S24s0w10kBD4pTmTsO/nLxNvvg8MENP3Yrl108NscEK7
         emGg==
X-Forwarded-Encrypted: i=1; AL+hErHDtFuLQ6qNDJ0t6elNivPPekyi43XCCuYihBeusgiI+gvPIYzsOlI6CD6L98rDx8uF+4FdYVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PloJquC9yIXlmsqJS4RwB5Nvb7l+4ZNGDcKK5uFH6dimlOspF
	VNAN+fOHR1SPR5NpkqHu19yp/i/9Jk4sy/xJ6DJm0vREfgbuIrJQpgpN
X-Gm-Gg: AZFdTZfFsEDCt3awSgKj4bMOp3ObpdPhmPjs91VnR4cNVA7bdcVDuH/DP1MT1aHMlN4
	H/Ty8ijqFFs8MjkOY+G6cCH8hPJGh7HHfFBmGN2sTpJbtk3fZBqze48K/4/4VmfS95xCbC+tRaV
	cRj5qmpkCPm9nl09e1O+vCYHXy3iYlcZuFm3SdEI7Xz/cOu9wIO6mE/HRdACqixsQB25EpcYxbk
	aXWoNMJtlMVmEZgMfkpvZklrJVwzvgLk4RXX+51YkgQbL5Uq0pqhYcdL+L9o4YzgJGiA3NdERBI
	9hYwTFymqCRDqYeWW48O4LAD3AK3R3egKT+o4XLc+vQBJuI3xRLMNEuPjbh+Ita8ZsWsWQ21YQy
	btE783Q3PdNGpKs+kibBZpBhe8sAOvf5i7gzJFIVR0lwZoJRZoDfcc8LJXdQOeor1v3NN7LJA05
	apAMNZ2GF7sG+yrsL7vPtyd0j9zenGfFYcfABnKxooSFsKPsQCrodvVXDLbQvZMnzOr5Z7V2AYO
	wR/O1ApQlwqPdvRp0qaVUQkwdFhvbv+hQ/u6NV3exVBLxQZ19HfZ7z0GzLmb3H/ubhK8jf7dUVW
	AtvZCKTp4D8zpNZp6xnsIiQuAsAXSw==
X-Received: by 2002:a05:6512:250d:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c386176b0dmr312303e87.28.1796372094095;
        Fri, 04 Dec 2026 00:14:54 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:53 -0800 (PST)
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
Subject: [PATCH net-next v9 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Fri,  4 Dec 2026 11:14:45 +0300
Message-ID: <20261204081448.3199171-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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

