Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702715;
	b=PsbBV0C2PMRMucxP/J0JsXC2Eoume11gFUf/JG1q32EGIvnT9CWEmf6EPrJN7DR9qKkr
	 peZK568ZMzgZ8dYrFpepBuGWHUXsvC3ewL8llDSdISL6OBu6QwzFj4OGGq0J6w40f4JXQ
	 SVJIQ27APFri9G8rAf7xNpjpiqtg6/Kxg5kCj/6y9Q7hUVqBvjWS2h9t+I0CDLL9CEKRC
	 7msvArl82WPfuRsiZBzzWr5MnIghgkDddKzEvNjjb216tvZqNRHm6e2EyZDmUwtM8F4pJ
	 QjSZjNw1x605HGbtVDZfiS3JdaSFSWH+ME1n5MF45z5l1fnr2pKIDYZIolQbOkwdgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702715;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=iDMoLq1mIn6x8CVxH7cmWKNYCw3DWj9Q2vkb8+ikhhU=;
	b=ZmZkgUr8IVmFxKsdEVIPo8jDP/i7N7JmfMphXVWr8JpJLBosUq506yZiUS9ZkBO5mM+t
	 Rto/giDsa2kEaxqavutgzXGXOHaif+D5vT7BgUmP1P2eifMF9x/nEouwTbvSaqfaAsyLs
	 3NfcNdXHGS6PKVgQnoz4Nqs/DEWGmCPWaO1gEf1Rm4z4gjJJXoPIrOXANg2ug6qP6CjOu
	 xyI4UJP6tcXiVtoo5xEdhcjD4ftf74X/UcE+CFeecEOV7Lo3kvKBWa4ZrE8WGwKFCM+qe
	 Iex3ZRH0HF+BXdbisZXxuVCPH1ZO17q7VtdRdMZH3UZERlqmRId6HIdztfw+x2ILkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgwkVUPG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E88E606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgwkVUPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3FD1F000D9;
	Sat, 19 Dec 2026 17:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702715;
	bh=iDMoLq1mIn6x8CVxH7cmWKNYCw3DWj9Q2vkb8+ikhhU=;
	h=From:Date:Subject:To:Cc;
	b=WgwkVUPGdeWmNxJKIl+iO4ofPDLWaAgWjDWkQAat2cXLOxGjJOIxlG7b4aLOrx9Wn
	 yEcHUSlo4CM3nZewP304ofhgkcRuUPNRe5D9HgYd6B+4o8HUG5Uk2yYLKDiJRYMXqP
	 19FtdzrhuYhJaeXnX8VUN5zY+fVDEeh6BpYnZqWO33L3yKDlHrB3khTfng0q017hI5
	 0k9nUlpKunLJoqG4qpYFM5DCyQNJzBV5pTwsgu2BLpZYNAQ63RG7MHgMS5DsRJS2Oj
	 9x9wj7Sx7U3ACBR5+pELkDQvNMse3rlXDpsriUj42WPLai1T4jfdx5XUzRLOyMBteR
	 WWcO6FOK7hDsg==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:51:50 +0100
Subject: [PATCH net-next v2] net: dsa: realtek: rtl8366rb: accept the first
 VID above 15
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
Message-Id: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTulSWo0rnqP4kLjqKEhysQGi
 3j3gifo+sP7ByRiTwkacQBT9skvERqhCgFu7uJE6AdoBKi7MlJJg7yFWhvDPebQRZTlGj4JR79
 jpWVp9eA6Zy0UAlam0e+X/YJIG0baN2gLAbNP28Lfa5rl1f/ws0SJupajGyrXW/V4vokjhdvCE
 7Tnef4ACo89r80AAAA=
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
This patch targets net-next because it changes rtl8366rb_vlan_add(),
introduced by dfdc032e8c9e ("net: dsa: realtek: rtl8366rb: Move VLAN handling
into the driver"). The net tree still uses rtl8366_vlan_add() in
rtl8366-core.c.

We will not retarget this patch from net-next to net right now because
of merge conflicts with the VLAN-handling move. The underlying bug
predates that move; a stable backport will need to adapt the fix to
the earlier shared VLAN implementation.

An LLM assisted with diagnosis and development.
---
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

