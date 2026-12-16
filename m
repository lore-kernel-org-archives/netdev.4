Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404310;
	b=nnpjRz/wAtJW391oMiCeAnJHkZ2Xrwclh63NNCT+LnL/Mn0A+OMhsUXrSzglM/GSkDQp
	 ydvIF9UwASHW9vh5zO7XP4yKcldzsLkGJhE4FHhoLxZgKx4Ot2zcJKqg2Cvx6A6sTnA6j
	 es/MkxnR1CisoOiUxtZXJIfwRRDFGCFqXloUR8k66sOsZzhQT+FMaI3R6lrwXE3XmxztU
	 zklTl9FrVq0cvKL1sWB3pjYPXlIKJA0TLOk3WkhhmNCBI7arEhHM4FREMMsShECIYCfPa
	 X9cj2dRjGQkXAgPsnv8H1x8z1OHrjsuUScAYhAXd8LQMwMsvjXW6wDVEW3HxaqVFlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
	b=BamQIxniFwGxTOUMMhqbtg16Ddbq63eyQp1dUbKKB5Q4gBjU9X2JAb9EhYBa5hqkYKv2
	 gr/SJs3z1PaIwBXdFy5HHYTCkPdbeA25mK3/pIPlMGsA1Z2lp5GjhvXz8LXaEmj9eAgOH
	 CWNWszF+/JLRPCtPJbtrDwDOglAzHdAuFPVl3tbiG1QOkugPh+5F0pzQOBfTUkJNcv3Jk
	 SwKY1zVyZr6zsZgIBAEYJRaifa8tpb+rtfV0Pyp62H0XtQyCcTgnMsZyCtDzwwrqkY+XF
	 zD+gy4nym6sOstL/TWFXcPwq0+DMyIDNx/byk8M3YobZbWIYm+kcGdHqD/nCBkYjpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfPg2gF8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D578F606A684
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D578F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfPg2gF8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so13951935e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404308; x=1798009108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=LfPg2gF8AB/fEeZ6XnvtDvGL/i3PmMnx/AWz9n9m1sFhP8Ablbpq+rzDXyq53dszlJ
         dvN/Rjcuuey0zV+bJCw4s22VzrJzeDp+R9xe0rAtN2R6FOGNgA9kk8gWxsjC+yxSGOhp
         3X19b28zKhH0rdej/cg4tdg7fsMi/yZhvNXQ3zAfIzmX9avcBo/yM9ea4424UTYzyQ7/
         kkTQ9d4ck+YZAIjM56L9LFOajHeNJG2XhSA1ghDKub2dEfJJEwB84kHh+jT2ohtmxQG/
         1+/q4j64hleN+BZCKguIXQ517RMJXWSpMc2H5ByBCX1cwbBR7Vxmbl9tLkDysmQ3dubl
         Jwjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404308; x=1798009108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=GuGZjAklBF1U55Dy4OCP2ziAyIUwu/V2sxwwrSehe/wstHxk5RuRHFJg9XefO32Hj3
         hxkzyB2sWWFrC6qQv0W1dnGhqWfa5dHdJUCOjj8Pb4oY/o9LCo9ifru0BuFSunQNjDAA
         6HvCcJSfcQZ5J5Momh0UKsFRXvaZnC1+AaOg4/hNrJzOj7Q+VdrDXSUez1on1cG+/7K8
         j9L2JpCp41LzQqejEGlzHGTpPCtdEtk4aXjpuKzavRldatOp+ebV+52D+o/j4EpqoEzD
         5aSRa4D7/qMc03eZ2wlw8SlkfQPxNsTDc2TXUdYs+n/LVuTSvKeVePW8PRex0RYvSKyn
         KHbg==
X-Forwarded-Encrypted: i=1; AL+hErGtUGmLo7vKZn4LPnWbCRczCF6f4LfPouZDexT53gWy/6VpraCgbyjK3U7awdJ8ccR3SXvEbnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYfmFGA77ZRPeEhTSxs62B++lNC+mrUNSv8drkAhaTFQhK9P3D
	cBs1zk95AgIOGST3UE0Nynrh6fyNboJxd40kkNuSkaAMCANNXTfIgrsD
