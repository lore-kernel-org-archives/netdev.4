Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979604;
	b=C/MBkqxl7OTczlXD9b/pwArmWPJuoLXPtZlXyLGinyJGeMTKUUoRIvKWjDkzEOHdbhsy
	 XOgVgobZqT5uVW8t+yf9lKe08fpcGPb2iUKfQySlH80tkyT3wydGTE6VAHeYs+OpYhlZv
	 ZSjer/hr21uSP/ew7eYfDqZmDTaN6kcRP/cmc2qz/FpwrUPEFYT/sQWqHLZ2bRY03Q4nB
	 +CCv2QD623H55GvjCFQHnIT6zVU8HzuVOxE9gjgq10R7OARuHLbEt45bbyZxUDbHyjYwE
	 GLjtQKY63ffeczc73IJc+Xt0m7tuNGdJUZxFgEeCptJjpD0HktKB8UuVr7D8X/ZGPfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lJ/S75uyQagNztW+1Oyg+B3e8iIDZlb/8yj+Mwe1h2Q=;
	b=igpZNsgzfubNufgApK19rR57ZF+FpH5hr/EbipDfhZIhcmvPEEm3wX4lit/5MxU3u+z3
	 ld6+V5Rg+q2RiYHXEQWdeUl0iQHVMnPxMtKHRh9JEkSfzyuQ8BfydSNotiY7fWsSEJbuU
	 BuykDxhG4nLvnZrh2xFJx6DxjiSFCVnzkvaPQqmA9CgK/N/Mk2zeyd8A2rh7N5HLzgR9L
	 UD/eegg4w85dBX9BTldIogGLe7Q+xw8a0hlNMKt7nCE6vIK+9n18sVEv9v0IATm6o+SgK
	 esy3uCnSBdwKRMNwqurAb4vYHeTUre6A6LNPlTHxz4UqCBrOKpz0yMKAyhwFzCapqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP51SkOO;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F473606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP51SkOO
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so201015066b.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979602; x=1798584402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJ/S75uyQagNztW+1Oyg+B3e8iIDZlb/8yj+Mwe1h2Q=;
        b=LP51SkOO2s/ljOrfaQ6xCMUT0KVuY34X5CdCUA9li+xN1hHJFcaOsAoRWQ/Aqgjroz
         mvUyuWCDAhd01CA9e3Iz0JGPm6W4lzyc4rXrBqdM2+sKCUNZ09XTbHnIEyv4m4Hd6Jl8
         kez4VXdtioVtlFZF+8qFAtdTdMrAXixIfGcAHbmgt5bP/cBV0VedHQ0zgAQ+CkIYJRke
         +oomkPY5CcpijqvJPaXEfjwQsLxrQGRh0WKFm23A/YitHuq1PgwNhyMRRWGKDjJRLcQ5
         5GOu8wo6EFF5iKJS6zRyIuYb6M075Czsn4dOn+JjEdjrHNy3/hZDoB699QA9QOuBM9L7
         eXnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979602; x=1798584402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJ/S75uyQagNztW+1Oyg+B3e8iIDZlb/8yj+Mwe1h2Q=;
        b=NGbwp/drsy3zyG+uTTeFTEvslBEWdXiglMJYb42cQCts7TkHY2aU5Rak6J31AQc2Q5
         T9O0/HuKPhKlAfvX0Zoj7e63e1uurCnxrIR3QK/nuboq2LUxP2TJ5pYQPM8tb9KhDYH3
         xI7mkpN/CKJVpqEmO/v/53OqeYUmYYt800oiKBzbmVN7iTIMlP5MjiCn82ljcKvD18P3
         01VH233sWXMrdpG3g1kLnI3lK06GdcBxvlAiXkOWKrK7R+zoN9B+nynL3pXrPE394hUT
         x4tc3p8/hUH25yr2/tJSvBZBHigoF3SI26HoxUlOe2o3vwyh3bJUio5MXyMEtnCuikFP
         bidA==
X-Gm-Message-State: AB4q+uFZ0wc7NueRe8Xyzv6pXab3GlYyuG6OShmrf66DzWwd8udjpD5C
	b0Fj+rDDGPhIJbz/T8GWK7AY5L5fasNbKQHfcN1zFc2MqLvOd9vx8R9HlwvloAwS
