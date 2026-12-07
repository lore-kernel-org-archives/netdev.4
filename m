Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607366;
	b=T8LsgZyIWX01v+yQS7bq6t5ufp5a7Fy88/Zvfo0IqmK/v1OcK/KRNAg6TFjnih0JE4jO
	 69c/ZzQsxQNVeqGwDr9RrKPSEzjvSMOiwh+B/+nFf6Guf+5BjrhKjI/DgAWecOcpnEpHm
	 wPfTXao0RoPWmBYTSaNNWQjzEFb6YMBRG5YrxZX0BuLbsqQPSfoO1IqbDMpqWO7ydnNsa
	 3q7osjfzSV8WBaZJgx9wZkd6V67pCEVOKtj+1ZnKpyBW7LZ7qAf1r3gXRv7kPxFRrAMoH
	 dsoH8shqhX01WZ3KSqAU5YWLmgBA70833wk2Q65hmRC0kNaQjDA6/VAv6IfD+e7olRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
	b=n3CoNGb9h8GNCeIYGwHKsI+QMNZcfthaQ/JTAln/dQF5xIrPxbqFlk+IxO/u9Mv6fH4d
	 6r5isnRLUPcTv6L2sR/uz7+s04sODXysPboulqUmxhyY365LYrR1y8Ji45HoFR29jwN98
	 4whQcFC11GadB5s1vlHVNT1hDOm9aLke/LJoZTOz6/8MkAhRSnCLhfxjHlArTUuOU+L5H
	 7enEgIT0ttR7VHKE+s50MuHBxI99GqaVUHUjgTaNqXup1N7fQslZSXDCsXeLk5lw8QZtX
	 8bFn+yPo769fOydTyzNDk6jo3aLFxfxPNZUhu1aA+Mvbvcrh2/V/2bZA/a+jkWUl96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LktL8itJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E549D606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E549D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LktL8itJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2405501f8f.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607364; x=1797212164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=LktL8itJrbbqEOnpF95uuMp0MlnpqBFIoXa27+h6rHSJw3ZdcF61uLHNFFLSdjOZ6L
         bl4pcM6sd0iIry2bZ3gJ7jy7kClh2LgMk2lGzJCjARYgBSxt4zjKLuoWqaSV6EDXUp9/
         VXO/GFiqwgsTsQXKL6dZDcQ7nme5ZOBlGsRZyJb7kLj8rcvHVyO3gHPCpKM6zUBSls9p
         wMpAu835NsEoiLokhxSxKEbeiOc/3EvwPWkirtVowDguj/g/og4HQv9dKXnZan8bY4RP
         WPCjccC+wwpxJZmOrzu3dLCD1NNB9IeTJyGPXN7gD2aQ+2OAwXsjuV+94CMDGQrqh/b9
         FAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607364; x=1797212164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=SvRfVYH8j6dX4IZcffWrlpDemUUnhzWSpJeiLXBkVrddRDCIw49Dj0sqoeKP3tAcsA
         x+hBnkIWKx0kAohHsbazfQ7VzPRTaSXhE05llBrXy8CmtuRn5Q3+Sfevk5UwkczUS3U/
         6C7F2jgntwYwzIRYrj3AzAzygPz0DIN31Dp0o4tmLvoAoEkUNvdChD/+KYJ9I3cAqP43
         5eMH78ViLVBl5leslZuC+gHze/o9BwHgVl83tw/ESRtrY+piq7p/x7kYUQGmV1DmzK8t
         Ahte6OqiyfkQE0mBeW5A2ka3yfYdZQCcjvvKVSUGPxvg3pbKuuf7fW4QzPUAkMluJlIW
         Kh1g==
X-Forwarded-Encrypted: i=1; AL+hErE/dpGgWS3e+vUCDtCXxWPBRzG5lV96VkvuIQV7EuNpoe7aesDt9pbiJ9mvjw1C+pRunYbMGr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC5XGPLtmQpxbjnUF5QvnEv0YQqv4pYQ5eSaPN8e0Ca7B9vMOG
	zphESS8NSxniHxJ/ZUJVaL8+Mmpw/w6vdc2TOtt1L1EqrXuZ4mD0ZUaG
