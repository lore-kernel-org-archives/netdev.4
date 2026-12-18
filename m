Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564360;
	b=ySZ7GQPS3Q1t6bMkaRcSGRJitBZA6y6RJ20VKTUDFwa4+zx9aPA3Pdhi7qldTq5qD/gV
	 Qga+lLy1CV33lHqiZTAHWp3dcBdkj/mKAVLO3bWLLgLKGUU5tvb/BHtDaTIAk/Morct3w
	 CfuMvNFhMMjsioDwSBzSqs1/ooQ7nv3ci2sexeuuVjE1+/PHc8wB/PBg9yonytkTd/glr
	 LM4JUZLGX1Pw9agTLh6/SP+BYwNLXNi/JrDc2kJk+yXx2iYfdWKTUuL8jrKv45frH/MFX
	 UBzBaaDdXa6zZxRMUXWqJS1qkgSDQKKGi5eCpI7yHWX/YLUtQxXzt7oKZx6a8857ZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GIuE2Bb6Vpt0KAAdu4l1PYMmytXxtLhchUp4LxC7EiA=;
	b=l1bSvvxNFRPQlc5BcXmxPRtWEt7qUPHpo88O020Tei+ivdF3Pq+w7VcabymN4YJgu2g0
	 tMBn0aVd9/fPRgaHJoPrgT47Xh7dc6d4r/IgG9XXFyOVJgbs5E3tZS72bo9Y4xiztqv1e
	 jvbLYcsM3nCc1Y+dQS80fbtdSgbvc9Qh3uqRgqmZRfJD+33coKh5AIaCnWi6+zE9d/pEB
	 wbZHbT0pz9q7QqRS1KMnS6qSLK4gLs39LMx4aeMBCby1DFQH7WlYu7INsew9j/rf2sNwD
	 icVT2+16dcCkBpUHubhJf0KHH3wPaU8wbPmnmCkaCcdzYq/5zlCAd5CGb5FNaZRKtsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzF5Aja2;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572E6606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzF5Aja2
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2258945c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564359; x=1798169159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIuE2Bb6Vpt0KAAdu4l1PYMmytXxtLhchUp4LxC7EiA=;
        b=LzF5Aja2fRyDN1F8pr7lPXscz8VwOttCaSxVo3TMMSuxmzkIWVwwKMJL+QWBzpnnmt
         F73iYLvZ5aUaISZo6fsGcsRaewatr53LqnTV446P+qU0si9d1a3+giHR+q/9ngTAUS0n
         lwTbDd1XzDCTWGVKiBQJJsYhpo+trBU1DzP51lywiIM81ndc0TCd+kCuc2dJWZNDWJxi
         IBQjIUBSZgXvBOtx+xl3FvJEmG8cWNqDhyx2JJ5SoDNTQNQBEJVWlqk4bDEBepw0H0eg
         8D4cz9rcv2OGl9prEXVmpDLDMnf3aXNmi1GSaAMjR7BmlNXVSMQdSxiC9oHPcD4Khf4X
         jdPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564359; x=1798169159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIuE2Bb6Vpt0KAAdu4l1PYMmytXxtLhchUp4LxC7EiA=;
        b=ki0UhEzu9Lt4VxPGTtRbq30ABIpfbF/R638oF84wSM8B+LbaTXxWOem/4W2kuf5uic
         8KdlhwE9M2pP2frmSq3rXkzSN7EnpthX4/g1L8ET10P8H2VPxzXmdVRG+b+7bUfNX9CM
         SyrVJFK53hG/N0AaW9iEgzNb9uWzLtSCLyMLkFuW3OkE4GLMHdVb4A6EJCCCZmBSYBW1
         mbEU2WP5xU+XYJmXBsPmeoG59A77C+BDokQ6PcCruGftc8PlPGncu0OyIkH/pfiWhdYq
         LA96kkSWwKhkWlFF+dvb+gBB93cSKg4xgJdqOuDY2Gp6pQH7ZQWotYISxGqSt5fNkNjl
         uPjw==
X-Gm-Message-State: AB4q+uGjsm9C6FybLc0EC0vjKIPi3ButZp7gVlcRyT9UdB+XbWefhE5P
	EqFWXbktD+Zov+H3amYOKne6hPGzhKSGrcpYtE1VEv+vF8QZUia/B3Vgjl6zxMyS
