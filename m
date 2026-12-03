Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258906;
	b=uEKaMla3FBRGOCCT/AQNbixtdiB2O26BoF/+mniqlwmJ3OmOq8VdxLM5dbSGNs1JbJg9
	 i0ZAeq+vtsRQB8wgsXpn+hrSefaa1H8JoRbK7svUvMIkN4P1aDPP4VanOboOGrN0iUVDE
	 YK9YCDiwqL0tj6ZdEsVTsvP87ZXEZFIm6D7COU1L8jotT0djuAHG4MLxUBgDm8z3rSsFo
	 UlX3uncGj5mPYIhXOD2SUUzsThUqibOrHIlCMCkpSsXQiU0rjWu869LB4uOnqt9ZZYzhg
	 J2xwGPZpJiXfJ8aX2WI9+rr8mYhrhiqltvzgQoeGW4Me3BM662DnW2hFRumP5vk8kiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258906;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Kj6uNjxjjm7e0+Jhkwebd4pm1Kt/058D6kkLjqHg/kM=;
	b=2/TWjhZg3sa990tRbcGKfTjNkK5KQTgWQXkCpS/WCliXPPM6GYTP9Ql9Sy6G4CfsdBX/
	 ST8qhwVpWpXb/b3Kz4XWju23117opGG2mq2LJFxDlVO3rHUEIc9F8abV7StbpC3nZ+HmE
	 2QJULnUbDLgmLhXUSb+g3C8AHOdDllR7lkVwMqKxM4fcdI2sdi326BoWU+xgLUYfkdWVo
	 Rl2fM9Fci7502u3qxfaZ1yj0zSgOIwK4i0f7lDNnoNlUwx4hI5mqzKaV2KszP7PFtZqHm
	 +2pqMjZ+4QMLps9GiHvdtrBrpEvtld14Uf4365Gt4nMxZxA6nSHctK1gwy1GMVivfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BtcDVV+b;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17E7606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BtcDVV+b
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5736196a91.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258905; x=1796863705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kj6uNjxjjm7e0+Jhkwebd4pm1Kt/058D6kkLjqHg/kM=;
        b=sPKBIUASq9sH17hpY/1X5y3EhAcFOFFL9u2tubaJWzxLY6VQf4gO0+1MujNjgxNULW
         /HWNyDrBwHz9xSHljZZIdoZgxtevN6oIhH+z07KeioBrd901TnrANTfOdy9RaiAaG/bs
         BInOG0tPJC9CuaefsP2KoNGj0DAljdlsVlrPJalzDIwtdyn8U8/uUOclwzn2rILdXGrh
         JDWTU7A/AGc2e/5RwVk/ne8SsN+o0cQrSWwI5V3LHKlIjS9cq4nznx4ekSsZZPFnCHfT
         lXEBClSU7Q5jAhJ0RD6ows6kAU0ds1UjlwH3O0kvbxoy/1hdCXpTdXpbLw6dm3st8l7o
         C8Ag==
X-Gm-Message-State: APuU4Z/IQDywMhVadCjD/avQDRp23yyfVLHvMSD8M32xkITbLSfh+Kzk
	x1/pros+kZDhG//biSCXWz9bUS6XXprkdoJe0NZOC4oOinNIp6QYApPwJCw0r4E5vs6GBmHNrwh
	Ad5KOxXC2DPhr+NKlw7XH5zOknNGytICq/j0MGDpBbVgZkgLOAZ91D+bEvkgxZnV8LKoVedI/mH
	9V9zrUVlfY/txg5nrDa+IJfNdYpuNfM3XxTPIj/k4qphvvwiXPjt3RTkeOjdSy23Lop1nfW/+Kk
	uSUUw0t+ugAvwEM
X-Gm-Gg: AZFdTZctq8xhkwYv/TkL0+1JL/73EL/eQvJ7I1FbPDYpc60u+yFZ2uCGWZX6Is/Jir/
	f0KbRTmnhl2n6cZHO9HL7PnV6Z3cUaLS2/DHEZN3ccCDCbVMHVZLBniHbf1xqAaUQ5UAgRgepL2
	GimQMDZWTrkz14rua+5r7jmBL19FldqWPY3mG+/sYjuxeSUHyFymS0ixDdwvlKyhgALrtZojge+
	dJHH2FdwJNbr/2dc59D1ytKsdwSRWZ+XnqSHwT5y9spIYhZV+7xazFX9WvPRqQIAVmO4SfFY6rY
	w2FyYbKYH5rh9FWFRiZz2tZMtHwbjM9wctELiPmcqz/kF1/7t4RracpEgr24qmUDU4atiLTJjfN
	xzVMjUgxNVLX0mphxy4TdGJvRkjrGziXUWYvhTUT/564sy7ATG3Hz6cDLaBkUyglJiWEGDujJ8L
	cTcspwaQGaRkx3Gr06zjKgyos+jb2vgfFT/ixNrhCQ
X-Received: by 2002:a17:90b:288e:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b41c92a098mr42610196a91.31.1796258904702;
        Wed, 02 Dec 2026 16:48:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c762ab3asm684708a91.1.2026.12.02.16.48.24
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so9022160a12.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796258903; x=1796863703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kj6uNjxjjm7e0+Jhkwebd4pm1Kt/058D6kkLjqHg/kM=;
        b=BtcDVV+bcqmnNuaaR3EYxSrN+qUIG6lsllKBfFkNp/cdSD4BNwbq52h9yJWIVUKX/8
         chzjRBDt1Gsr8ObsRRhjq5r6JHu8/Rl9okqBwltA49zlTF4hgfLcjqFPZ4ckIk0GKj26
         B/poKR5HKsiz/tgkcTnDnlXjmiGl5+flWGM2c=
X-Received: by 2002:a17:902:ce87:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f04a4f0945mr418432425ad.49.1796258902855;
        Wed, 02 Dec 2026 16:48:22 -0800 (PST)
X-Received: by 2002:a17:902:ce87:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f04a4f0945mr418432175ad.49.1796258902384;
        Wed, 02 Dec 2026 16:48:22 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm206579735ad.26.2026.12.02.16.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:21 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next 0/3] net: phy: Cable tests for BCM54210E
Date: Wed,  2 Dec 2026 16:47:59 -0800
Message-ID: <20261203004802.85707-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

This patch series adds support for Cable tests and wires it up to the
BCM54210E PHY entry which is used on the Raspberry Pi 4 Model B and CM4
boards.

Nicolas helped me with cleaning up the code and as a second person
testing on his own systems.

Florian Fainelli (2):
  net: phy: broadcom: Implement cable test initialization
  net: phy: broadcom: Wire-up cable tests for BCM54210E

Nicolai Buchwitz (1):
  net: phy: broadcom: Time out a stuck cable test

 drivers/net/phy/bcm-phy-lib.c | 198 +++++++++++++++++++++++++++++-----
 drivers/net/phy/broadcom.c    |  67 +++++++++++-
 include/linux/brcmphy.h       |   1 +
 3 files changed, 238 insertions(+), 28 deletions(-)

-- 
2.53.0

