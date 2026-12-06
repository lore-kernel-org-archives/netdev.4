Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555774;
	b=jfK03VuI+EtGcbQpiA9TcjYXNV3RmerL5Hmt4YIiXUkKgSspoH8DMbWFPXW9avLHHcKW
	 smMgA+u8gXqQ8D7GI/6IoQ1lJHnHi5uYffpu0kMlDlcWmvCLbS/3YQNvrqlRFmBI73i+q
	 wgDlXaoOyXr+2rd8Rxx8aqUrhZcyGM5l1GmAEIbls4dk5uUryxGoe4yJqF+vvt5XrqS/U
	 SmuUfM9Y47CxTrn7EWxKY3tRSSniO2hPgMSWj2LzYW5mY49FPTDVOgA4iiZCelsIJ4brc
	 ln9sCYe4pNIAs1arhkDUfsfHmsjD/H95oSRd1hLjGg0LMp5+bNOuQ2tozn2geMXoqfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v9W8p6sY6DRRyKHpyriMeFgJybgwackcc75IDTofDz4=;
	b=eEfQoMmnCeZnVzsdbDlY9GzxnxrxeBtSVbNwr3owb2d9sm/rTkmO0kglU2Pz+VJR6r0J
	 YwT0SfXARBlhN/Ib2ht6S03m5XEvwdqwas7B0P8JYwWwhlsR42uo0vTtrW40zP34wlBPc
	 nEPmbOyC3enJRit4FnOt44yuhn2rMufmAMXz6R+4dLY5s1TbiMWdzgXRwHOq7Vtf2QFiu
	 vlqSbqCUaaa/wqLSJ7jUU5gBbbTGQxFCt7LzDMGGWY+JynwV6Vp/cB2ggv9SVixawj7mM
	 8c5QG0ZR7jvLUh9ozgH+fGYBgT43A2mgVk9l7RbgqNlAII7WxHAw7RQhXO9BR8DuXKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn41RNDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E23606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn41RNDv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555773;
	b=aJcZOu3/Y5fKWZNm2rBdEfoDREyMAqS6c54uZayKYRQyNPmfh6vVpre0HPzZr+9SWGvg
	 bzmdqqu00e5z3BIXyaZc78G7tjlElzCYtYxLLJTRXaITOe5zNKfVIvHWDcS3k1CZxxUas
	 /b9pe5HVn4EZlGyjTUau+WMUsUZTlJmuYzYcudVdmF4R/0QeBonqm2xkhO6aSE862USrF
	 d0J2hq+r5xpdjjmlHYFffoipZyXyeRhVdMuoXm29Y+JdLuREsywm9D6V8vFfIXvEArK/h
	 ES0xxlRv2DcWoSdQfU+iXplPiLkcsdoZ2oLtWp++71MercKqMs3znCH5QKomfxLla1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555773;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v9W8p6sY6DRRyKHpyriMeFgJybgwackcc75IDTofDz4=;
	b=Bk+rorRfq0J0wkvN0i86QhKjtAInSjzLXcYfLW+HIxDuAKQ/av66EzsF0EFns33F0udm
	 u44mYyv4emVHE56Gz2TrrXHX6/npbJdD6zzi/hZ4zMbN9YdIi8NItO8GcDEyMxvWFCeQy
	 JN+jKJaz98NP2L+hwTWUXPMSDowOfk11QMtHhJc77ZTo37Oz8iSLvyZAbj33uDBKwUijp
	 9I9Mi+6srtcC3eh8g3TSR2djLfuvti/OOiD934nzdPsGMV51gGY4vjYvtpM76RZWapPQb
	 yCOLJ8Dn8m+NTwxGYuYNR+rr2TGPoxFkypxgWxMDYP/M2u3i15MzV1aLKGrE+FDhMnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 101C21F0093B;
	Sun,  6 Dec 2026 11:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555773;
	bh=v9W8p6sY6DRRyKHpyriMeFgJybgwackcc75IDTofDz4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Dn41RNDvzaF69BOYTYWo+4RlHeFi78YcNWosYf/ofefuHnMZTgfF8mmVDnlZOaAwq
	 4N8wqFkT7X3BeFkXZNFDhF99D0bgxsc6TJTN3fb2nb7DPUeA+tf4Ei99EclQxCsh+/
	 8jz5+YrNHHZxNvzIWEbPp22BVzZe7gnSOk74wsNogR7OiLpCB7HQMRd4CIdlGHFhx6
	 S92OOM4ulQimP/FgusqoR+8ikyiaqBs+/Lh9TZUDbhZplGrZ4p1KpBVvb1x3pUP+oB
	 sPNKMe/JT0TjCw73m2kwRn+MIL6/hEaidNYZhDzzNJjdqg1/nSh1XcZfShcMG2Yn+i
	 iMA/21YKZzEfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 908AA50711;
	Sun,  6 Dec 2026 11:16:12 +0000 (UTC)