X-Gm-Gg: AZFdTZc+AWxv2AVhC1lcavTH0uPVvWAOomfnqaUmkKfPsfdA2zz46gtekSAXtjXXkh8
	uEgoGXX3MTccefO+0Xd6H+CpdevAm+xoQBW8Jpwil3JT766GJFIp4LpFJFWOgxz7gbpekKa6ZL7
	AhJhLW0t4BPkn31A4LD/Kta2jQUmu8zg42VNEAGS+xEN93TEJFQLN6sAr1EnpjtoZGNoeHzWWlA
	PhXx4JbS12nrsKmVLzxUmlZkRHzT8RJ1DgS3Y8aThsadYMFHBMZMJiWY2TKe/aOnYH1xb0VcMZo
	f5cS7sleLsqVdtYu3hLvD/2CH/bacrPTL9PnOzdlBuyiISLdTgtsgeop+myue6tiLHfJrw4Qpcs
	MZF9tXdRHuiLDXQmSryblCcoXd3KH2b0OFd1OFxB0CtcH4BDWLrm6zkT5hVcrh6uX3LMY9y53U/
	Tw7HHB95q3m/chPRBq0cqaiGKHKdO0aogF+RmqicW/DUdptXVGUFXyL1nKlB8yvvx4FKzj/OVx3
	Y2UAe1Xwb+evWktlqUkGL6b94tPifyZv5g8W/viKh078dQNzVcPbZMrir9cpI127auGV+Usz1ZV
	l+1Vx3YZWp4j3PTCBFiUbbkiR3Wfyq2LWGge9I/9QlIFpIlPLdm5HZTmdWEN2r0GEsxDt0A+0tI
	i+lx8tUpMQF4rzoSqnI0kV2DJcZYRcpKgFsxM44eo38VNeqQ=
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr250749766b.29.1797979601695;
        Tue, 22 Dec 2026 14:46:41 -0800 (PST)
Received: from tempest2.110.lan ([2a0d:3344:481a:3115:2474:a46c:dab3:6596])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm269430666b.60.2026.12.22.14.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:46:40 -0800 (PST)
From: Pawel Dembicki <paweldembicki@gmail.com>
To: netdev@vger.kernel.org
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	John Crispin <john@phrozen.org>,
	=?UTF-8?q?Petr=20=C5=A0tetiar?= <ynezz@true.cz>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH net] net: fman: defer probe when the MAC address is not ready
Date: Tue, 22 Dec 2026 23:46:34 +0100
Message-ID: <20261222224637.1930690-1-paweldembicki@gmail.com>
X-Mailer: git-send-email 2.53.0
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

of_get_mac_address() can return -EPROBE_DEFER if the NVMEM cell
containing the MAC address is not yet available. mac_probe() treats
this like a missing address and continues probing. DPAA then assigns
a random MAC address and the driver core never retries the probe.

Commit b5be87951929 ("nvmem: layouts: Add fixed-layout driver") exposed
this bug on the WatchGuard Firebox T20. The SPI NOR partition holding
the factory addresses is registered before FMan probes, but the
fixed-layout driver registers the cells afterwards.

Propagate -EPROBE_DEFER so the driver core can retry the probe.
Keep the existing fallback for other errors.

The issue surfaced during OpenWrt bring-up on a Firebox T20 (LS1023A)
with Linux 6.18.68. To reproduce, boot with FMan and the fixed-layout
driver built in, the MAC addresses supplied by NVMEM and no valid MAC
addresses supplied by U-Boot. No kernel instrumentation or fault
injection was needed.

Without the fix, all five ports received random addresses even though
the NVMEM cells contained the factory addresses. With the fix, the
address of each port matched its cell in the wg-cfg0 partition.
Reverting the fixed-layout driver change alone gave the same result.
Kernel selftests were not run.

Fixes: d01f449c008a ("of_net: add NVMEM support to of_get_mac_address")
Cc: stable@vger.kernel.org
Signed-off-by: Pawel Dembicki <paweldembicki@gmail.com>
---

Notes (netdev):
    OpenAI Codex helped diagnose the probe order from boot logs and kernel
    sources, drafted the fix and commit message, and helped build and test
    the images. The hardware checks compared the interface addresses with
    the NVMEM cells over SSH.
    
    Build-tested on net/main (dab06e925883) for arm64 with W=1, with
    CONFIG_FSL_FMAN=m and CONFIG_FSL_FMAN=y.

 drivers/net/ethernet/freescale/fman/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
index 29c2fa2be837..eaf960697907 100644
--- a/drivers/net/ethernet/freescale/fman/mac.c
+++ b/drivers/net/ethernet/freescale/fman/mac.c
@@ -224,6 +224,8 @@ static int mac_probe(struct platform_device *_of_dev)
 
 	/* Get the MAC address */
 	err = of_get_mac_address(mac_node, mac_dev->addr);
+	if (err == -EPROBE_DEFER)
+		goto _return_dev_put;
 	if (err)
 		dev_warn(dev, "of_get_mac_address(%pOF) failed\n", mac_node);
 
-- 
2.53.0

