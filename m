Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670650;
	b=dsr0lDk5jx1P/cGSicy0+OCxmTNcCJq54t26SLWUJg+OjIsGvPlVGgRHak7NyPHKCcu2
	 bDOLsRlnetFTJevcecxDMog5mN2cPNFmhA7iDzBrIGtFsAoUxWUKnWABMEqjhFTy3iIXd
	 r6EB3qYTTxuMfyn+vt+p8PK70niMhw7bYhQXNclfF0Vzfj0R2YHmdneg8lMsgL+vXrcHw
	 ZMH27WCHamhtp5sLBpwYJ0EWa/njw7NQ48Y+Q9OuR2cHFMhO0OupVKeS1x+HwQStrZ5Ob
	 c/Nh5csKZY/fYQnDiH2/GnNmEyrgHmoKCPUPPdsouoxmEF4RWBPhP1/1pDIqFnF2Yng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670650;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=laOcutTKGXQ/vzVg/hsbyMq7QInjJoSsShbuu4ajFR8=;
	b=M6lN3uDEDKwJUcQZj5YjipDz08J9YOUpwgiHlpazmDC7pWaxzsKXbsq5BtdBo3TEY4Zu
	 Rwox4mMDCNzh+bQ++VVn9Ekv7CIi+R8oTpy4xQ2guqLDq79+jZ0By5yL5YLVopRFZTuPk
	 75x9eK4bRLDnAvGLyvRVsQhnUGEMKAwKczcSGKp9ZM7G9R4yzMV9GBog1DXd0u29pevEe
	 IePA8QIRUfN9Yl4uPbqRT2tivBTyvnw/JcWRsXmig84fMNJ4Uper7bGtv2uKL9rM034Uw
	 zsk2Z2IQhGwqSLX6nago/N/H3r/Dp37Oom4uB8vkLvDdZlQ3eIChd0g5FaP03EC3NFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuC+x4gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A70606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuC+x4gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDECB1F000DA;
	Wed, 30 Dec 2026 22:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670650;
	bh=laOcutTKGXQ/vzVg/hsbyMq7QInjJoSsShbuu4ajFR8=;
	h=From:Date:Subject:To:Cc;
	b=PuC+x4gdgKeI4HWOd5HE9KiMX9qyvjEsWYXR0cSeIvegX1X+QbL+IG336rpBkAFlX
	 2OqM375d/64znmk9/7UVraNQ7o6F3DPuHh9MDyTnRyW0nKPHomAdxIQjNuQ7jfNHFA
	 JsSt7g6dy5PoNsgx4XasDu3j8Ex8xEL//CaI1+dJIUmQQPDbnh4pdjNXoRZfDpjV2x
	 /GqgfpxXbMwTzC7EVyQ3yBmqiH6EiRbvZKn28PMns4PT4vnQk9ocgcjY22QAyUlf7Y
	 joz+Op092Woi3HbydspdI6oxU/jXmm4KqJMOel2IHvyRKZmN8ctQl5d1tXk20xzN81
	 1uWWNRkmb7wbA==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 30 Dec 2026 23:44:03 +0100
Subject: [PATCH net v4] net: dsa: realtek: rtl8366rb: accept the first VID
 above 15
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-rtl8366rb-vlan-15plus-fix-v4-1-30e271e9d591@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NwYrDIBCA4VeROWdKRxMTc+p7lD2oGVvZYIqm0
 qXk3Rdy6lIoe/7h+59QOEcuMIonZK6xxCXBKNpGgL/adGGME4wC5FFqkqQxr/OgtM4O62wTUne
 b7wVDfGCvqDNq8tYbA42AW+YQH7t9hsQrfDUCrrGsS/7Zf5X29A+6EhKqgYKfeu+MbE/fnBPPh
 yVfdrbKV8p8oiQS0qTdUTkOjuiNUi+UHD5RCgndIHsfura1tv9Dbdv2Cy2aBopeAQAA
