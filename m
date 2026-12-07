Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607372;
	b=1/UoUKGUbEIwzO9wenIxc0Ip0Q8Ko+sFj01ekhT8MzEmihxo5yepdM1YVUVzCy2YFpuD
	 ycyjVogj2BHKGH/jEI7GxIRcvcxc2FsJpJi66JO52ogIJj99MsqAb5fghFlzK9QeQ72WP
	 xsEHiRqecCOCISKYBefHp0pe5FpdBb1v3ZhKoj+nhbS2VKYzGsiurO+AbEsOf18RdyuCo
	 YPlxiSNiApD9S5IroFgasdAgZRX+9+9Rp55IPbKnbGgqpMNuGbCThV0VJhKzp8k1cTsYF
	 DbCChzKzgwuPSeVVLZ/C2Ey2msRXRf+MUFZDdDsFv8Zz+8bFMB7d57XdDo1ExtR/qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
	b=4VrshAqzGDgwyXGmN3zB1nGppOzsozMLN7ooHW+AIjgyjpi+6qJ6p5Nkh44vRCnQh9o3
	 DDtMAMb8yymR+VKLHK4NdTUE6rb9nT1zCp5d0cyyyYz1AgJ6EZPvMsggrlMztktcCWQJX
	 2+2ge71jgAJSLXShk9+PUJR7tz0Db74lvfxvx+ZtAj4OC0Ai2W+LQFl2CKZh9sLaU60Dz
	 9s0wfDU5ICjHYOdCEl7VH9N+3Scm90ZUOKO7WeqRzeMt4hKQyHqjW5NrPQvg/IAqMHyM0
	 NiWNjlOT/TCz5Lzhd2WMK0JLeR/iB74GxHr1wcM1Ku5cdYfK0K/01/CDc9Goz/huEpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqTMW9aJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800E4606A69B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800E4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqTMW9aJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so1950307f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607371; x=1797212171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=WqTMW9aJSLdkUSDIIis0UHtHxD25t5+zCemZCulSmiqxuYtUTuSrmCD9vll+RlPmKc
         T3filHQpfn3xqvC/UPuPtjifKhj8APzHgbrBlpG7IOXgLbyGVSQ++KQnjg5xrQcPh3Fu
         LQa8/kL3Q1zwekLPVRCamgeI3S94HrfKE30Es8avARL37tFWDkCJGdaJHQIPy31y2Mjd
         autntzD2+TbXf4EFGwqlVW/dLGwZV5Eeay7k7czp6gw2OiX0ipggUCN/ixIuVaary0MP
         0+Eht0Yj38oGJkhIr2P4M8NedmR5Z1zZxcGn6raCEhO85gpCMolqWTKL6vuV4b4zal+n
         +y+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607371; x=1797212171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=SQ8Keo0rJcymnl3QnK+XXSZPU4M3Y8j8gFb7SgpyOMDadn5XEZl521eZnBj50r3NyP
         9W5HGlDz/2zYDpKC/aO6YraiKOmVkYbCMqXmTZxgXuEdgEkToC27mMC20C5xjNVJ535m
         11PeJXwM9QnVkLKrslyG5Scjf1OkoshyHUVp3gWxnFiEdaekoV6KuABV4XNtC+9peuRd
         u4XOriK4TU8+6+k/fbeM312dHoQzxqc7XzXLCTmA41Y81Ox8EfHQdrXGchTddW1Zmu4r
         tfQ3pKU3Uiqj2/ErOvNuYjQBSC7H/RXY/RhifYfSqMKOoUIL1KiJbof+v2q1tDLeZKlG
         F9Uw==
X-Forwarded-Encrypted: i=1; AL+hErHVaHbcU1v7MNUka3uKM3FHuwZSKW1IOu96F06bE9S+VUkd/3bocaqWe2HlOMG34s5O1oWnm0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7CwH+pB2JMs1PvEflUpkm/6HqNv90bp20UrGpWJu9S4YvpqVQ
	vxVV2Qoem/Q5jkSvyW0ohbXIrXK2kQbLSw+qRfs+cxZ1OTStJ6FR8c7c
X-Gm-Gg: AZFdTZfdFVrHruKHi7m97acGMTofRslB3KpIhfMYwnR4yh0hLB0ruHkv8jx60K8+dMo
	39hpt/dbitMXXXRAzIWKRRNNRHSDVoF0jJ0YiFbwtohnSvJuPTq/jsLn6I/pXUeIGkKLqNOXmTc
	tglSgzjmIVvYjfPxAE8RTOEzuIf9Jzxm6dI4zInpq1Bl0V1yozQRoOh8oPyTjGO4r/HpTdw4E+H
	tBqnZsdDtKL7ekDSuGzUyu9rG5stv9sQ151RAeS87Xq9GMFWdBEiCvYVdeeF1ra7EJ3IdQ37+X+
	cJo81t3h4gS3K6bel3WKQjuq3+bJPhhj2ItM9yI2NEHuq7nJ6zj5BJSOsVajk4xzX3dg5VS2n6z
	O1vpWG+1ll1IyK7LAEvSsuLPDnfVqgUphRD5Qtq4g4wQnRaYP0Zd/E+kbfnvR4XUs5GsHd58/rQ
	Fs05l4aLeLJejVt0ZmGJCOKC4tzfGlzwNK7U26gJr4w/HHJHvncNZBOJjSRMn63ZqD/Yn3HHHp6
	U+FKyYfNlZO1oRNXZdktimlFY5QN4hxcUShTNxNdwJF3mKESOHEu1Jqycgtq2jD8gRivDoAUnYh
	9lvGF1uroaoLYEK35/xcqdoCkjFJtncn8s9ELIZ+u+Va1/R7PmO54lXIxGu5HTv+bG+UH+R56YV
	XPbYCKwdl5PfGgmWdeQ==
X-Received: by 2002:a05:6000:4a01:b0:490:a481:7ac8 with SMTP id ffacd0b85a97d-4d1e8dbcc68mr15103618f8f.29.1796607370684;
        Sun, 06 Dec 2026 17:36:10 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:09 -0800 (PST)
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
Subject: [PATCH net-next v7 3/7] net: phy: add additional helper for PHY package
Date: Mon,  7 Dec 2026 02:35:31 +0100
Message-ID: <20261207013537.329845-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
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
 drivers/net/phy/phy_package.c | 59 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 78 +++++++++++++++++++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..6235762d28c0 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Returns PHY offset relative to PHY package base address.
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
@@ -179,6 +194,50 @@ int __phy_package_write_mmd(struct phy_device *phydev,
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
index c6e26ac6b28f..1abfe367cde4 100644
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
@@ -24,6 +26,82 @@ int __phy_package_read_mmd(struct phy_device *phydev,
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

