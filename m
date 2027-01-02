Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906529;
	b=y0RMVD+KTu50VamrF9sukQYlatCC56HEU0XTidoGIsjBq2f2fOau/0dmk5PySDhFLJLX
	 kEL51J8hxFci/qRw0kPpR3TPavOJE7Wo8g2grEyZ9IJJYnUKGBEfebvwE+MSL9uqVrfFj
	 zcfmab387jxCqQcLG2+uM8YbAEVv9KwAq+BLr7sf0SrQfdgdxtlcrLfgboapuwuyS86eK
	 SLyb1xeLgfZwtvBkrcIjy+Y3oV5i+pMYCHX6WjVr75iP01nd91ZLEcQzHFIFK3ejyv8y5
	 yxCO5k0TCzEywbWv9QgLELsMkRbCSVHyd711gyH2si0ZbmcdCUNckQWXzFFOQ6g6JlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906529;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8NBvNVoL0vNWfFahG6yM6JjuG70p3VEkia7gpegAUXA=;
	b=JkVwmxpi1aT+lHHYTdZhNZ2ZxPAJljAx2l/NSrAObRIZO6Tm7eS7ZcAnZg695QcCfl4B
	 nBIa6swIIs7sARKdPksDzonIVi3GY3WnvMyAgjKSSyZIYFG3N4sUQzM75g4FNQjJqwLiF
	 cUiJujHpE5eWpKqn6FUl2GrBOrZrQl34K7oceX0cOZlX732yGOScxT/HZFChko/8jManP
	 Yv4sdNH3gFki48l+Kwq79Tez8j5Zu4onXvwKCrBMecIv/QGsaqFjuY2I5qXBxXp4RBuHX
	 GpafE5lb3pQUdMQDym/q7tmTFwGpNMTYuWSoK1/PSjJzE8Yeu1oE7WMvT+ym7zeD9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kw79iNSg;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494DC606A31F;
	Sat,  2 Jan 2027 16:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kw79iNSg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=8NBvNVoL0vNWfFahG6yM6JjuG70p3VEkia7gpegAUXA=;
	b=kw79iNSgzNRED3pGUL1vs6tc1UxBeXNbUvszNdmDq+9iDvuYG3aRseFNLn4MqC
	Gq/4YbQehRPTc90dSuC+4+2rxtYjHf6YBP2S46ZsTD17rB+OZUOuzqvS34GKGyBH
	m1NOkvsb3Zj+0jRo2uIkocNiOvXkAiT+xR4Iu4ySgBU1s=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnL2iMIjlrM1X+Sg--.53497S2;
	Sun, 03 Jan 2027 00:15:09 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: alex.aring@gmail.com,
	miquel.raynal@bootlin.com
Cc: kuba@kernel.org,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net v2] mac802154: enforce configured security levels on RX
Date: Sat,  2 Jan 2027 16:15:08 +0000
Message-Id: <20261231052805.c6b7a1705f604482@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230111257.6a586338@kernel.org>
References: <20261224073538.1581722-1-shawnq1@163.com> <20261230111257.6a586338@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnL2iMIjlrM1X+Sg--.53497S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF4DGFykAw17tF13ZrWUArb_yoW3AF18pF
	1DuF9xJ34kX347urnxXa1kWryYvw4Fv3yYyrZxJFn5Cr9Ivry8ZFWxZF1SqFy5tFZrZay5
	ZFs8Gw45CwnrWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j00PfUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzw3U4ms5Io2GkAAA3f

Incoming LLSEC policy is not enforced consistently. Unsecured frames can
bypass a configured nonzero security level, and secured frames can be
accepted even when their security level is absent from the configured
mask. MAC command rules also need to be selected by the command identifier.

Treat unsecured frames as level zero when a matching rule exists, while
preserving acceptance of unsecured MLME traffic when no rule is configured.
For secured frames, authenticate first, then select and enforce the
policy using the decrypted command identifier where applicable. Update
replay state only after authentication and policy checks succeed. Reject
duplicate policy keys. Read coordinator parameters under the existing lock.

Fixes: 4c14a2fb5d14 ("mac802154: add llsec decryption method")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Preserve unsecured beacon/association traffic when no matching rule exists.
- Select MAC command rules by command identifier and reject duplicate keys.
- Apply the configured mask after authentication and defer replay-state
  updates until policy validation succeeds.
- Protect coordinator parameter reads with the existing lock.

