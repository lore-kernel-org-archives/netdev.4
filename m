Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410623;
	b=vzm2/E4FcFdrUhg7Z7UD1zv/NRLH6zNfr6J7yfLWvqkDmVRgCKvajaQrEs42D7G9u9Ti
	 FXrbUH7FoNQucpTAj3W5Y3v7CgXGlwU0xG0bVaZfQyxscqG8iPex5QJOGPS1tvLavh1KF
	 bk9xneKoI9zg3+r+ZgP4DEvZ43I0oHUc5Jk7vTdfAuWWNfgTc92CtIUhHGkEqmHah02T3
	 liI9tL25VL09QSViBvahrWldEHG0QjhZ+0I/bfAO1/gODjSdup1utRcARpgeAvimEU2Cv
	 dqgPAD3fOPAmJFmqJv/2MbkdEPc3SqPqYgV4O4ap/yb4WiL+GphuvoYpXLK3GCZKSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+7tIRrbgPEqJmZsF+dPoJ7u6YlBsitgh5pprWruhIj4=;
	b=lcOW2Dp0iSwzain/0MYpmGj6N7yhoEaFFekH3CIsD5eu3g8/I6a3RO3K5OygiKLcmJeA
	 uoDL8npRIBE/5Qq9MZeR3WQ81X+v4GhTY7Lxv5NCe5duCb1j4Ukm/ZTTD9DXkLQ0+UqHL
	 OTdjhGqz/YHXGUY5YBZXe2PqaDX2dxrYUqJyvOCpJm/BbMHMhoemXdBRj34+sGAzAgZbP
	 EY5X+bzq+CCayMwgUd/5Y46Cf8zeEiNQAUzx3YRxSsqL8OBe0LolNTX13WYfmVxPWJzIp
	 yIiTkxlnUx0GD6yBTuwrTS78bJWVOTPD/H2C+pVdfgTj0aedSB6GrVKPTYrvtvFGz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjwoHxjY;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05760606A695
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05760606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjwoHxjY
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1597121a12.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410621; x=1797015421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7tIRrbgPEqJmZsF+dPoJ7u6YlBsitgh5pprWruhIj4=;
        b=EjwoHxjYMP7Xfv2Qp5d40NcdpAfk5o98/CsH+LdkWqN6VxrlOg06PdIurer7KLvRQa
         IETTqZpe38c4eFLHVlLAjsdmSqDty84MUdEck7uY0829Yuws5tGjh2Mbc4UJIDFa0KGz
         63RT7rjLfzR9mFeWZKSLd9wlrPS+z9Ccoeh3eMR7jzgB8lyiWkNft1Kr0y00pC/3ip+V
         mfINvPSjQZ2Elh98aXBvkiAs05FvwUtZcFHSDo9tQPeD7dspRUB6+XDYKf9RdRiOmBTW
         KVxM544qVzZWicbrPYPgaJ+3U1AKN3uGEpVsUmFPMR72IDt9683kU3KMVoMOGZRrJ3Cg
         DwqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410621; x=1797015421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7tIRrbgPEqJmZsF+dPoJ7u6YlBsitgh5pprWruhIj4=;
        b=Rh69iWX8+0EHuUlMkYgDz2HUQNPkvlEGaKPyONAdzLgJeVKINFMWJqdvN2alvQKj3i
         bjD/Pq5iU1LDh4Ygmq0Ra9vAjNfEY7j8N7WmKfHcTn7PbALf0HGy7/fOwI24CstZSk7+
         cHCS4/xwAoTZl+97MIHQwqf8VzRaZWtmWZ8WRTasBt6KhWfNoFhiyeB4FKzDhHXHy5MF
         t+FYPbIY7bBG19aFC3FxaG8ZezKZZiMNFLI1XMnq7+Cz3FiEeDt9GLacE1Cfxd+aLwI1
         Eqq9yhHku3+9X5cj74YrrfabmYH4njhY4ZaZxvR0I1ILR2dX9OwMuS/NOJsAkhAd/ILS
         siAw==
X-Gm-Message-State: APuU4Z97SRuFN7tvmO4rUrgR//xbN3eDCm2SrhclMWI08k4yvr72ZFEJ
	G8+GapVB2pf3m/m/KRN5AAEZhmtqvxveO9nYGukYp69FeUZJYnHV3huE97KNuZiJ0QM=
