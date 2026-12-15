Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319721;
	b=UJtTQB2cghEqqcTAxjXGhywb302lAwS4xkI9YGYk6oZdFyQ2yHqYvs1lOIEEw1b7mE8L
	 O3Mr20yDajLNhWo+GyXsPrQH3KY65h2ucNd8IKQnMaoX3qmhq2E1CWv//RjQU4+t0KVUV
	 1+ozdR/GYM5rvLEXbyQrX89tJHneJQdygAoZXY7Bx4bWnjbMk4lz3ZbtuO8JxsvL5enwM
	 LVt3rlKnL84J8KYQOYffVOaE1USnrn6goIM9z2G3gSfJZ6vOiaPCHoIBqEJC2tHp9pZ8i
	 12SIYvUF1ng5Fehvj82AnHXCndMXjqlf3tL5ixmXIIjediRv22Hsm3QasFjajUZcdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3wEeaua58pRPtW+tFn4Dam1T16+RHhfFro1CdQg29Ok=;
	b=ZtT79ndnbOitsm+aa73zXbKJxXwCIDAa7e9BFYX/gGwIAnfEKVu7RgdCwt5+0XmZn70M
	 fS9kbhOMCCoyjlopbfd+bU6DzZ0RwBADOh71xK0S+V6NQVrMavptLwiCC7atnLz69onXX
	 7MAfrDBGaxXQNF0NEfq6Gh/ioXSejwbD9SZ4HMVbgMVziM3LaoP69jIzhc35aq1gAWMST
	 2t+WMDprqYjb0mfh48759nkE6w+uLBWbz9f5voBXdiwjmhwrRdqVYXcccUX+MxxUDz3i7
	 UTE9APJ12Cbv3XZUPB9Z4oPgYcpNisunf/V7OADrrteG7TiFoXvKF+4T1doi0oLSipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9KpCrkc;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8089606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8089606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9KpCrkc
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so735470eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319720; x=1797924520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3wEeaua58pRPtW+tFn4Dam1T16+RHhfFro1CdQg29Ok=;
        b=b9KpCrkcNbxeUp6qfj5UtqwkLyrHHQPlLBey3Aiep0HVDt5vJ8Lzi/2LDR0p2NofLB
         MK/P9rS8pALM19RC4fmHlSYTGSeNZKAG5wY7c95ekYGE5dWrBwnIDY7SxiRrCeMabOx0
         QLWI+y29jdDlQgp772dJt+FSpvpa3tmU+eJM8v4AoD30KAnauBU4pk12kxdisS80tpuO
         HYNqL0Sg9HStcZ0VaLmNV77lg+0vdgCLG2Px010JObT0v4Gk+4nLgaGf2TEnDi3RBe/9
         djZJ7zCURhLdTrBxNUa9UA1CDWKY5SncbxMLujGeQVqkZSUaGe+Ubxs6M1ZqQ2gbmt2X
         WkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319720; x=1797924520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3wEeaua58pRPtW+tFn4Dam1T16+RHhfFro1CdQg29Ok=;
        b=MUwM5LrQpuIz9mp7I92kH+zegz/JjZ0KvuE+RWlEKkRndu1KysPh6GWIhQMlwrGxhL
         RbrE/bRBss9EXIJ5QMPbnkq1Do0mfsP6ldBUhoymt5ST8s9AG90cCoip21BQ42YlCa1M
         GvVsJui8voRW0hKCkodlV4lh2awLREvTGvU9cOuONptOWT8fF7ZrE0wFgimnqW2ZbYJK
         dxqvglE0AwMLHnXlwQ+OrFeo/MEBADtPKJz0iSVhEyJI3OmcLOtzvMB9sYA6nbU+ffOo
         cwn3QlbLvUl2k3nwVw7v1TV7OACvJiBJdWqaT8JqY+yT+3whW001JUn9vzMjaLauAl4H
         WJAA==
X-Gm-Message-State: AB4q+uH+JlF/JNMk8WalmH+VVdivYY4Hrb+eoODpldbnHlidPH5ePP1f
	OucljviqDqNp4AIU/xTb9E+GIqkERfPfUkXnJQN+lMnc8qngT6Q+Y20BDtv31IuFxxY=
X-Gm-Gg: AZFdTZc9TsuYHnDE9QTxb93nWlkBWAR4ngZWxavUoWCrN4yU1swQFOFgBei9n+01hdu
	2XRbS5qGBkkIF4enlWWkjQE3Ln71TCoApQueLIYicwi6j0DNJXRZwnwiyOOiQTBYlJ07MA4kBfQ
	IiVEwR6MmZwS28ncQBGLMv5uq5IXvIAr2NbVMI49F70P662AzdVQMmzMWLTffdwPw7hPYX7xLhq
	XgAVSK0+6at9QHHElgJLjoFepddzdcGR6UyoXpV+Nb//xqDgTO7geQEDGXkfjbQSM+yW68/xI9i
	8htMzMsdZvtb/LfyMsLXRIDznGk2yJtuBKa/k2J8B8kLxnC8pSc2+bjFkdHSENFiGiNg19Zo5HU
	VgvEUx6jAZZk7zvBYjTzUDe/BzCxfB+3+FhHtVXCD182+joDjyxkj4FQuS7NJrZ+3u4954/tJiM
	Ss51Fk4nen6ktDYC6prDUxhcNZChMmkJxjx+puFVKMwwvjBxjXIcTAIwsi11H4X0C7rTK9V4ISW
	+4opA8K0a92lvJGauiSYbQjgZErQlhsSTyehajU+xTdZuLKi99Lw4i2eU6yfr05G+1k2zHrsYJF
	EKxEGkelH452rmmajMIRcJejrn5lT66TESfOQW0KcigisgOxDBeGBkCLwPBUsWsH3k5V
X-Received: by 2002:a05:693c:3944:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a40aa12dcmr1652594eec.10.1797319719822;
        Mon, 14 Dec 2026 23:28:39 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2723655eec.19.2026.12.14.23.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:28:39 -0800 (PST)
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
Subject: [PATCH net] net: dsa: lantiq_gswip: use the PVID of the port, not of the bridge
Date: Tue, 15 Dec 2026 14:28:30 +0700
Message-Id: <20261215072830.974227-1-quan.nn24022000@gmail.com>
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

VID 0 is also used for the VLAN-unaware entry of a bridge. Do not look
it up for a VLAN-aware port without a PVID, so that such a port uses
Active VLAN index 0 and drops untagged traffic as intended.

Fixes: 21c3237c60c3 ("net: dsa: lantiq_gswip: remove legacy configure_vlan_while_not_filtering option")
Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
---
 drivers/net/dsa/lantiq/lantiq_gswip.h        |  2 ++
 drivers/net/dsa/lantiq/lantiq_gswip_common.c | 28 +++++++++++++++++---
 2 files changed, 26 insertions(+), 4 deletions(-)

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
index 861d9df4ff80..b055b25ce9d6 100644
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
@@ -1080,6 +1097,9 @@ static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
+	if (priv->port_pvid[port] == vlan->vid)
+		priv->port_pvid[port] = 0;
+
 	return gswip_vlan_remove(priv, bridge, port, vlan->vid);
 }
 

base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
-- 
2.25.1