X-Gm-Gg: AZFdTZe8rppjvJoYvcsNGZv7fsiz6cInT1c/3r2WzFlqtn0+erRhP0lGH4aqr9jv/q2
	XjeLqs0XGbKDqHcJzozfzL3OlnT97GjcKYYg4L5OcewMSVTMdcff5Ptg+Zmy2xZ7NPKteg++scI
	Xvnmd5llgCrm4oMOBc4Vd7OhXcMw5pMxEsfCKDBQEw/OZOqPElTNDlBDsd+bD/vD4G+KcB1sgw6
	tLPzx6ACYxKIEftXYGYUKLXT9pfU7pzetRBa/00qU3UChJaRtArwt5lfNqXmMv/lalkRxTXWu4U
	IunmQgM1EBex1VazL7NyNRqX6UT7uC8uqjCR+kkOTBOupHpR3Yc4jTEV5z8D+gxHZ2ulkI1vthM
	+9n5TJjL3Jc5p462wVnqQyXVoGu0TV6MLsS+S3smNLBn/WH9iRhYXgMPm08hAwz8EKfNPLywx5x
	Jt5bcOF8bomOz/P6UbTIeDiaKFVd4mwoDwGfhfGZQBeCJRJMONLMPYKNMFRhmY+Yqer7iISDk3Q
	VcJ4RhRwMZVeAmcs5w1NS6phZ0j5drhXxUexP8wZKkfGRuqEWC94684ewXiXyCPQ2aLLCgnyHx3
	Iq2BFnsWM5wDOikAOR04PuSpvjsY2gJHW075R8yP8WPI2HgmjpqcbUngZTpIq3Uqx6CWidUVzud
	nHdPFUyp/hyDl5ejFuW9QPmRLHxI0RXWOpg6Nxji3NvpoURdue6PWvl0=
X-Received: by 2002:a05:600c:5250:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bd936bde90mr22997005e9.22.1797404308209;
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:27 -0800 (PST)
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
Subject: [PATCH net-next v8 3/7] net: phy: add additional helper for PHY package
Date: Wed, 16 Dec 2026 07:58:07 +0100
Message-ID: <20261216065812.1788737-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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

Add additional MMD helper for modify/set/clear and poll register in
addition of read and write. These additional helper follow the same exact
implementation of the normal PHY helper.

Also add a helper to derive the offset of the passed phydev in the PHY
package from the PHY package base address.