X-Gm-Gg: AZFdTZfiivQsqPmkBjjMSg4LU7zwXYQu8hXIITnd4Q+ZGVFWOpWL9FhN8uy66MG+m6/
	YWn4dPLrsnOjUIU2hnnW7xTIOjEcJ2bV5Dz+pqy6NTToTJu3dkch/To+FmH5wG3VdFxbDHD5MAp
	OaYzvOFQZI8GzK6KyctrVYzuAiakMwGUn6xJQ7RtNqFfXabncVLGBr6u4j8ZCseWwa8iRRtDnsJ
	qJoHWs0JpxUFFTFlDlMhIhrGWGR9/zt9VZ1V2Pl3Kjx2MiseEDmKJ6swmvtX/DUIvsQTOH8YTeR
	fp3kEOAYPLtD5TP1PktkiGtu4tJXXoNzya6TGFEJghJ7OMxLmu4skRiXQnzI6WX2ey+4N4bYAi6
	ToFbXqiLPPReec5NRKqvB72QwLjz3u6xmQySAsEUTXCEEDRAUrOUB8ozQ2kVIFAdAd7rERHVmHk
	chD+YxiIjjdMsnTF67ebKPtDwl1dgaGPAjmAP/1LZqRd0bAZRd1oTGh0nElrRU4GPJSm7YKqIZ9
	lcaoNEkhP51cB0j494PISzUOimCUdq7UtAr/rgyY7azyUJBmnYWVypEkjc34l/7LgF3Z8Dnb/np
	0XsrL5cbGQsW/lp6Da2Y7bjZXHudtZOtJ2tZSp95Os0b7Q9Y1A16Cji8PysxUily7dpzaYeOzlv
	mrS5c4O5GM0MdrAVR3hn0b1iUMkgp+omR2ck9ePay
X-Received: by 2002:a05:6000:4714:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4d1ec16d2f3mr15481506f8f.47.1796607364147;
        Sun, 06 Dec 2026 17:36:04 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:03 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Mon,  7 Dec 2026 02:35:28 +0100
Message-ID: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This small series adds calibration support for Airoha AN7581 and
AN7583 integrated PHYs.

The calibration logic is quite big so I decided to split
the driver from the mediatek one to keep things organized.

Minor change were needed and just additional symbol to use what
is common between mediatek and airoha PHYs.

I followed the naming pattern of mtk by calling the new source
airoha-ge-soc and related config.

The calibration use lots of static table and software calibration
at runtime instead of using efuse to calibrate.

There is one pecularity where some register and calibration needs
to be done on port0 first and then with the related port.

This is O.K. as port0 presence is mandatory for the functionality
of the integrated switch and it's assumed to be always present
on the MDIO bus.

MAINTAINERS is updated to reflect the changed code.

(this was tested from a long time and also verified by Airoha for
correct order of calibration)

Changes v7:
- Readd missing patch for __mtk_tr_write
- Better handle EEE
- Better handle master-slave config
- Better handle locking on trasformer selection

Changes v6:
- Fix deadlock with phy_package
- Lock the bus when using the MMD package OPs
- Better clear and handle cross PHY register
- Fix non negative offset in calib table
- Add imply for Airoha SoC DSA driver
- Fix wrong documentation description for function

Changes v5:
- Add review tag
- Add additional helper for phy package
- Use __phy_package helper instead of phydev_p0
- Better use lock and unlock for phy package
- Configure base address for the phy package

Changes v4:
- Fix typo in Kconfig
- Prevent out-of-bounds for zcal_ctrl
- Protect concurrent rext_sw_calib_done
- Validate port 0 presence for calibration
- Correctly set shared local variable
- Use phy_package_init_once for shared tables
- Better handle early exit restore
- Better handle phy_select_page

Changes v3:
- Address comments from sashiko bot
- Apply review and suggested changes from Airoha
- Rebase on top of net-next

Changes v2:
- Split header register patch from cal_cycle part
- Fix missing EXPORT_SYMBOL_GPL

Christian Marangi (7):
  net: phy: mediatek: export __mtk_tr_write
  net: phy: mediatek: move MTK GE SoC registers define to dedicated
    header
  net: phy: add additional helper for PHY package
  net: phy: mediatek: split Airoha code to dedicated source
  net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
  net: phy: mediatek: add calibration logic for AN7581
  net: phy: mediatek: add calibration logic for AN7583

 MAINTAINERS                              |    9 +
 drivers/net/dsa/Kconfig                  |    1 +
 drivers/net/phy/mediatek/Kconfig         |   23 +-
 drivers/net/phy/mediatek/Makefile        |    1 +
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   59 +
 drivers/net/phy/phylib.h                 |   78 +
 11 files changed, 2686 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0