From: Dawid Czaja via B4 Relay <devnull+czaja52.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 12:16:11 +0100
Subject: [PATCH net] net: phy: air_en8811h: keep CKO enabled on first PHY
 attach
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-en8811h-cko-v1-1-1b3c7d84c09b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQqDMBAFf0Xe2YAb0Yq/UjzouqnbQiyJiiD+u
 7E9zsDMgShBJaLNDgTZNOrsE1Cegafev8TomBi2sDXZojbim4ZoMvyZDfPDVXakwZUlUvEN4nT
 /3Z7wsqD7y7gOb+Hl/uA8L3ppi9J0AAAA
X-Change-ID: 20261206-en8811h-cko-cc7f52d1bf33
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Lucien Jheng <lucienzx159@gmail.com>, 
 =?utf-8?q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>, 
 Dawid Czaja <czaja52@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796555772; l=3484;
 i=czaja52@gmail.com; s=20261206; h=from:subject:message-id;
 bh=tc1CCnUYvVTq2C4vXoLR+UeuolLPMA4jlKfhSxS0kSA=;
 b=2oGUearqal5uAfVbFjnR+n87xIkz+HtK+kLwl4jRFn//Z7+9pYPf49qs+TdWaVSjEPcrLJVu/
 2tdjZQRGZ5GDGBle8OUX9HHNQsZ17RbRbui9b7bFSJ/menJ6ZPnpPvf
X-Developer-Key: i=czaja52@gmail.com; a=ed25519;
 pk=qSPf+kCeNzGA4u2826SQnm52MisXwixIIYOVeW2J54w=
X-Endpoint-Received: by B4 Relay for czaja52@gmail.com/20261206 with
 auth_id=1763
X-Original-From: Dawid Czaja <czaja52@gmail.com>
Reply-To: czaja52@gmail.com
Content-Transfer-Encoding: 7bit

From: Dawid Czaja <czaja52@gmail.com>

en8811h_resume() calls the global clk_restore_context() and
en8811h_suspend() calls clk_save_context(). phy_attach_direct() resumes
the PHY unconditionally, so on the first attach clk_restore_context()
runs before any clk_save_context(). priv->cko_is_enabled is still 0 at
that point and the restore_context op gates CKO. Since the restore
walks every registered clock, attaching one PHY gates CKO on all
EN8811H and AN8811HB in the system.

On boards where CKO of one PHY clocks another chip, that clock
disappears as soon as the first port is brought up. One example is
the Zyxel EE3301-00, where the vendor firmware keeps CKO of the PHY at
address 0xd enabled.

Initialise the saved state from the hardware before the clock is
registered, so a restore without a prior save keeps CKO as it is.

The root cause analysis, the change and this changelog were prepared
with the help of an AI assistant (Claude, Anthropic).

Fixes: 6b9c9def95cb ("net: phy: air_en8811h: Introduce resume/suspend and clk_restore_context to ensure correct CKO settings after network interface reinitialization.")
Fixes: 0a55766b7711 ("net: phy: air_en8811h: Add clk provider for an8811hb")
Signed-off-by: Dawid Czaja <czaja52@gmail.com>
---
I reviewed the AI-assisted analysis and change and ran the tests
below on my unit.

Tested with this change backported to an OpenWrt 6.18 kernel on a Zyxel
EE3301-00 (Airoha AN7581, two EN8811H): CKO of both PHYs stays enabled
after the ports are attached and after two ifdown/ifup cycles of each
port. On this tree the change is compile-tested (arm64, W=1). AN8811HB
is compile-tested only.
---
 drivers/net/phy/air_en8811h.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
index 81aa9df08..02578f94d 100644
--- a/drivers/net/phy/air_en8811h.c
+++ b/drivers/net/phy/air_en8811h.c
@@ -951,6 +951,7 @@ static const struct clk_ops an8811hb_clk_ops = {
 
 static int an8811hb_clk_provider_setup(struct device *dev, struct clk_hw *hw)
 {
+	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct clk_init_data init = {};
 	int ret;
 
@@ -967,6 +968,12 @@ static int an8811hb_clk_provider_setup(struct device *dev, struct clk_hw *hw)
 	init.num_parents = 0;
 	hw->init = &init;
 
+	/* Start from the hardware state: clk_restore_context() can run
+	 * on PHY attach before any clk_save_context(), and must not gate
+	 * CKO then.
+	 */
+	priv->cko_is_enabled = an8811hb_clk_is_enabled(hw);
+
 	ret = devm_clk_hw_register(dev, hw);
 	if (ret)
 		return ret;
@@ -1050,6 +1057,7 @@ static const struct clk_ops en8811h_clk_ops = {
 
 static int en8811h_clk_provider_setup(struct device *dev, struct clk_hw *hw)
 {
+	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct clk_init_data init = {};
 	int ret;
 
@@ -1066,6 +1074,12 @@ static int en8811h_clk_provider_setup(struct device *dev, struct clk_hw *hw)
 	init.num_parents = 0;
 	hw->init = &init;
 
+	/* Start from the hardware state: clk_restore_context() can run
+	 * on PHY attach before any clk_save_context(), and must not gate
+	 * CKO then.
+	 */
+	priv->cko_is_enabled = en8811h_clk_is_enabled(hw);
+
 	ret = devm_clk_hw_register(dev, hw);
 	if (ret)
 		return ret;

---
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261206-en8811h-cko-cc7f52d1bf33

Best regards,
--  
Dawid Czaja <czaja52@gmail.com>