These additional helper limit complex code in the PHY driver that requires
additional operation on the PHY package like specific PHY calibration that
needs to operate on a specific PHY address of the package.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy_package.c | 61 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 82 +++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..d97e636ee85f 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Return: PHY offset relative to the PHY package base address.
+ */
+u8 phy_package_offset(struct phy_device *phydev)
+{
+	struct phy_package_shared *shared = phydev->shared;
+	u8 base_addr = shared->base_addr;
+
+	return phydev->mdio.addr - base_addr;
+}
+EXPORT_SYMBOL_GPL(phy_package_offset);
+
 static int phy_package_address(struct phy_device *phydev,
 			       unsigned int addr_offset)
 {
@@ -179,6 +194,52 @@ int __phy_package_write_mmd(struct phy_device *phydev,
 }
 EXPORT_SYMBOL(__phy_package_write_mmd);
 
+/**
+ * __phy_package_modify_mmd - modify MMD reg relative to PHY package base addr
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devad: The MMD to write to
+ * @regnum: The register on the MMD to write
+ * @mask: bit mask of bits to clear
+ * @set: new value of bits set in mask to write to @regnum
+ *
+ * Convenience helper for modifying a register of an MMD on a given PHY
+ * using the PHY package base address. The base address is added to
+ * the addr_offset value.
+ *
+ * Same calling rules as for __phy_modify_mmd();
+ *
+ * NOTE: It's assumed that the entire PHY package is either C22 or C45.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set)
+{
+	int addr = phy_package_address(phydev, addr_offset);
+	int new, ret;
+
+	if (addr < 0)
+		return addr;
+
+	if (regnum > (u16)~0 || devad > 32)
+		return -EINVAL;
+
+	ret = __phy_package_read_mmd(phydev, addr_offset, devad, regnum);
+	if (ret < 0)
+		return ret;
+
+	new = (ret & ~mask) | set;
+	if (new == ret)
+		return 0;
+
+	ret = __phy_package_write_mmd(phydev, addr_offset, devad, regnum, new);
+
+	return ret < 0 ? ret : 0;
+}
+EXPORT_SYMBOL(__phy_package_modify_mmd);
+
 static bool __phy_package_set_once(struct phy_device *phydev, unsigned int b)
 {
 	struct phy_package_shared *shared = phydev->shared;
diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
index c6e26ac6b28f..73c28183003f 100644
--- a/drivers/net/phy/phylib.h
+++ b/drivers/net/phy/phylib.h
@@ -12,8 +12,10 @@ struct mii_bus;
 
 struct device_node *phy_package_get_node(struct phy_device *phydev);
 void *phy_package_get_priv(struct phy_device *phydev);
+
 void phy_package_lock(struct phy_device *phydev);
 void phy_package_unlock(struct phy_device *phydev);
+u8 phy_package_offset(struct phy_device *phydev);
 int __phy_package_read(struct phy_device *phydev, unsigned int addr_offset,
 		       u32 regnum);
 int __phy_package_write(struct phy_device *phydev, unsigned int addr_offset,
@@ -24,6 +26,86 @@ int __phy_package_read_mmd(struct phy_device *phydev,
 int __phy_package_write_mmd(struct phy_device *phydev,
 			    unsigned int addr_offset, int devad,
 			    u32 regnum, u16 val);
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set);
+
+/**
+ * __phy_package_set_bits_mmd - Convenience function for setting bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to set
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int __phy_package_set_bits_mmd(struct phy_device *phydev,
+					     unsigned int addr_offset, int devad,
+					     u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, 0, val);
+}
+
+/**
+ * __phy_package_clear_bits_mmd - Convenience function for clearing bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to clear
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int __phy_package_clear_bits_mmd(struct phy_device *phydev,
+					       unsigned int addr_offset, int devad,
+					       u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, val, 0);
+}
+
+/**
+ * __phy_package_read_mmd_poll_timeout - Periodically poll a PHY register relative
+ *                                       to PHY package until a condition is met
+ *                                       or a timeout occurs
+ *
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devaddr: The MMD to read from
+ * @regnum: The register on the MMD to read
+ * @val: Variable to read the register into
+ * @cond: Break condition (usually involving @val)
+ * @sleep_us: Maximum time to sleep between reads in us (0 tight-loops). Please
+ *            read usleep_range() function description for details and
+ *            limitations.
+ * @timeout_us: Timeout in us, 0 means never timeout
+ * @sleep_before_read: if it is true, sleep @sleep_us before read.
+ *
+ * Returns: 0 on success and -ETIMEDOUT upon a timeout. In either
+ * case, the last read value at @args is stored in @val. Must not
+ * be called from atomic context if sleep_us or timeout_us are used.
+ */
+#define __phy_package_read_mmd_poll_timeout(phydev, addr_offset, devaddr, regnum, val, \
+					    cond, sleep_us, timeout_us, sleep_before_read) \
+({ \
+	int __ret, __val; \
+	__ret = read_poll_timeout(__val = __phy_package_read_mmd, val, \
+				  __val < 0 || (cond), \
+				  sleep_us, timeout_us, sleep_before_read, \
+				  phydev, addr_offset, devaddr, regnum); \
+	if (__val < 0) \
+		__ret = __val; \
+	if (__ret) \
+		phydev_err(phydev, "%s failed: %d\n", __func__, __ret); \
+	__ret; \
+})
+
 bool phy_package_init_once(struct phy_device *phydev);
 bool phy_package_probe_once(struct phy_device *phydev);
 int phy_package_join(struct phy_device *phydev, int base_addr, size_t priv_size);
-- 
2.55.0

