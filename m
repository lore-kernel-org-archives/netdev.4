Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565804;
	b=zb3ekDSEiCBDJkAq+PvqlzW2MoNHHR4GzbEV/Ooylgpn8503EYGwq8FgIXghtrqs46N3
	 qKIwGl5LxErekNi433ERr84kH9wocb/TI9mYfWdsf3yFxYKFuQ5ZFRV2QR6M9myq/OolI
	 i7xjiu54gwdOsJ1932hqQPxSg9Cnl61Mu+uMlmv/qT31PnGTz56w3GdB3uuBSozFRihrC
	 iv1XmxYkIh9/NDSCNfoVa7Sx56ImhoKeBCIR3BuhVh+Q7qt41xFZDogy0YUiFFHYR0JHW
	 Q7aRithE4vBZVe98VPn1czB6iD6HzBd4RlrkjPkQYO9w6lnxghMEC0Fiwa0sn5YJw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vfHN+SmHrDXVhYc8OkmWgkC0gO/aK+5iHdMHfRlkF8M=;
	b=sUwZvpm1hvrdhW1580WVu8ixsgCTHB3r9m5bWDhf8Oygdeq+0C6HHHgfiovos4zsLaH3
	 zTIXEK1viwKYIwk575o1Js6yhYFFIsf4OX5zCJcdPuOdzKKG6aJKn+mk6Q/jqBB4MwAr3
	 eQTX5qrfrc+WXTnwe3/rjtatgD8WYhrXdRYZRrlRH+lDIMcQnJlBlNL3cGuSCx8z0/snE
	 fjc14hpBeqSjyEyOkz2jgvxXoYXNGqV93ZSRskW7xdnzGcEgGZ9jpWkpsga2YiXDERw5/
	 wAjnzE5eLO1Irb+Uvz23SLUYMM6Bp1zwDxb3QQ6HGTyXWQFpI2YLLS51JWkAa/ERkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bld+ainb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01FC606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01FC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bld+ainb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so25280835e9.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565802; x=1797170602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfHN+SmHrDXVhYc8OkmWgkC0gO/aK+5iHdMHfRlkF8M=;
        b=bld+ainbkGTpxYT/Y64nZRIJecGGkzvb+soGF/eTe4OvQiduQOeTvZs7fAqsHdDgNv
         ApPml0vBJnW4dRv3tS7K9FmXE+jUSR2y+yIZijqDvyrsvhb0oHkTbBpqg/aohgJTysQ3
         TUa9fgudKhPpiDbmblFF79RH7pJmDvo+P77Ez1K9c2wapsbQheXI6tHnc5QMZDPBFSvd
         GMNBoHXtzfJHzStBkGarxFTdiTfRu+agzGbRhFBk/U7JgeESTLOv9RxediqC7cu8krY0
         Xjyj+2KVXjhOKuDNZKa1v0YFYxTmx8fKHpkujINBSSw0JY0XhfZABrJmdHXenNaf/xOk
         K7FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565802; x=1797170602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfHN+SmHrDXVhYc8OkmWgkC0gO/aK+5iHdMHfRlkF8M=;
        b=osyICf/mfDE82rR5o1cQjSKeA1zxRFjVy9X5W50KNFNvqpHPsz+jdT60Xded0OQJOX
         /gssHRwMNxnLLC7EX+hQrQvvBojZoEJuI1LibKnlNf38Xon5+0IYAbC38AxSHY0mgyqr
         VTrDut4qFGitCkuhr7s5O/LEjRpYbkmOHFhlBzFyTciGhSz0xgxeI6F9UWwNk2v7GL1n
         YvbU7yLhacP/RpMHQ59go0f/swM9V4FKTa9yVIdLDYRprzCffvXd5IGAGZ6bDQ7OQ6NZ
         50rxJeLPNFCafXhgQFQ1i9OFNZn/xRNjiojCRL7hN16wqybXYslCG5tM9yee2JmEO9y+
         RuZg==
X-Gm-Message-State: APuU4Z8nzxwXs9IUR59vsG6XropzyGv4i23qyacIaKe66XRx3t76bpmN
	5AbySOXBy1UN5BDyKLvlRxdkzAI8v5NVSkDQgh1H7nqvmruy6LcIdiKLg/ygUdBtTXY=
X-Gm-Gg: AZFdTZcPsmUe/vvuCXRxHJkzCsVhvmQLlnOgKM4ed2l5WYff2wNgGcpWbrl+i9HSG8S
	HIjmx/gRJ8F4F6zfN/Q43WagKgJBgNqdclKSh9sa1qKEJhqjL/dwtlmrIZVF6rFJdMLW28vIoMt
	0cipepKYHv+FAI76qx48pHIOnxph6sONm3v7cLOgfIQvnmTBO1zQHGvdsmXiXOR3c+0jUk6uUpP
	oXvlFpOLnGPOGnuN5fD9bI9B+jBv9PQaoqPSHOpziwBRTxxOnFIfAr5O0QXaoqzbpfBPsDeSbX3
	Buaygwa513zy4n4VUXOcKm+jBeBRgWRN3MbD4hC8cjOu3iCS4RiW2+X+xpgKPhH/HFDhWs5P6Cf
	kfExf9817ftp+zuHO7yIBFinkH6HNZHBn11PvXCy/ZAHkTLMupKJ3F0+ncYhM7nvpxfrEJEmgkM
	D7YniBiWRlk4XyIpbll0zhO7W87bd0+vBZ4/LH5kvH60XH6WOLauRKgF7q/FQs5HaQmpE4sHpKV
	ZLL6fwfoD9zOZ40yzZ9VPL317P1s9aL1aTau0fmw/exQiYsJJyD4UyJdvSqfyoP7f5IuMPchBYE
	U1b2oDtunhl1PSsGikYdqqZpodoa7fghgf/TKOBz+A==