X-Change-ID: 20261216-rtl8366rb-vlan-15plus-fix-731593dcac99
To: Linus Walleij <linusw@kernel.org>, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Florian Fainelli <f.fainelli@gmail.com>, Ido Schimmel <idosch@nvidia.com>, 
 Kurt Kanzenbach <kurt@linutronix.de>
Cc: Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
X-Mailer: b4 0.16.0

With no VLAN configured since boot, adding VID 100 to a VLAN-filtering
bridge with vlan_default_pvid=0 fails with "VLAN ID not valid". Adding VID
2 first allows VID 100 to be added afterwards.

The VLAN-add callback validates against the 16-entry member-table limit
while vlan4k_enabled is false, before enabling the 4K lookup table. Member
configuration indexes are not the limit on the VID accepted by the lookup
table that the callback is about to enable.

Make rtl8366rb_is_vlan_valid() validate against the full 4096-entry VID
range regardless of whether 4K lookup is enabled. The sixteen member
configuration slots limit table indexes, not the VIDs stored in them.
Use this common rule in VLAN addition and the VLAN/PVID setters, and
remove the now-unused private-data argument. Out-of-range values are
still rejected before changing hardware.

Remove the now-unused vlan4k_enabled state and its assignments.

Verified on DIR-685 hardware.

Fixes: b7a9e0da2d1c ("net: switchdev: remove vid_begin -> vid_end range from VLAN objects")
Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>
Reviewed-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
This patch now targets net. The VLAN-handling changes previously intended
for net-next are now in mainline, so this patch needs to be applied as a
follow-up fix.

The underlying bug predates the VLAN-handling move; backports to older
stable trees will need to adapt the fix to the shared VLAN implementation.

An LLM assisted with diagnosis and development.
---
Changes in v4:
- Drop the unused vlan4k_enabled field, its documentation and assignments,
  and simplify the setters.
- Link to v3: https://patch.msgid.link/20261228-rtl8366rb-vlan-15plus-fix-v3-1-b827cf544aa7@kernel.org

Changes in v3:
- Change the prefix from net-next to net: the prerequisite changes are now
  in mainline, so apply this as a follow-up fix.
- Link to v2: https://patch.msgid.link/20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org

Changes in v2:
- Simplify rtl8366rb_is_vlan_valid() to check the full VID range regardless
  of 4K lookup state, and use it in all three callers instead of bypassing
  it in VLAN addition. Remove its unused private-data argument.
- Keep targeting net-next to avoid merge conflicts with the VLAN-handling
  move; older trees require an adapted backport.
- Link to v1: https://patch.msgid.link/20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org
---
 drivers/net/dsa/realtek/rtl8366rb.c | 32 +++++++-------------------------
 drivers/net/dsa/realtek/rtl8366rb.h |  2 --
 2 files changed, 7 insertions(+), 27 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 2e6ce1261a8c..702ff0b85d12 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.c
+++ b/drivers/net/dsa/realtek/rtl8366rb.c
@@ -1631,18 +1631,9 @@ static int rtl8366rb_set_mc_index(struct realtek_priv *priv, int port, int index
 	return ret;
 }
 
-static bool rtl8366rb_is_vlan_valid(struct realtek_priv *priv, unsigned int vlan)
+static bool rtl8366rb_is_vlan_valid(unsigned int vlan)
 {
-	struct rtl8366rb *rb = priv->chip_data;
-	unsigned int max = RTL8366RB_NUM_VLANS - 1;
-
-	if (rb->vlan4k_enabled)
-		max = RTL8366RB_NUM_VIDS - 1;
-
-	if (vlan > max)
-		return false;
-
-	return true;
+	return vlan < RTL8366RB_NUM_VIDS;
 }
 
 static int rtl8366rb_enable_vlan(struct realtek_priv *priv, bool enable)
