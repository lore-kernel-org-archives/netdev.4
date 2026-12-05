Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493403;
	b=HMAjiu6WzOdT/6CK3CE0sE59ZPMB2YspL/P8aMVCAtvD7ryMDM1bjEzi6s6Zy/5J7F4T
	 j2bRDsKC3fR6BCt5HKYmpB3YXLvXNCq9bBmqa91pjEL+LbbrnLxhFitpf0FWYxSbVZF3L
	 xvXyiVw1Igdv5YALIz+oA1U17v4Us1Ia6sZHi/Htxx962XhDTmVwxGcPN3dC76v8WgYyt
	 90Ni1aHqD8l/cqipYOtw0HCciTkp+h/f5o6tRrsXjZF6XnCIRaedIzpDKoxYexFrRcuaD
	 bpAReVDhCUi2PkB+OC+GW/WDByTj8oV4sHUa0p9iG00oqPC4OSUg4XMqBrl+rSF7mGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XX0etcrulevuCI55183gV64Yz+gry0o5qEYDecVpbp8=;
	b=l1HyRQcitAU3/VuG8hNAYKuXyJ2U8LNWmV19CdBRPW0oZOjw4zT5zRf5G4Pv6pyquZkW
	 AhFh4nBqiB/bYYDCYp67sGoxmT8PPryuASKzHel50Y6jRhT505m14WJw/29WuNn85PcYA
	 cYNEVnEjH6JsdyiadJfGMoPuQID3x621jwt+WGGeFRM0S3DzjyWTsaArcA7NE+h9GlmLS
	 1ft0cUnrkRXiSDTRRMsWRhvbWl0pwUYIwCtF92Qk/QE8wbq4IAVWLXIG7fr5/hKGaVOss
	 jqyn0F9zjJ4vtx6jvr4YswgbIroyG5eFx376C9OkLVM4E2t9UzbrgaYZPDsOIBexxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPBZMxa+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0189606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPBZMxa+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2054308f8f.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493401; x=1797098201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XX0etcrulevuCI55183gV64Yz+gry0o5qEYDecVpbp8=;
        b=RPBZMxa+Lt1XaFIRHjVzMdAu8kZbuAzyHfV4NbBd9L05VyTageZZO0lgeuhQnq2LUb
         WkW7iJ5PIdMHUkUqJWYXbnrHMZOWTaE+tV5UiQXA17VU8ifVQ3MsUsublqkT82wgTKIQ
         Rh0hOIYHTsESSXX16WJdj5bayuIqtH0e4o6rNRavPCY9SX4eZ1CvfRhyQIS2WuLVR/3e
         pv5Yzd4a7Y1OfKlLimEa3YD9StLRvCeX1/GVx1LYR877YTKVqElN2A5E6mHT0NCsXHDn
         tfyWYmWqlGRvBmky/+041bLEcj5/IPrOc3uKI92CNe86IQCO2AnCpI19ZlLc/Ens/aHt
         S9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493401; x=1797098201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XX0etcrulevuCI55183gV64Yz+gry0o5qEYDecVpbp8=;
        b=jCvbFySMooZWOf3iKwLCrcv420il/jlxs6SFgsLrSB7e35pifKAMNjqjyz7vNSZZIM
         09DqHvE0NDHuFFDH3zYuK4nB84US3F8yof0sQnGDV1V1h7GVR2oF1F8o6AQ8E/90cZfR
         YreBnea7k473xGMR820nZVAGJblxK8jYoYQl2MTSdENooGvs2i7+GSWMhgFFGzrREhJ2
         gOme6/hVcjNU0t3I4v4K/0MjrmPoCy++HaV9BmAa/U88omvfV7YG2we09dTX0tvHFwk0
         pVWtNfndKCgMA8T5N66SHyBVJeZg93tGxIAUuayFZ2z4aR6p9s7KDfMezfF9afUa3Std
         gLJQ==
X-Gm-Message-State: AB4q+uG+tQBSTJiE3folxu6Kz/xY4hOaxhUtkp6cemMuHAtJYYrpR/7c
	BbK1u4SJw7VTRaf9rsgigk+la5Q7jMI0G3D0WPfxh6LQJ4j27CZBB5PfBM1c8Yb0ntM=
X-Gm-Gg: AZFdTZf8QoBRnH6ooD4yYIU0E2NuUjvTAWTG88C7Z+BB5mO/9i9TEUZnDRx5157U2Em
	vD3PvteUbmKUw4TwZXRV4x1oXCWlMt0Ur7zcPp0RRzwWNNvO0stg2bbaBzGJSO6cGvuD5U754RW
	JxsFYyE8Y6NNrYwe5qHTMsInj3AfPQK2q3MBb8wEzMeplpY4zT7RiUTyVxYkun6Zo92WdyCpA0A
	JzaNoS84GXGeu581eB7ni5seJlm0+89kE1zbS3WlFMS/JtwIca4Nll21prDtosub+Qi5VIIV3lj
	gVKKrjV5TgapPK6glOaRt75CrEn/rSjfacSdZr4ngAIRgpjrNHdKMT70OiC+OCo80xYThUap2WV
	HVGWU/afyzHwCkfKbC4K939zK0HyQfD04u9gAf6Us58m9E1z7fnvzPReEI0h098UiS7hMuHutDM
	IBYEyJAxjH5CtGv5ZcbqgwoV5Z1bGl8eX9c9kHhyI7ZC5W2tWtWWd7nXlR8IwvZb0C8Z4VQxwy+
	Be79BLCxh6nvBZtROTnxzEo+GPjm6pC9t9o5hrRt+pcZdeZ+RBLB51XsQdI2icQwa0yQzHmgjSQ
	BDZHVrBHsDxbUFPNFvKX6IQq2Rd0ChYbIA==
X-Received: by 2002:a05:6000:22c4:b0:49b:b93d:9631 with SMTP id ffacd0b85a97d-4d1ec81deecmr12876156f8f.48.1796493400861;
        Sat, 05 Dec 2026 09:56:40 -0800 (PST)
Received: from cachyos-x8664 ([2a00:1d34:8527:9300:5505:ff44:5a64:172c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm12745921f8f.29.2026.12.05.09.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:56:40 -0800 (PST)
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
Subject: [PATCH net] r8169: handle PHY read errors in RTL8168H/RTL8117 setup
Date: Sat,  5 Dec 2026 20:56:25 +0300
Message-ID: <20261205175625.24461-1-asiyee994@gmail.com>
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

Fixes: 3ab077d2f405 ("r8169: use phy_read/write instead of rtl_readphy/writephy")
Fixes: 1287723aa139 ("r8169: add support for RTL8117")
Fixes: 8bfdce1defb1 ("r8169: add helper r8168g_phy_param")

Signed-off-by: Muhammed Sariyildiz <asiyee994@gmail.com>
---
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