Tested: a temporary in-kernel QEMU harness called
mac802154_llsec_decrypt() directly for unsecured data and MLME frames,
level-zero and device-exempt overrides, duplicate command rules, and valid
protected data frames with allowed and disallowed levels. This was a direct
function test, not an over-the-air radio test. The modified llsec object builds
with W=1.

 net/mac802154/llsec.c | 120 +++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 90 insertions(+), 30 deletions(-)

diff --git a/net/mac802154/llsec.c b/net/mac802154/llsec.c
index 32565f18897e5..4516bd60f71b7 100644
--- a/net/mac802154/llsec.c
+++ b/net/mac802154/llsec.c
@@ -492,12 +492,27 @@ llsec_find_seclevel(const struct mac802154_llsec *sec,
 	return NULL;
 }
 
+static bool llsec_seclevel_exists(const struct mac802154_llsec *sec,
+				  u8 frame_type, u8 cmd_frame_id)
+{
+	struct ieee802154_llsec_seclevel *pos;
+
+	list_for_each_entry(pos, &sec->table.security_levels, list) {
+		if (pos->frame_type == frame_type &&
+		    (frame_type != IEEE802154_FC_TYPE_MAC_CMD ||
+		     pos->cmd_frame_id == cmd_frame_id))
+			return true;
+	}
+
+	return false;
+}
+
 int mac802154_llsec_seclevel_add(struct mac802154_llsec *sec,
 				 const struct ieee802154_llsec_seclevel *sl)
 {
 	struct mac802154_llsec_seclevel *entry;
 
-	if (llsec_find_seclevel(sec, sl))
+	if (llsec_seclevel_exists(sec, sl->frame_type, sl->cmd_frame_id))
 		return -EEXIST;
 
 	entry = kmalloc_obj(*entry);
@@ -529,17 +544,24 @@ int mac802154_llsec_seclevel_del(struct mac802154_llsec *sec,
 static int llsec_recover_addr(struct mac802154_llsec *sec,
 			      struct ieee802154_addr *addr)
 {
-	__le16 caddr = sec->params.coord_shortaddr;
+	__le16 caddr, pan_id;
+	__le64 coord_hwaddr;
+
+	read_lock_bh(&sec->lock);
+	caddr = sec->params.coord_shortaddr;
+	pan_id = sec->params.pan_id;
+	coord_hwaddr = sec->params.coord_hwaddr;
+	read_unlock_bh(&sec->lock);
 
-	addr->pan_id = sec->params.pan_id;
+	addr->pan_id = pan_id;
 
 	if (caddr == cpu_to_le16(IEEE802154_ADDR_BROADCAST)) {
 		return -EINVAL;
 	} else if (caddr == cpu_to_le16(IEEE802154_ADDR_UNDEF)) {
-		addr->extended_addr = sec->params.coord_hwaddr;
+		addr->extended_addr = coord_hwaddr;
 		addr->mode = IEEE802154_ADDR_LONG;
 	} else {
-		addr->short_addr = sec->params.coord_shortaddr;
+		addr->short_addr = caddr;
 		addr->mode = IEEE802154_ADDR_SHORT;
 	}
 
@@ -560,7 +582,9 @@ llsec_lookup_key(struct mac802154_llsec *sec,
 	if (key_id_mode == IEEE802154_SCF_KEY_IMPLICIT &&
 	    devaddr.mode == IEEE802154_ADDR_NONE) {
 		if (hdr->fc.type == IEEE802154_FC_TYPE_BEACON) {
+			read_lock_bh(&sec->lock);
 			devaddr.extended_addr = sec->params.coord_hwaddr;
+			read_unlock_bh(&sec->lock);
 			devaddr.mode = IEEE802154_ADDR_LONG;
 		} else if (llsec_recover_addr(sec, &devaddr) < 0) {
 			return NULL;
@@ -738,18 +762,18 @@ int mac802154_llsec_encrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 	read_lock_bh(&sec->lock);
 
 	if (!sec->params.enabled) {
+		read_unlock_bh(&sec->lock);
 		rc = -EINVAL;
-		goto fail_read;
+		goto fail;
 	}
+	read_unlock_bh(&sec->lock);
 
 	key = llsec_lookup_key(sec, &hdr, &hdr.dest, NULL);
 	if (!key) {
 		rc = -ENOKEY;
-		goto fail_read;
+		goto fail;
 	}
 
-	read_unlock_bh(&sec->lock);
-
 	write_lock_bh(&sec->lock);
 
 	frame_ctr = be32_to_cpu(sec->params.frame_counter);
@@ -781,8 +805,6 @@ int mac802154_llsec_encrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 
 	return rc;
 
-fail_read:
-	read_unlock_bh(&sec->lock);
 fail:
 	rcu_read_unlock();
 	return rc;
@@ -1009,14 +1031,48 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 	struct ieee802154_llsec_key_id key_id;
 	struct mac802154_llsec_device *dev;
 	struct ieee802154_llsec_seclevel seclevel;
+	u8 cmd_frame_id = 0;
 	int err;
 	__le64 dev_addr;
 	u32 frame_ctr;
 
 	if (ieee802154_hdr_peek(skb, &hdr) < 0)
 		return -EINVAL;
-	if (!hdr.fc.security_enabled)
+
+	if (!hdr.fc.security_enabled) {
+		read_lock_bh(&sec->lock);
+		if (!sec->params.enabled) {
+			read_unlock_bh(&sec->lock);
+			return 0;
+		}
+		read_unlock_bh(&sec->lock);
+
+		if (hdr.fc.type == IEEE802154_FC_TYPE_MAC_CMD &&
+		    skb_copy_bits(skb, 0, &cmd_frame_id, sizeof(cmd_frame_id)))
+			return -EINVAL;
+
+		rcu_read_lock();
+		/* Keep unsecured MLME frames working when no rule is configured. */
+		if (llsec_lookup_seclevel(sec, hdr.fc.type, cmd_frame_id,
+					  &seclevel) < 0) {
+			rcu_read_unlock();
+			return 0;
+		}
+
+		if (!(seclevel.sec_levels &
+		      BIT(IEEE802154_SCF_SECLEVEL_NONE))) {
+			dev = llsec_lookup_dev(sec, &hdr.source);
+			if (!seclevel.device_override || !dev ||
+			    !dev->dev.seclevel_exempt) {
+				rcu_read_unlock();
+				return -EINVAL;
+			}
+		}
+
+		rcu_read_unlock();
 		return 0;
+	}
+
 	if (hdr.fc.version == 0)
 		return -EINVAL;
 	if (hdr.sec.level == IEEE802154_SCF_SECLEVEL_NONE)
@@ -1043,35 +1099,39 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 		goto fail_dev;
 	}
 
-	if (llsec_lookup_seclevel(sec, hdr.fc.type, 0, &seclevel) < 0) {
-		err = -EINVAL;
+	frame_ctr = le32_to_cpu(hdr.sec.frame_counter);
+	if (frame_ctr == 0xffffffff) {
+		err = -EOVERFLOW;
 		goto fail_dev;
 	}
 
-	if (!(seclevel.sec_levels & BIT(hdr.sec.level)) &&
-	    (hdr.sec.level == 0 && seclevel.device_override &&
-	     !dev->dev.seclevel_exempt)) {
+	dev_addr = dev->dev.hwaddr;
+	err = llsec_do_decrypt(skb, sec, &hdr, key, dev_addr);
+	llsec_key_put(key);
+	if (err)
+		goto fail;
+
+	/* Encrypted MAC command identifiers are available only after decrypt. */
+	if (hdr.fc.type == IEEE802154_FC_TYPE_MAC_CMD &&
+	    skb_copy_bits(skb, 0, &cmd_frame_id, sizeof(cmd_frame_id))) {
 		err = -EINVAL;
-		goto fail_dev;
+		goto fail;
 	}
 
-	frame_ctr = le32_to_cpu(hdr.sec.frame_counter);
+	if (llsec_lookup_seclevel(sec, hdr.fc.type, cmd_frame_id, &seclevel) < 0) {
+		err = -EINVAL;
+		goto fail;
+	}
 
-	if (frame_ctr == 0xffffffff) {
-		err = -EOVERFLOW;
-		goto fail_dev;
+	if (!(seclevel.sec_levels & BIT(hdr.sec.level)) &&
+	    (!seclevel.device_override || !dev->dev.seclevel_exempt)) {
+		err = -EINVAL;
+		goto fail;
 	}
 
+	/* Commit the replay counter only after authentication and policy checks. */
 	err = llsec_update_devkey_info(dev, &key_id, frame_ctr);
-	if (err)
-		goto fail_dev;
-
-	dev_addr = dev->dev.hwaddr;
-
 	rcu_read_unlock();
-
-	err = llsec_do_decrypt(skb, sec, &hdr, key, dev_addr);
-	llsec_key_put(key);
 	return err;
 
 fail_dev:

