Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174461;
	b=BA6Cca5URKWCam94NyZu51SrXttWYJVSPAuxn2SifTj8F2WvJJpdGODYWwsPXTvI9JW7
	 vn2NXB+r70knKKpU6sNpWpKOdKP1nIihGrJ5fIX75qHSbMbtw2emmnRaBxoiqwtux2Sg6
	 rjm76Q8NJ4TN2wIub6E3etCq2YtDIAN1xlWOvgkdKexIA0NQIJjha+xA2dkAa7k6QG6iV
	 oC7yVfoeMWnILhmSBnQW2SdlZM8CYV3X30sWzPH0rmtzH/mZ0PvtaqRQF0TwyeFrhETQ5
	 UqAdNPGI3UDXc8ICPjifyoXnLESjMAcpUoVDE16I4ru0EYCkcu2Z3IsYuJLkAsTQoRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
	b=sFFB85O9Nbn0vy2wmQjofNKsBozZqoB0XpS8mjlFa6+P1HEJwqI9Vr+0VXSnocA33Mqs
	 HvDf5hu+UpT6snTwGtOdfyIIJYpSxU7LHLdI1qJkCpRGzyJvagYNMNe7gk9mSj6lb0vqe
	 E3vRZ8825HMKv0YTcjSd3yKKI3EZpihh+CYbBHRDhXecbwd0TZvtshd1O+DfAUiizOvOA
	 i7TKOR8EBtbaEOgykL44bAid3nRYjtQAQhk2T8GjcuDW8Ct4QTwjWU/gpmceAFuuMUbQl
	 +l94Yh38GO6LabQ5i54l5kheQ38V0oSbN4a9+VLPCiv3WMBXB5KqXMjRwPdFbj+lK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wxx+eB/Q";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D482606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D482606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wxx+eB/Q
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso1256515e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174459; x=1797779259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
        b=Wxx+eB/QxLBwldukRoiwiNLLLqjU6dx1Z7XwVZybe0Xf21P7RTo3NceF4fUqwvGXZv
         vHJGAAHd3ropbAPn2DxRYbpcds67Od67vew3hUkLO1q67oe4CdmhypWUrOk2gigpJosZ
         UrLwGes2JgN7IB1QrqyFeCl7H8F+YWlX3YtC4rtBPe4oqcpNwd+gM22UFSgSA/s/+Boi
         yQR6Tm9EHp42BUnncXVdsVDdp9nPn+G4Hou3sEkxmPKme+OObxgbyJAvCsebRsDCGfce
         qlKXk2qcfxI4zpX4H+LayVj/1Gc/Hglmb9Sty5JIbTWsxstKx4HbhET+GgU4m1mca/U2
         W3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174459; x=1797779259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
        b=QFMm4kx8t9GXKZWkWfIzQ+hz832vXOrdSurYcAQCj5jovS4Acn6ONxO10+P+gr2kGD
         Se9R8qOGp+hIBEJPmjHJnokP47dMG0isYDwmwHS3EyRNmykf7adim3vAVEjhHtn2su8U
         Lr1L3+WS+9oN07cXpWemKEv8Ofs4fk3MqU29iHNwiBA8ks3Us3j1Nq/S0+gmQhSa0R+Y
         2jILMLYpmO70ESIxKvSLN25aIWYuiyztld8M/ObVrwwGdfvTEuPYga1JObx2UQBUsi5f
         9bbWykppIjW3+kG6gWxrWw9fouO5lJnm6Gu1G+ewvORFJJHuqldLzOwWPIaQX68an9lM
         IM/w==
X-Gm-Message-State: APuU4Z9ofPT4Rp7xIr3tG4GvlW002SVmcmtqcayexmN6t/OJ7e3GxiDL
	0utGsjX+KLoqcz/9EiJH+nyuzgu1gYIuOvhZg4khnAtHm4JAI5H7z7II
