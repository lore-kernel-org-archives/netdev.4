Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404304;
	b=nzqV2+BCZomble4DlUt8olhu+6sgD1/mQyOLtF25obOCHRUiwonIZWjiTq0ujaakxNwg
	 srMvtdtG/06Zw0vUNHkDg13nN6m2PAKlPTnvpaQZoDgUm7huAR6wKCtpxNmN0763tOTg0
	 IQtsqcJtiMtNJuAdb64MtiVH1UkN94Cb4gREh3GKPxdlDXcL6fG+fAxldwlQqgoOMdi5h
	 /YB8jCsydEKnhA8XBRXq96g2aRTD6yeAqiy7RYA5RKeuou8FUKgKKNvALPNbmUq8C4zxU
	 i1KUmtmizgcKm41WE0nji7NHV9CQh/t2I1XKDmzTM4QPENyvJxu1D7MUgh5rSjG1aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
	b=QWEqxYfTZmkLePq++dBP3B9fERpS1aYiyJlqWQtP8CevfrZWab/AgyFd/zK0/WbxB8WF
	 csNYEnwgA987Ezz5jCl352CWR2o8UUAm2GAGC2TpPTAhddkvNmeGDUPDDhqsUIOhKBsf3
	 Zy7kmVWPkvGCLOIZeIhu9ZxERjpCYJPH3qBMh7Sx5HJtyAMPt4sRKVJrm/R7/xkTctlTi
	 27jtY96N5RywT0PPs/be/MnLm+x7eaS/M4CAeydF0QEOw2WfmuLPBALhzUuSSonJ3Rqws
	 gUxbf6HfQHx8esHFHQZwk7VGbH6u3MxnhObaTpyJIo0JnRQmyvt5GyWNjuO9xTCz5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkBAgrYY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80BA606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkBAgrYY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13068835e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404302; x=1798009102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=jkBAgrYYJ91lqWoGh5Q65ehmE4OseSshHfbyN640QZ5M36N/IDI3fm1cccelz5ncNC
         H/kSxCUel1B0PHf5jG4gzKku2XJS3IeW24g4NMUf1BxShTpX47ELVXyFNPiIukTBDrCt
         Gizq+VBkQs4Ae4tJP7Cu70NyWEDVw95RSKDWSJ9tflIBwcRUhFXELS/gQgBRIB29DK4c
         1YPtudo/cFe5naNKOU1ny9WRsiZMAAk9mqqy7ZKXIaq72Y3hI3XYXsB0eFMlCzdNvvBI
         UhBjSJ9+oq2f4X658yWK1zlQuAnON2jMOeeW/tMtx+idz22G5PXQuMNcUabUdaEVsQtY
         Ulrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404302; x=1798009102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=QSlbgWjOPSq8rjgWDdmQM051fhSv5vS1pHw5VPrzdqk/ZLN6VMqG80cwssBjIqezzz
         v/PqT5F/b74+ieR14s14X2UV5qTnb8VqnNLm3ZFlHZzVW56jCRiOkanKegyaHD6VIqPX
         5L1Jz/5UjgrsXk+DQGc2lWH9aLeGKcqsv/JEnWD5TTHsAC+4leOxdmfPyVz0azzqwb5m
         NncT+jZ3FzXjMnfqyKUOUv44FifACvqdPuNjg+RCegjx8cpOf+P/YCmUlx4cCzQApDBv
         HTJpeuBORV6WTTiDm9R62jhx5AjyYg1qFgZOB1cASodiG+uv0ZaK+gd2fGfY49bjZSVI
         16tQ==
X-Forwarded-Encrypted: i=1; AL+hErF2uU+JZZC6ra5RTbqiLLjL6eLVDevXHZruMxb69K8w2saNURctzTYPzGg4uI0IF79pZOLUCdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQw9OzxiUjqsH96AKRixusLYlEZ7dj4n471xF+UN2DD1QdvHXL
	oJhDGcJl92WeRO29hdbA9fktjomE0bWWF71WoFcmXQBzZXXlvH0/8Ufj
X-Gm-Gg: AZFdTZfDtICeHRhVZVUh4THBD7NPINBNlXDVNYkG81fqnu1DfEOMBdgrzfiQP9Uafn4
	IM96ImxzzZTmhKirYD5mrRHquqzOo6o1CLi9eZSTMNyfbbO50PDNoEl+hfAU+iN6crmCDb/tucX
	x9ZvqnSDQbRj5qI/0j4X83QWXRi04UWMy+ednZguOUnAVS6+WoI2h0KI6MW1O3hJrr4vcR6N6p+
	KLr6Ae+3X5keI8Nd63EvGeRmsWJHIMfIfCVSnHMN+2iDsbB128grPAfnEeeAjsxwARm+Agte687
	3y6xzEdz2WErdV8NgOLJPnAflYf7iQ8AsP1/tfppA645EqxkVQGk8C5Qce1UA9typWqV8YybuIu
	LcyJYqO/PEOZ2wRIJZWcwTEQiSMSp3c5c2ckBytdI6wnQ/dOu/9imFrx/Aayf7uQitvdaGdZ81v
	5aqYlhtPv/3YuTxr+741VeSiH5ku1c3IjvM+IM3eOaW+5cROH1qjWywhFlb/ofQj5thmBx3Gn9d
	U+RoEQMPYah3y1/yLJCkE9YzevFMGul4pET2Hq/KuJuhKPuFh1nhjcfU6nH5cbxZip5Ofj8dvxN
	waAkil0/YsXVLhEtx4+YVAl+IfY5PvhCom7F8/vc+1jNFHF4NWyORb+flc/gtdFGlBdQCHysGk+
	y/5p7SwRnAnkZtpnwP3MH73XOOhIsTjqgHv2qz8YwoDdn9ZAH34N3PFk=
X-Received: by 2002:a05:600c:3f08:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bd936d7fb8mr23353085e9.35.1797404302073;
        Tue, 15 Dec 2026 22:58:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:21 -0800 (PST)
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
Subject: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Wed, 16 Dec 2026 07:58:04 +0100
Message-ID: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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

Changes v8:
- Fix kdoc warning
- Make the calib table const
- Reduce too long lines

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
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   61 +
 drivers/net/phy/phylib.h                 |   82 +
 11 files changed, 2701 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0