X-Gm-Gg: AZFdTZdSh2ItikBSQQRvim1ZN/DwZH5aywiKWXzOpAJS5I7YW+dMXWcdDc0L6EwlCem
	Ilyql307FOSDmqIIJBYtuq+nhI3ILl16g2mGAEIiuO5z+MMaSh1i6Lm7qD94N6YAk8MuGC10A8y
	6m+clefydVr6E4Mnf45YSKg/+UjnCAaL9RBP7gFBVhLy9Id3r+XY+Y6n6+pt1fgiIA1+N0JSlR9
	dlWaF+KEUEVn0n6xBhNFxg+ni1XGUVgmsHbZuJLQNiSZbKRFmIKgwZCSeKQLk7ni/At7Wi0athe
	5uaucbqZ2kbqivWZRF+9hBoKDrQkBy+bajyMKm6U8dyLSsCuAcPv7NVhTrM8YLxnXlGplKz4JQC
	/gJKZLfuf++VVXeTK5kEdB9nAi7e/1QlfPlJRGYIA1lFf0kdkvNJMNqvG1WQIryPXKfymz4H+HD
	gq6q5egC+nJWiN52oUvKmksoUZFzhwhBCG8u1NATIz8xzoz7/h7IcF8DgTTLKbzjcPVfWGq9JUq
	ix9y1l2BTwuYZWu3zCqebCBNJUfgq4EKkfZg/j1Y76cH5oYPOhqTfBwf0gIbu3Ygrs9QUBahC5Q
	ehiP+deyehFEsNqCY8tuL72LaOZ5htHlaEoeBNGj4maOh23Zi8jXXzPhxO7GZxW+QyxZCcgw5lP
	xlHctKXBo8I+a3PiBH58g3mDXfR6tGxvhOgUOgh18mHH7vfhJ
X-Received: by 2002:a05:701a:cbd2:10b0:1b5:bcec:8fa8 with SMTP id a92af1059eb24-1be999f5c5dmr727761c88.23.1797564359265;
        Thu, 17 Dec 2026 19:25:59 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm22871913c88.11.2026.12.17.19.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:25:58 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netdev@vger.kernel.org
Cc: hauke@hauke-m.de,
	andrew@lunn.ch,
	olteanv@gmail.com,
	daniel@makrotopia.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: [PATCH net v2] net: dsa: lantiq_gswip: use the PVID of the port, not of the bridge
Date: Fri, 18 Dec 2026 10:25:42 +0700
Message-Id: <20261218032542.398121-1-quan.nn24022000@gmail.com>
X-Mailer: git-send-email 2.25.1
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

gswip_port_commit_pvid() passes the bridge device to br_vlan_get_pvid(),
which returns the PVID of the bridge itself. Every port of a VLAN-aware
bridge is therefore programmed with the PVID of the bridge and its own
PVID is ignored, e.g.:

  bridge vlan add dev lan1 vid 10 pvid untagged
  bridge vlan add dev lan2 vid 20 pvid untagged

leaves the default VLAN of both ports at VLAN 1, the PVID of br0.

Passing the bridge port instead is not sufficient: the bridge notifies
switchdev before it updates the PVID of the port, so the driver would
read the previous value. Keep track of the PVID of each port in the
driver, based on the flags passed to port_vlan_add().

The bridge can still fail after port_vlan_add() and then roll the VLAN
back with port_vlan_del(), without changing the PVID of the port. So
when the VLAN that is the PVID is deleted, take the PVID from the bridge
port instead of clearing it.

VID 0 is also used for the VLAN-unaware entry of a bridge. Do not look
it up for a VLAN-aware port without a PVID, so that such a port uses
Active VLAN index 0 and drops untagged traffic as intended.

The bug was found by an LLM during a review of the driver, and the fix
was written with its help. It was not seen on a real device, and this
change has not been tested on hardware. It was compile tested with W=1,
and the VLAN functions of the driver were run in user space with stubbed
register accesses, including the case where the bridge rolls back a new
PVID VLAN.

Fixes: 21c3237c60c3 ("net: dsa: lantiq_gswip: remove legacy configure_vlan_while_not_filtering option")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
v2: - when the PVID VLAN is deleted, take the PVID from the bridge port,
      so that a VLAN the bridge rolls back does not clear it (sashiko)
    - describe how the bug was found and tested (netdev-bot)
