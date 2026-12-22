Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976307;
	b=fO2zsMmLZGiMAihuCQ78TMg1vFGQkxHX8ETgzMoquyTjW5XdJSorjFbIbzX/z0Kz6Bd8
	 YXNfqudv6RD5XWC6s6o1RGt3IaNAEPaIekYOQb8UTNehWRN+zvttENwzXcJOBAKckO4Kv
	 fp8gf+tkjn2xy5yooH7pG82TlLtrC9lDsBg9HFEd+CdIsjWQGr+tJY441Y9L47JOVeTTN
	 nFMJRqYGr0C4eV84pl2oP+6tlosWfpjg3j4v6pxQpHYobPg4z7P7W+9ufpdRLxEsQ2CXt
	 elzPIygXJG9g4ciFLn6/Kr6w/CvtdlUDs5CCW2eiwFiSSYOivEyeSX0W8zg2VMI3ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
	b=qjSJtQEoJFHmio+Bo6lT39o1LVZOF9bLkqbx4qW0j6/Swf24zpX3227wHbEZsihHmtlx
	 1Uyq91BGh7xKCvtDMECaWxfkYMXWCe+J3/Lq+DfiBjCexGCPPTBPgdLtFRtQjEaKstdQ9
	 2izvArgWVBT4FW1I9osimnlAhz30vc6VPjeiV/mILyh3MGTebsCoy+Wwvs8A6it2gFmty
	 ht8M4ztEwv+8kw9jYczJYOmBOxNjrQ5pXJGMPnEbgasUNnVKeTUxA6KEpw4A+YQ4cquVv
	 QtSlh1D5qPBN27uBZB0fyShpAcEtZb/vT+QHtbobX6Ow7ZrJvo9UH2Shbf/YROMPlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pU5QVpoL;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FA9606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pU5QVpoL
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7309ee564feso933924eaf.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976305; x=1798581105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
        b=pU5QVpoLi/nuCBXFxmd2FxLsKLBNjDYFZnRB44/IEb2M34qCpbB0g4MRbeK9ty5iNB
         ui9QNBId+WxxGeDT20z6SM9FeiUOrwRB+aI5jQDFwIfyx895OWrdVSR46KI+/7nU54Sy
         qmoTggkob3k9+AA9f2/ibZfevtc/YwxiWCSIOgfyYhodr0TRI275SMMvhR4hXG/d8igf
         rtQCryI8G2+d0O1/BfOhSou/qGfQ62b8RpZcFOx7Hda8/thSNzzY5dv2O8fx9eSKaUJ9
         vAVa9inot5l57sQXbuPd6VZd179QrFzRi2kUCpmSI/lalgMMhPJDo06fUFD7JOShPHUK
         29MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976305; x=1798581105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
        b=IFvCrI4QmU8qKDDg6it17ILurd8MtNuNQOU2QqMDSeOeOjpoYCaI1aVnFXOX011zX9
         ix1dgEuGnUcuvTRfpfb7klD4yWMc+O2NgwbfpLSeMe3DSdItugcqECMrScGn4e9GYZp9
         gIU7cLRmBx32j8M5kFOFwQrc4xYNlDgV1diDeyXbyNpeqn1Yceo12WjYqDYbkHArr3BR
         mi2CnR2PvJopayf9SxdBNsyBp2KUNI+uCeYglZ9PxnijVF/BTYc3S6lG2GJ4pqJatcpd
         hatMZjx1PAp1Q0cxAEAtnBxweDKneReaJ8Z9M1eWJd+4mbB8/DHGmuVy+RvX+CqP2wuI
         AUmQ==
X-Gm-Message-State: AB4q+uEfNnEmPM1QKDTDXnMW3+8ZGT/59SKCDE/WIL/cDRrsQ6W8vjQU
	zrKdayIogsBDEEGCWASzIOM40JxZHRPj4gyLXfA7rAjmqlKM2G/7IUSR