@@ -1788,7 +1779,7 @@ static int rtl8366rb_set_vlan(struct realtek_priv *priv, int vid, u32 member,
 	int mc;
 	int ret;
 
-	if (!rtl8366rb_is_vlan_valid(priv, vid))
+	if (!rtl8366rb_is_vlan_valid(vid))
 		return -EINVAL;
 
 	dev_dbg(priv->dev,
@@ -1842,7 +1833,7 @@ static int rtl8366rb_set_pvid(struct realtek_priv *priv, unsigned int port,
 	int mc;
 	int ret;
 
-	if (!rtl8366rb_is_vlan_valid(priv, vid))
+	if (!rtl8366rb_is_vlan_valid(vid))
 		return -EINVAL;
 
 	/* Find or allocate a member config for this VID */
@@ -1866,7 +1857,6 @@ static int rtl8366rb_set_pvid(struct realtek_priv *priv, unsigned int port,
 
 static int rtl8366rb_set_vlan4k_enabled(struct realtek_priv *priv, bool enable)
 {
-	struct rtl8366rb *rb = priv->chip_data;
 	int ret;
 
 	/* To enable 4k VLAN, ordinary VLAN must be enabled first,
@@ -1880,17 +1870,11 @@ static int rtl8366rb_set_vlan4k_enabled(struct realtek_priv *priv, bool enable)
 			return ret;
 	}
 
-	ret = rtl8366rb_enable_vlan4k(priv, enable);
-	if (ret)
-		return ret;
-
-	rb->vlan4k_enabled = enable;
-	return 0;
+	return rtl8366rb_enable_vlan4k(priv, enable);
 }
 
 static int rtl8366rb_set_vlan_enabled(struct realtek_priv *priv, bool enable)
 {
-	struct rtl8366rb *rb = priv->chip_data;
 	int ret;
 
 	ret = rtl8366rb_enable_vlan(priv, enable);
@@ -1900,10 +1884,8 @@ static int rtl8366rb_set_vlan_enabled(struct realtek_priv *priv, bool enable)
 	/* If we turn VLAN off, make sure that we turn off
 	 * 4k VLAN as well, if that happened to be on.
 	 */
-	if (!enable) {
-		rb->vlan4k_enabled = false;
+	if (!enable)
 		ret = rtl8366rb_enable_vlan4k(priv, false);
-	}
 
 	return ret;
 }
@@ -1943,7 +1925,7 @@ static int rtl8366rb_vlan_add(struct dsa_switch *ds, int port,
 	u32 untag = 0;
 	int ret;
 
-	if (!rtl8366rb_is_vlan_valid(priv, vlan->vid)) {
+	if (!rtl8366rb_is_vlan_valid(vlan->vid)) {
 		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
 		return -EINVAL;
 	}
diff --git a/drivers/net/dsa/realtek/rtl8366rb.h b/drivers/net/dsa/realtek/rtl8366rb.h
index 2d7637029dca..685ff3275faa 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.h
+++ b/drivers/net/dsa/realtek/rtl8366rb.h
@@ -89,13 +89,11 @@ static inline int rtl8366rb_setup_leds(struct realtek_priv *priv)
  * struct rtl8366rb - RTL8366RB-specific data
  * @max_mtu: per-port max MTU setting
  * @pvid_enabled: if PVID is set for respective port
- * @vlan4k_enabled: whether 4K VLAN mode is enabled
  * @leds: per-port and per-ledgroup led info
  */
 struct rtl8366rb {
 	unsigned int max_mtu[RTL8366RB_NUM_PORTS];
 	bool pvid_enabled[RTL8366RB_NUM_PORTS];
-	bool vlan4k_enabled;
 #if IS_ENABLED(CONFIG_NET_DSA_REALTEK_RTL8366RB_LEDS)
 	struct rtl8366rb_led leds[RTL8366RB_NUM_PORTS][RTL8366RB_NUM_LEDGROUPS];
 #endif

---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-rtl8366rb-vlan-15plus-fix-731593dcac99

Best regards,
--  
Linus Walleij <linusw@kernel.org>