X-Gm-Gg: AZFdTZf8yUOufmH11aU89c599sC9FoBPQbp+qyAUQ0qBgQrLITjptGGJodIZslvwwRQ
	yez3LO/pPiVVEaHaAzqeZWz5rAp0AszXpRkJ+eYnNvGPE+9y++rnA50mMcOCLCr2VTYb/WG64RA
	1LB4KnhBCm6yPHoYmaNrV6/fLkOT/ZfMX7iZlEuC2odeWraElyFPzmpAF8bCffaFZoJICYFSDpA
	9l8kjGANymuxDdWOLVpDG+bOE7cu2Dz632ZJw3+2yYEuo69Zaf/rtyQPFKOYWOSdZ0TNz3KJX1D
	LcY58896vdfwvwTqQlhaOnrPPCmeiPE5lqtDkgOgQOicL96FS2pkaUM489H9Ge8Q8Y+u36Ur/gb
	Pl11mhDC/Y/Mug46PZeE9Uv4Dc0MSPw5ynfHNFHn4gVc2UpbYyREHWLRaKhO3KBuGWSNc2U3+8x
	nvMJLXsrHMyoEDAV56Ie/UMI28FYKvDSRw9Sw1KNtJMxJkEy3+4CxtCo+VmMJWECWUrU9F0K2WW
	Q85kF/joEO36LEWtSF5wlT61+GJ/OrQfRhLwF/fgQOUegdYOoSa6WRRjrU7iotdvOk1SZ9ogrGc
	9ERQw+1zscYwdhmsr2L8r2UpVWEB4eXzyKaUYr8O3bRjzb0AhFmf8dzzchiQTZV4jx1BsWCp
X-Received: by 2002:a05:6402:1e8e:b0:6b8:8638:4e58 with SMTP id 4fb4d7f45d1cf-6bcc224adfdmr1944765a12.33.1796410621292;
        Fri, 04 Dec 2026 10:57:01 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:57:01 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com,
	michael.chan@broadcom.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Magnus Lindholm <linmag7@gmail.com>,
	Satish Baddipadige <satish.baddipadige@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>,
	Prashant Sreedharan <prashant.sreedharan@broadcom.com>
Subject: [PATCH net 5/6] tg3: wait for NAPI poll callbacks before resetting hardware
Date: Fri,  4 Dec 2026 19:54:49 +0100
Message-ID: <20261204185640.2332668-6-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204185640.2332668-1-linmag7@gmail.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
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

After NAPI completion a poll callback can still write the interrupt
mailbox or the APE heartbeat. As described under "Call sequence" in
Documentation/networking/napi.rst, napi_disable() waits for release of
NAPI ownership. A callback can therefore still be running when reset
masks interrupts. Wait for a network grace period after disabling NAPI
and stopping TX.

The Broadcom NetXtreme/NetLink BCM5718 Family Programmer's Guide
(5718-PG107-R), pp. 148-149, describes masking interrupts at the start
of device close. Pages 232 and 234 describe tagged mailbox rearm.

A driver audit with Codex identified the window. A modified QEMU guest
used memory-backed device registers to record write order. Holding a
poll callback after NAPI completion let mailbox and heartbeat writes
follow the modeled reset mask. With the fix the writes preceded the
mask. Loaded watchdog resets on a BCM5718 showed no late writes on
either build.

With all six patches on a BCM5718, ring_reconfig.py passed channels and
skipped reconfig_tx_stall (no combined channels). Changing ring sizes
resets the PHY on this 5717-class ASIC. The ringparam traffic check
timed out at 1 RX / 31 TX with a nominal five-second startup window.
Peer reachability took 8.7 seconds at that depth in a separate run. TCP
then passed in both directions.

Fixes: 38f3843ed6bd ("[TG3]: Use status tag to check for new events")
Fixes: 506b0a395f26 ("tg3: APE heartbeat changes")
Cc: Satish Baddipadige <satish.baddipadige@broadcom.com>
Cc: Siva Reddy Kallam <siva.kallam@broadcom.com>
Cc: Prashant Sreedharan <prashant.sreedharan@broadcom.com>
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 88f2062f062a..7ccb78222518 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -7500,6 +7500,9 @@ static inline void tg3_netif_stop(struct tg3 *tp)
 	tg3_napi_disable(tp);
 	netif_carrier_off(tp->dev);
 	netif_tx_disable(tp->dev);
+
+	/* Let pollers that completed NAPI finish their last MMIO. */
+	synchronize_net();
 }
 
 /* tp->lock must be held */
-- 
2.43.0