X-Received: by 2002:a05:600c:3544:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bbeb8bf627mr152226345e9.28.1796565802146;
        Sun, 06 Dec 2026 06:03:22 -0800 (PST)
Received: from cachyos-x8664.hgw.local ([78.170.84.42])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm211886495e9.2.2026.12.06.06.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:21 -0800 (PST)
From: Muhammed Sariyildiz <asiyee994@gmail.com>
To: netdev@vger.kernel.org
Cc: hkallweit1@gmail.com,
	nic_swsd@realtek.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Muhammed Sariyildiz <asiyee994@gmail.com>
Subject: [PATCH net-next v2] r8169: handle PHY read errors in RTL8168H/RTL8117 setup
Date: Sun,  6 Dec 2026 17:03:01 +0300
Message-ID: <20261206140301.13740-1-asiyee994@gmail.com>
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

phy_read_paged() returns a negative errno when the PHY register access
fails. A few chip setup paths use the return value as register data
without checking for an error first.

In rtl_hw_start_8168h_1() and rtl_hw_start_8117(), a failed SAW counter
read (-ETIMEDOUT) is masked with 0x3fff and yields a bogus non-zero
count, which is then used to program the 1ms timer in the MAC OCP
register. In rtl8168h_2_hw_phy_config(), a failed TX LPF read is
treated as a valid low-nibble value and used to program another PHY
register.

Treat a failed SAW counter read as a zero count so the existing check
skips the update, and skip the TX LPF adjustment when its read fails.
Both are optional tuning steps, so leaving the defaults in place is
safe.

The issue was found through manual source code inspection.
The error path has not been triggered at runtime, so this
remains a theoretical error-handling issue.

The change was build-tested, but has not been runtime-tested.
No hardware testing was performed. The system has a Realtek
RTL8168H/8111H (PCI ID 10ec:8168, XID 541), but the patched
driver was not run on it.

Signed-off-by: Muhammed Sariyildiz <asiyee994@gmail.com>
---

v2:
  - Target net-next as requested by Andrew Lunn.
  - Drop Fixes tags as requested.
  - Document discovery and testing status.

v1: https://lore.kernel.org/netdev/20261205175625.24461-1-asiyee994@gmail.com/

 drivers/net/ethernet/realtek/r8169_main.c       | 12 +++++++++---
 drivers/net/ethernet/realtek/r8169_phy_config.c | 17 ++++++++++-------
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 1da64c6e39e2..b4600d2a6ac8 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -3905,11 +3905,14 @@ static void rtl_hw_start_8168h_1(struct rtl8169_private *tp)
 
 	rtl_pcie_state_l2l3_disable(tp);
 
-	rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13) & 0x3fff;
+	rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13);
+	if (rg_saw_cnt < 0)
+		rg_saw_cnt = 0;
+	rg_saw_cnt &= 0x3fff;
 	if (rg_saw_cnt > 0) {
 		u16 sw_cnt_1ms_ini;
 
-		sw_cnt_1ms_ini = 16000000/rg_saw_cnt;
+		sw_cnt_1ms_ini = 16000000 / rg_saw_cnt;
 		sw_cnt_1ms_ini &= 0x0fff;
 		r8168_mac_ocp_modify(tp, 0xd412, 0x0fff, sw_cnt_1ms_ini);
 	}
@@ -4043,7 +4046,10 @@ static void rtl_hw_start_8117(struct rtl8169_private *tp)
 	rtl_pcie_state_l2l3_disable(tp);
 
 	if (tp->phydev) {
-		rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13) & 0x3fff;
+		rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13);
+		if (rg_saw_cnt < 0)
+			rg_saw_cnt = 0;
+		rg_saw_cnt &= 0x3fff;
 		if (rg_saw_cnt > 0) {
 			u16 sw_cnt_1ms_ini;
 
diff --git a/drivers/net/ethernet/realtek/r8169_phy_config.c b/drivers/net/ethernet/realtek/r8169_phy_config.c
index 4f1d447136ec..896773c24113 100644
--- a/drivers/net/ethernet/realtek/r8169_phy_config.c
+++ b/drivers/net/ethernet/realtek/r8169_phy_config.c
@@ -798,6 +798,7 @@ static void rtl8168h_2_hw_phy_config(struct rtl8169_private *tp,
 {
 	u16 ioffset, rlen;
 	u32 data;
+	int ret;
 
 	r8169_apply_firmware(tp);
 
@@ -815,13 +816,15 @@ static void rtl8168h_2_hw_phy_config(struct rtl8169_private *tp,
 		phy_write_paged(phydev, 0x0bcf, 0x16, ioffset);
 
 	/* Modify rlen (TX LPF corner frequency) level */
-	data = phy_read_paged(phydev, 0x0bcd, 0x16);
-	data &= 0x000f;
-	rlen = 0;
-	if (data > 3)
-		rlen = data - 3;
-	data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
-	phy_write_paged(phydev, 0x0bcd, 0x17, data);
+	ret = phy_read_paged(phydev, 0x0bcd, 0x16);
+	if (ret >= 0) {
+		data = ret & 0x000f;
+		rlen = 0;
+		if (data > 3)
+			rlen = data - 3;
+		data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
+		phy_write_paged(phydev, 0x0bcd, 0x17, data);
+	}
 
 	/* disable phy pfm mode */
 	phy_modify_paged(phydev, 0x0a44, 0x11, BIT(7), 0);
-- 
2.56.1