X-Gm-Gg: AZFdTZdbzhoyrTygkDSoV3a22hkouBb3Vg+nUgQvZx8akYPwxKIzXGTGwKtd79Fbu9H
	FDHISZOlng6O5hCrNWsgR7aRautP5oSMHQHV3Odfpk7uZymyYShwwlEfR014YuCmgfSSL7Qfwr7
	PhmwYvd4i/Twe1T45UgfZ02EOiNABvQQZEgjF9v3Bw4tZaZH/ffoMA3h0vfXI3NGw+pp5jfkRCB
	cNWWuvOfcJ25qzDKjIPJCakHs0RHijRKNc94z6JEr6gAgzyMEcNy80yWtEiAYLw3wPv1sKj13U6
	sBvb6gmbhCn69StVe3D6o10BNJN8vubwRurtJGDI2cpsbSXRyCLTsmDKK2p+lgKbmu+yDhYnqjL
	rcvQWNUlk25mgjjmq8O9qIc+slXuJ9QIcsnsl/i7yqymL9U5YzEKWad5jfOr0nUK7r06WNzmipT
	TsVsWC3Zwp+Eb+kLHw274NCwPDwOHp0K57hlKeiIYTyUYmVuhm/oFlvK3jqUayoUQrpvJdpM5/g
	BE7FD/cjfrSebUgCp4tkjVV71YmH0iAaLE1U0y2Phyknu2zpiiVZP3/iQ6PMdOV5iozyIph14W7
	c4CySfl0e40wj2bMY4DjKHy3mwQ+dTyU8+GtAIk17SapAA==
X-Received: by 2002:a05:600c:3e0f:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc34d620dcmr76933465e9.16.1797174459442;
        Sun, 13 Dec 2026 07:07:39 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm176242915e9.15.2026.12.13.07.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:39 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ptp: Create debugfs root before registering posix clock
Date: Sun, 13 Dec 2026 18:07:36 +0300
Message-ID: <20261213150736.1791-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

ptp_clock_register() creates ptp->debugfs_root only after
posix_clock_register() returns. Because posix_clock_register() exposes
the character device via cdev_device_add() before returning, userspace
can open /dev/ptpN before ptp->debugfs_root is initialized.

When that race happens, ptp_open() reads a NULL (or concurrently written)
ptp->debugfs_root and creates the per-reader debugfs directory directly
at the top level of debugfs instead of under /sys/kernel/debug/ptpN/.

Create ptp->debugfs_root before calling posix_clock_register(). If
posix_clock_register() fails, put_device(&ptp->dev) already invokes
ptp_clock_release(), which removes ptp->debugfs_root.

Fixes: 403376ddb422 ("ptp: add debugfs interface to see applied channel masks")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, and CONFIG_PTP_1588_CLOCK_KVM=y:
verified per-reader debugfs entries appear under /sys/kernel/debug/ptpN/,
zero top-level debugfs leaks occur on open/unregister, and failslab error
injection on virtual clock registration leaves no leaked debugfs dirs.
Also verified clean apply on net/main (035e85510185).

 drivers/ptp/ptp_clock.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4d..d928654fe 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -448,6 +448,10 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 	dev_set_drvdata(&ptp->dev, ptp);
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
 
+	/* Debugfs initialization */
+	snprintf(debugfsname, sizeof(debugfsname), "ptp%d", ptp->index);
+	ptp->debugfs_root = debugfs_create_dir(debugfsname, NULL);
+
 	/* Create a posix clock and link it to the device. */
 	err = posix_clock_register(&ptp->clock, &ptp->dev);
 	if (err) {
@@ -463,9 +467,6 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 		return ERR_PTR(err);
 	}
 
-	/* Debugfs initialization */
-	snprintf(debugfsname, sizeof(debugfsname), "ptp%d", ptp->index);
-	ptp->debugfs_root = debugfs_create_dir(debugfsname, NULL);
 	if (info->n_per_lp > 0 && info->perout_loopback) {
 		debugfs_create_file("n_perout_loopback", 0400, ptp->debugfs_root,
 				    ptp, &ptp_n_perout_loopback_fops);
-- 
2.53.0.windows.1

