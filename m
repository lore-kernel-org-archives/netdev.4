Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378977;
	b=kRncj16bDfPbjwe8eAKpuykApRK0OSoTrcVJ761BzD+A4bpInTCouENb1x6B+js9YaJ0
	 0HgyTRyTG+onuu5IRP/4S3jeaULIgEhodnf2dlOQpkEMwH1aPv12N+ORoKtJ1XHMqFi8+
	 akwU5vkHTRA7tJLhS8b7XyeqqEkX3hW/qsdhkIpN6Mz3skCisKukrUcpMosCns15dVJOX
	 HeMdOA3W8ZtbULVeEFWDUVfItsBs/JVvABkZrwop9DVmdemS/YybZU4Sl0jEgTR7HGR8L
	 PGwVabUyEiIc7M7lS4638H+VZs+nCrKTO/7llCluiyU9GJU/RaFEWoaZnVB2sIGY6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378977;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=gYm/ZNzA1+bGwxJqL3jIBcXgVDhy6fGxY1I1ygIg95s=;
	b=SoEzvbbbJXSl7paq68MXbr1SRSlVi7Ljb/fzJWUvaFZrpgcDrXIIyhYQImDaI1UF7//q
	 8mbGL1Qq12mIvzolrWq9whff0VCSZqtC72xanUamx5Nda8EMRu8wT29hxxHrAgkQmx7pM
	 Ppf6WZ4Snwg/FlrTGHR2SHp0bx+AurbiQGMZ6ZjMJyHo3waUwPQ4B0ouO1qknpToL0VM3
	 nDKXLYIvfbGNoTIInBAHBnbZExCBWp2Kyega2xpz78a+Y7jHdrRfxK0ddv0Hcp7zDLfJ9
	 JeWhbyUqI29SNgvT4AkQ5d3tBZaHwy2cq/8jKEB4iYSWHoJDIalcH9aEd7kL/Hg4jlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar6JtYve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C0D606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar6JtYve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495D81F00936;
	Tue, 15 Dec 2026 23:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378977;
	bh=gYm/ZNzA1+bGwxJqL3jIBcXgVDhy6fGxY1I1ygIg95s=;
	h=From:Date:Subject:To:Cc;
	b=ar6JtYveA5gae45mO9vRwZZAt0AQVyuPO1XJhjcCRsDqWE7cglQPdHClUKTxQhu85
	 sGZYQWze763J+jvgKi/Rh365E6tPRVSDanYTBdgO+X8InWfzAsm38gLmNn8xqGIg8C
	 86R+Q7GfaFrWtQTzy3UvPBeo54B0ybqa7vux3S6V60A3tXB2llNgiJvj4sLZTs/zb+
	 oyHN8aYMWlKS1ym+2YliOxQSqYV22N9JGKFTxKLa63uQ2ebrxLhlvco6IW9GSN0Mjq
	 xM62uaC35YobgAWLAE6jrP5x2Dm3bEREclnuHl1Qw+lwOHlLvtxFqHXYdJJ1E5aamM
	 tY/PKa5E28o3A==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 00:56:09 +0100
Subject: [PATCH net-next] net: dsa: realtek: rtl8366rb: accept the first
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
Message-Id: <20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX2egKrHVq5QurJm0A2KD2iCE3
 L3Qd4B3oHEVbgjqQOVdmnwKgtKTQnrH8mKSBUHBXIzTRjuqPd+sc/VJe46F9Lzlb6NVBl2tnr1
 dUkzeY1LYKq8y/vcdhTsVHh2P8/wBTWJ76nUAAAA=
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

Validate the new VLAN against the full 4096-entry VID range before enabling
4K lookup. Keep the checks in the internal setters, which run after lookup
has been enabled, and reject out-of-range values before changing hardware.

The failure was reproduced on DIR-685 hardware. The fix was built for
ARM and verified on the updated DIR-685 image.

Fixes: b7a9e0da2d1c ("net: switchdev: remove vid_begin -> vid_end range from VLAN objects")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
This patch targets net-next because it changes rtl8366rb_vlan_add(),
introduced by dfdc032e8c9e ("net: dsa: realtek: rtl8366rb: Move VLAN handling
into the driver"). The net tree still uses rtl8366_vlan_add() in
rtl8366-core.c.

The underlying validation bug predates that move, but it needs to be
a stable backport.

An LLM assisted with diagnosis and development.
---
 drivers/net/dsa/realtek/rtl8366rb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 2e6ce1261a8c..51afe26b619d 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.c
+++ b/drivers/net/dsa/realtek/rtl8366rb.c
@@ -1943,7 +1943,8 @@ static int rtl8366rb_vlan_add(struct dsa_switch *ds, int port,
 	u32 untag = 0;
 	int ret;
 
-	if (!rtl8366rb_is_vlan_valid(priv, vlan->vid)) {
+	/* The 4K table is enabled below, so accept its full VID range. */
+	if (vlan->vid >= RTL8366RB_NUM_VIDS) {
 		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
 		return -EINVAL;
 	}

---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-rtl8366rb-vlan-15plus-fix-731593dcac99

Best regards,
--  
Linus Walleij <linusw@kernel.org>