X-Gm-Gg: AZFdTZdVgTWJySU7emZRnIQqF4n8iuek7fkz7eqz5OU+aYPIqP6AfxmNKzC0RdeDcnC
	IVf+sTQNjF3hcDdv6zs6ZZzv6vbzP1WZi/OLCPco+xE2PAydvKxtXm1ldLjth2cDHs4GSllm1Z7
	+qhPvaKlzYaREg0Srtl5gYPyHeW+stjOx2VBU6dliWuBWhYRBdCxOOBFAz0Vmvf8NM9vPhVyMMP
	S4+q4qkAiwByRXMMgz6M4GpHwwwxKkD4dGqibjUaVCjfffR6mLr1qPKY13MmVSNbcNC1B41bZIh
	aiik+GH80UEWbBtOHSxPbXhY3lTU0xVIDjO+YgVJEa8wiJx5MIt7lAFSTErjpVMjxh4q1uF7KBr
	I7h6NpRk+y+0kqKm8o07shUH4OQxG7wvIFiPy5PhAAPSPgtmiSqpn7kSDzhkfyYn4mvF2J9Dtg8
	tiqrkGDd1VF7NF98ygM1CI66M7tYQKH8K2Lcw54Zv3jT02yWtPVLbZi3TAa5Y35IVZWk+uCYq38
	XUBiV4bCQLXr0T40BtsmtF2H9SQdHj82OhUctEV92zb+OmY/fzs2NiLqBiAb3GM4MZKTybaYlZe
	CsYhjIcXQSUr5Bf1/a/hh5RVvkp9/UdAFRmuTCOKkr6mHTJUDskA6JXrV+L2vzXdO36e9/WU1XS
	XVjjlY6Vu+q/n+GbaDHyieCGl6t5DiqQkQ5V/hbwq
X-Received: by 2002:a05:6820:216:b0:6b6:5bf3:e22e with SMTP id 006d021491bc7-7396a71e735mr3116090eaf.10.1797976305338;
        Tue, 22 Dec 2026 13:51:45 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098aed69sm10336154fac.4.2026.12.22.13.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:44 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog setup fails
Date: Tue, 22 Dec 2026 21:51:35 +0000
Message-ID: <20261222215135.2691026-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mv88e6xxx_g2_irq_setup() requests the threaded handler on
chip->device_irq and then returns the result of
mv88e6xxx_g2_watchdog_setup() directly. If the watchdog setup fails,
the device IRQ stays requested and the G2 IRQ domain and its mappings
are not removed. mv88e6xxx_probe() then goes to out_g1_irq, which
skips mv88e6xxx_g2_irq_free() and disposes the G1 mapping of
device_irq while the G2 handler is still attached to it.

mv88e6xxx_g2_watchdog_setup() has the same problem one level down: if
the irq_setup() register write fails, the watchdog IRQ it just
requested is not freed.

Free the watchdog IRQ when irq_setup() fails, and free the device IRQ
and fall through to the existing cleanup of the G2 domain when
mv88e6xxx_g2_watchdog_setup() fails.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU with a test module that provides a software MDIO bus
answering like an 88E6352 and fails the write to the watchdog control
register, so that the driver probes the switch and
mv88e6xxx_g2_irq_setup() fails. Without this patch every failed probe
leaves two interrupt threads and 16 interrupt descriptors behind and
prints a "remove_proc_entry: removing non-empty directory" warning, and
reading /proc/interrupts afterwards oopsed in two of three runs. With it
nothing is left and there is no warning.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: fcd25166d950 ("net: dsa: mv88e6xxx: Add watchdog interrupt handler")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/global2.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/dsa/mv88e6xxx/global2.c b/drivers/net/dsa/mv88e6xxx/global2.c
index 30a6ffa7817b..013a739aecd6 100644
--- a/drivers/net/dsa/mv88e6xxx/global2.c
+++ b/drivers/net/dsa/mv88e6xxx/global2.c
@@ -1010,6 +1010,8 @@ static int mv88e6xxx_g2_watchdog_setup(struct mv88e6xxx_chip *chip)
 	if (chip->info->ops->watchdog_ops->irq_setup)
 		err = chip->info->ops->watchdog_ops->irq_setup(chip);
 	mv88e6xxx_reg_unlock(chip);
+	if (err)
+		free_irq(chip->watchdog_irq, chip);
 
 	return err;
 }
@@ -1180,8 +1182,14 @@ int mv88e6xxx_g2_irq_setup(struct mv88e6xxx_chip *chip)
 	if (err)
 		goto out;
 
-	return mv88e6xxx_g2_watchdog_setup(chip);
+	err = mv88e6xxx_g2_watchdog_setup(chip);
+	if (err)
+		goto out_free_irq;
 
+	return 0;
+
+out_free_irq:
+	free_irq(chip->device_irq, chip);
 out:
 	for (irq = 0; irq < 16; irq++) {
 		virq = irq_find_mapping(chip->g2_irq.domain, irq);

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