v1: https://lore.kernel.org/netdev/20261215072830.974227-1-quan.nn24022000@gmail.com/

 drivers/net/dsa/lantiq/lantiq_gswip.h        |  2 ++
 drivers/net/dsa/lantiq/lantiq_gswip_common.c | 36 +++++++++++++++++---
 2 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dsa/lantiq/lantiq_gswip.h b/drivers/net/dsa/lantiq/lantiq_gswip.h
index 4f95877c59d1..b06b8419be1c 100644
--- a/drivers/net/dsa/lantiq/lantiq_gswip.h
+++ b/drivers/net/dsa/lantiq/lantiq_gswip.h
@@ -293,6 +293,8 @@ struct gswip_priv {
 	struct device *dev;
 	struct regmap *rcu_regmap;
 	struct gswip_vlan vlans[64];
+	/* PVID of each port while VLAN-aware, 0 if it has none */
+	u16 port_pvid[GSWIP_MAX_PORTS];
 	int num_gphy_fw;
 	struct gswip_gphy_fw *gphy_fw;
 	struct mutex pce_table_lock;
diff --git a/drivers/net/dsa/lantiq/lantiq_gswip_common.c b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
index 861d9df4ff80..d7cf27b6d3d6 100644
--- a/drivers/net/dsa/lantiq/lantiq_gswip_common.c
+++ b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
@@ -524,10 +524,11 @@ static void gswip_port_commit_pvid(struct gswip_priv *priv, int port)
 		return;
 
 	if (br) {
+		bool vlan_aware = br_vlan_enabled(br);
 		u16 pvid = GSWIP_VLAN_UNAWARE_PVID;
 
-		if (br_vlan_enabled(br))
-			br_vlan_get_pvid(br, &pvid);
+		if (vlan_aware)
+			pvid = priv->port_pvid[port];
 
 		/* VLAN-aware bridge ports with no PVID will use Active VLAN
 		 * index 0. The expectation is that this drops all untagged and
@@ -536,6 +537,9 @@ static void gswip_port_commit_pvid(struct gswip_priv *priv, int port)
 		idx = 0;
 		for (int i = priv->hw_info->max_ports;
 		     i < ARRAY_SIZE(priv->vlans); i++) {
+			if (vlan_aware && !pvid)
+				break;
+
 			if (priv->vlans[i].bridge == br &&
 			    priv->vlans[i].vid == pvid) {
 				idx = i;
@@ -1042,6 +1046,7 @@ static int gswip_port_vlan_add(struct dsa_switch *ds, int port,
 	struct gswip_priv *priv = ds->priv;
 	bool untagged = vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED;
 	bool pvid = vlan->flags & BRIDGE_VLAN_INFO_PVID;
+	u16 old_pvid = priv->port_pvid[port];
 	int err;
 
 	if (vlan->vid == GSWIP_VLAN_UNAWARE_PVID)
@@ -1059,8 +1064,20 @@ static int gswip_port_vlan_add(struct dsa_switch *ds, int port,
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
-	return gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, pvid,
-			      true);
+	/* The bridge updates the PVID of the port only after this call
+	 * returns, so keep track of it here.
+	 */
+	if (pvid)
+		priv->port_pvid[port] = vlan->vid;
+	else if (old_pvid == vlan->vid)
+		priv->port_pvid[port] = 0;
+
+	err = gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, pvid,
+			     true);
+	if (err)
+		priv->port_pvid[port] = old_pvid;
+
+	return err;
 }
 
 static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
@@ -1080,6 +1097,17 @@ static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
+	/* This is also called when the bridge rolls back a VLAN it failed to
+	 * add. The PVID of the bridge port has not changed then, so take it
+	 * from the bridge instead of clearing it.
+	 */
+	if (priv->port_pvid[port] == vlan->vid) {
+		u16 pvid = 0;
+
+		br_vlan_get_pvid(dsa_to_port(ds, port)->user, &pvid);
+		priv->port_pvid[port] = pvid != vlan->vid ? pvid : 0;
+	}
+
 	return gswip_vlan_remove(priv, bridge, port, vlan->vid);
 }
 
-- 
2.25.1

