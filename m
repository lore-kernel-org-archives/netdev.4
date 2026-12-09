Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829621;
	b=eYTd3bZUw1fAm1wbcdkc9DCIsb3UYpr/P3dg0ymBwbKE3PRQHZmfkBlEH28gFrfLSR5V
	 XuQkcpn6CuhoM6OORiF0LiOonqapHU5CvSB9wgVNYmRdgXYyEcMWu24xbzxsdwUg3Tvtl
	 8493X5G70ST2RKk6T3g+0yNu1JS669+m03UrvoSrYQkkry7DS+7rZCEULTtemktU7dlwm
	 3nrCeh9+n4vx4vxgvVSCH9XWT7z6iGaeXBibIjtR5mR7ct+j3KEoYJfAlqPII3JqLdWdG
	 On8K2xB0AXyIp6edodYqdSXGf9cOlmc39IoZngY2DmeEBTHnBZmFdumLCmS+vIgtAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
	b=fACtu02YTLhk2lDIWo12ybwLU4LFMyVBNg/OTkJjeiDP01FjuQMscPObbEwXYc+EqyPG
	 06K1LBAUtBBp0K3FNmHXNYID7CsBmDbFFxoe5OZ6jTUo+Ado8TN6yuwHTA6aaajBo1FTP
	 +3crn71QFE1cFqnxRGvzXI9t0++OyZwhqlnSFkPdvryveA5jNQ+X1B7/lmdEuNMhgIFmJ
	 aq9MN/IyH7sIhGughiSQMXkEjg8CbOBNx1bCL3rnHxqW6xwGqvlT/46P46GGdOsSvxJCh
	 UXDVSkk1fQVa4TnKiqzhEBLacHcV1pJ4MZ1TPDpUFrDYC7b+4NxusLRQG8P835DZV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdEM0ZFE;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1E0606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdEM0ZFE
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5545be0390so143411966b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829620; x=1797434420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
        b=jdEM0ZFEzhJZAs8FRU1OTaizD+KMi5Y78WnOcnv3BcsNgeZipl+7hhrOV6PXl8JUUT
         AN/V4lkb2yJKNf2etgOJvp0QXdZsTM/7q8TRr82w0/C3BpHWQ6o0BvwGuavfjrBXIWYE
         hvX/gjKGuy+zmFGNOqplfSRyc1zyrN3yZKqdgeEs8VKf+yL+HYv6LbNJstDVwghfP3jR
         s4i9aT06v/noGNa5Hvqdfrecwc7kbE+nLCkiSwJCWS1igdEn1govRN/B2YsgcSrmZ8xg
         +2X5mSF3oFpPJaMjCyignW3/cgGtgMkStEqIEzzb2MqvEtEq+Gyj6Dz80W4wPqRhSip8
         u8xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829620; x=1797434420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
        b=P2j/ANQXJTBcLoMyrw1Xq+a29GhWJscrjmhu+KoELfwHIDgPiBl9Anv9pF++C0Kjxg
         tV++EyNm+93pQLhZYW8OAVHPmms54gpHvl1Zo0+ZY7A/Nqr75XirTX1w8AsnQPuPilzJ
         ESzOD8SHua+RF7v9waoUpMNQ2cwWJpabm87+VI8NhFppu1n9kiNITy2j3Cl3pB7l9DE7
         oa8u1gsC3p34dJlM7Hxo+0mHOpMygYhjKuAYYhFMMoaBOMy5joqKzxgZFtLHHkQau8CV
         mVZTXzBzP6mrdxYGGs/p7JAtwu+Ba72bu06uAbsBhOwOLrFQgwYIsflrOFaM/MNzDD4X
         E0BA==
X-Gm-Message-State: AB4q+uG4eUvaNu6mb21FCCpGm8hLe6/mpzrUNUETgVpn3E5zUz81XvWM
	7gFlLsKiVakBG/7jVx6QNSGib7iQx8Ejlmp1A5dHKXm8+HiZlMR46jeVvdayNbvZ
X-Gm-Gg: AZFdTZdMx4Ipe7kSeJRVAuNYeBXxzeBW48WHlnhkng1OqBw2BlVekASEkLaYG9vNqOr
	GVIMBbFLiK0qdvOWcOjcNkrYcLYxJH4O4JhZx05kJ5x/MC3HRZVoXyeOfetyQuSIiIDGF70csTe
	PErkSZHqvcrsgU7ITO5Ix+cuc4tkIaAj6QbscieRQhfTEB0Oc4KM282wUzTG9G6jfwydo61qaOB
	cS6p0cSd6w5YlogX/6TOqcyzXai5X5FErcaty3BS70dbV3jkMPin9yYMowyvkNRG/Yw3KUTzI9/
	2/JHfBf+Qm35+8M46dITWkVRMi5OLhzd+FRjdP3ir23KkAny377xg90KT50k9EOq6OOS69UjOL+
	egw+ygo5khztTSam4TBc01UqGfXYh6oVcvoiZslmlAnEJihE6qc6h5pTkikSuN1fkrrTL5eM2RX
	QyCfIbS2A+LJGvGp6di7P+EzEU0ldaREDxfB46ylI1XyoYrnt2KwJ5t7ePiE0zaqWLjhTkyxBAT
	vJmUvWYzZ5mgjsABnC0WNuhRkNM2uWMa9Sf/e2XC+zuJMrg7i2Tx2VBtTlTiPekT3D4mviH9n2f
	Da+lfCT+chmQfYqInYMv97bc4g==
X-Received: by 2002:a17:907:c387:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c55965f20a6mr245529366b.19.1796829619430;
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Wed,  9 Dec 2026 16:20:14 +0100
Message-ID: <20261209152016.3293927-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for open() that the cover letter of the RX buffer series, now
in net-next, said would follow [1].

That series went to net-next, so these are sent there as well. Both
bugs are old: the first goes back to when the driver was added, the
second to its switch to build_skb().

Patch 1 makes open() return the error when the RX ring cannot be filled,
instead of going on and enabling the DMA with no descriptor ring set up.

Patch 2 disables BH while open() fills the RX ring, because the buffers
come from napi_alloc_frag().

Tested on an Archer AX6000 with OpenWrt and Linux 6.18.55, with the LAN
going through this driver, whose code differs from net-next with this
series only in one tree-wide change and two test-only module
parameters. With one of them making an RX buffer allocation in open()
fail, each of 10 attempts to bring the interface up failed with ENOMEM
and left no IRQ requested, and the attempt right after each of them,
with that parameter off, brought the interface up with each IRQ
requested once. 20 more down/up cycles brought it up every time, and
TCP ran at 941 Mbit/s in each direction before and after. The kernel
was built without lockdep, so for patch 2 this only shows that nothing
regressed.

[1] https://lore.kernel.org/netdev/20261202095611.156840-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  net: bcm4908_enet: fail open() when the RX ring cannot be filled
  net: bcm4908_enet: disable BH while open() fills the RX ring

 drivers/net/ethernet/broadcom/bcm4908_enet.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)


base-commit: cfb957f319843eee290c167877e5ea7213de0680
-- 
2.56.1

