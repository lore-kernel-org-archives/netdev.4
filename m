Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486539;
	b=K3/ifTkJxhirtha4ic0YqlRkll9fD59ETEHjqL8SlpAuGxzJjGCK7tsT1AsY0rSRPBWN
	 eSjus3aPjmO3IYzpsXwHwXwj5mArT+FkOkdXNJSSEidpdlPz8kBR3WO/VSJYdZNMH04NL
	 l9DX7s2lXj1Bwtq9Nmm2TEI/N85Mr64hZ2fHA156A3IBomfUYpG95tXScf1YS3v4GBvz3
	 D7hQsuGTv+9yqwsvJDi2X5oQwUNEqOzoABdahMtPAHWVA/ITxbkhnL7SYYAtq77Ej3wfh
	 qr+BFsm7or6PPp9yl1E+V5asTcUixAugpU+mYo8cdbDYR7BUxi2H/mKUNOmJ+5/4FrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486539;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=3rgFljV0qB4fDTnml0xOZBhtxz+B01Q2LnDzJ8g3lLc=;
	b=Q+Cp2Qo7l4w2UTQ3iwF7OC4Kj/DqHSXDxg1BCWy32W4Wxgswp891jD6uq3MNfhgtkN32
	 CLytlfTLbyuXHJ5BKwObij3S/LkNT8CtmvlEpbB/B06cALFsYW6zK2C546dB62pQJFnLW
	 y4t0WWPw+mvdx8hf+KglPR2t7YyIQ5intPA4d9cmeIpsvTirA3F+LiQKDcF4/auCNKVoc
	 34tczOWKkGNu73a4C1jagm9VMKV7XLMZ122dqTos9F5mpFw5E9zi5hMqwISgWF9bEyQo7
	 PgNz3IDBnJsGlxOGDimw/pG0vExCG1cX5X4mgk40aFCuorFRY8h1rPezivxrLTBWiEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkPNyMyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE833606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkPNyMyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26B81F000DB;
	Mon, 28 Dec 2026 19:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486539;
	bh=3rgFljV0qB4fDTnml0xOZBhtxz+B01Q2LnDzJ8g3lLc=;
	h=From:Date:Subject:To:Cc;
	b=jkPNyMyunNThOj8IN3Cr2hvyt1FSmF3gx0dLaHhOVs0Bj43Kp2L9ASuPNEX5eFTcn
	 5uxWHVvrVJsJ+/8A6GxFK8cewx6wlQOxM3dBkfjV5jlqixeL2NFJoXNK6Uv6RLUC/b
	 YMa/8chZK/o1KoTx4SY5FwMuyIfRF3x1UgSAjMzZij5WecR53HEXTl02YMmR5dyD4r
	 GUiBgpDMFGL0yd2bapPlcR3wuC4k7gimRZrcMA94FrDZJqddKj/5QyakRSqBp+2CbP
	 N6SgHoidku48QSPPfwZdHsskVzm2DXxrHJ24uO+cYXf/raLWuwJz9xhPOfvYiZOjO2
	 Jnpa9L9V3/cEA==
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 28 Dec 2026 20:35:34 +0100
Subject: [PATCH net v3] net: dsa: realtek: rtl8366rb: accept the first VID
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-rtl8366rb-vlan-15plus-fix-v3-1-b827cf544aa7@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2YM00q1rLyHcUHLgI2kkBYbD
 OHuJqx0Y1z/5P0VEkfPCWqxQuTskx8D1EIVAty9CT2jb6EWIEupSZLGOA9npXW0mIcmIFXT8Ez
 Y+QVPiiqjWtc4Y6AQMEXu/LLbVwg8w60QcPdpHuNr/2Xa0x90JiRUZ+pce3LWyOPlwTHwcBhjv
 7NZflLmFyWRkFptS2W5s0Rf1LZtbwE7sjETAQAA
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

Verified on DIR-685 hardware.

Fixes: b7a9e0da2d1c ("net: switchdev: remove vid_begin -> vid_end range from VLAN objects")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
This patch now targets net. The VLAN-handling changes previously intended
for net-next are now in mainline, so this patch needs to be applied as a
follow-up fix.

The underlying bug predates the VLAN-handling move; backports to older
stable trees will need to adapt the fix to the shared VLAN implementation.

An LLM assisted with diagnosis and development.
---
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
 drivers/net/dsa/realtek/rtl8366rb.c | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 2e6ce1261a8c..37b9af7c0244 100644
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
@@ -1943,7 +1934,7 @@ static int rtl8366rb_vlan_add(struct dsa_switch *ds, int port,
 	u32 untag = 0;
 	int ret;
 
-	if (!rtl8366rb_is_vlan_valid(priv, vlan->vid)) {
+	if (!rtl8366rb_is_vlan_valid(vlan->vid)) {
 		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
 		return -EINVAL;
 	}

---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-rtl8366rb-vlan-15plus-fix-731593dcac99

Best regards,
--  
Linus Walleij <linusw@kernel.org>

