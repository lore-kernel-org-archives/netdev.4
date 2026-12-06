Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596773;
	b=K2YotsYtSlm7wTyTfb4CDf2xmqxgsaBucrjz+XJLnqctIJXI8VVuNn0XpMgDyKQVTqVY
	 wYIJtVyks1CliudHHTd0um/Zubum/0gSwHA5pN92Aveq6CJkUdPqwhHhT7TrE8oOVOh/7
	 g41PPMIj9U8Sddgv5P3YWlh6IVYoCYcxWZXUmMnBcbiUaTYTjuLzBzh2pEtOCKuqlpqPV
	 SrqaIWaJ9l/lAvEHVNT7vq8hONEnJc9YYXkwzUShwL8GvF0FWNCcGDayjdvIwJgCur+Rs
	 QS5VxH2hlcCiVV8+K2C1EmZGevMD9u1t5K/k3zg5Or8LSOGU/A4nQj56v3NsB+fXOfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=SmHu8UodJegGRB73Iqo87PzW5sYStGIXbu0JnkEDqyc=;
	b=WGQuaBH1fjEUzhrFlXcqGS8k5je8AsXaLAJxCBMni9ipJwPCDp5tSA809KYj5a00R2C6
	 5ecthpVKupIxdrR6HuC1+xLUjRV1ZA5+Bo8aVZap40bSQd9EODayp5A6ZBxt+F8aeYusJ
	 d7hclZG6ZzotYlc2VUFMsCVQa01KnKM1rbmbjrBq7aLadRncYxpL+FZ7muYHf6qtvsMsI
	 EsN3PreGqi20ZFHQHNzAAucnfm4FM2dFBbnINjGrXe9HzGBG1VCTaitBu1ROeRmj3eip9
	 qyywAVof4xQ7MUULLaUSkBiZ+KeeNiN8yRFDqntd/B5/LIPGgvY0fXVzqK4NirmymzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYRZxaIs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B42F606A32F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B42F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYRZxaIs
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3390000a12.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:39:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596770; cv=none;
        d=google.com; s=arc-20260327;
        b=IJDjT9zbV409SQFUknOQanFmBud/LZfqiPoLl5RIfggW05EDmcgjuTrrYwwFMwgjC2
         Sr6/UA1mSmSqPCVNEUAnMNcAJywHMyTOheRT7MPUUlt1qAwwgFmyCC9cvxVe8xBSI74o
         BDbvCECQIf5raaIITbddodlcs02RntEusZca37eKKkq8AeATHxLd//3KWq+R4+BmF+0B
         FvJEqQyqdA7qKlOGjTZiW7JApa2ASo0KJ33pmdUDqQLQH3Hy2kRpz6ON4h//iMQs/zZv
         NqTX67oDDtZ6TEkFVLCCbOcORdylICbObE0wwjmvrTnpTzW+0++7AbyWndG9VlPwEbAB
         H2tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SmHu8UodJegGRB73Iqo87PzW5sYStGIXbu0JnkEDqyc=;
        fh=07y0fFgof1a9yHN7nIHNo6kv+G7m3jJWZbpz1RnqQt4=;
        b=QqSgUl0fCDSBcpDJ2optXvzQsgrzloLTXN7LSaluY66QCA6g6MBeOJO7f33nAIpd8l
         PyolDnv0+of3E3SbZsZky5IVu2c1Nk3adhVR790mJ9z3EaGQuzO689LZ5Qi6UHZ+kdXW
         PAxWvHxXvHXgKMaH/hzJQ3o0F9qatjeYsAhdyEtAXa8o9ejFkCobiAXFXjZ51ZdwjC5t
         v1V1Xh5ltyVstRFQN9Dty/oyG7riw8IpW1TTtisqFCwivCdHczvIVXo8l5FvqvXUFfm/
         SW4ZesLPzvZP6J4weUR8M5xPWXLYyKvbp/sG5DW6jud91g4aNMlXuXkEKbPwCj7QcIFV
         +qkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596770; x=1797201570; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SmHu8UodJegGRB73Iqo87PzW5sYStGIXbu0JnkEDqyc=;
        b=JYRZxaIs6gqEe0eAwQvHvai/EpXbC8GdE9hKi8nFXbWzrhNsavbZpWAM173nxkSMfF
         DWcH4PgTDA5t+bIuFLLPIxNaSbfeCKkWgZa75kotxN2+33Hu89hiOR8FjkbE2yn5nKMF
         6hOfzG0lD1XYRIQ/xXrVZ3kcWNpTKmcFjOt5Lo+iNdgxbGoWLLTSteJ7O2hw9OPFqWx6
         dVRa7SfLFtVcREkTxO5o4nK3mR4tV6a+gkrLNXXBxjzywT3WdFWSIfvxl6m11mSAehn4
         88KAspjXbFIaEo+1WLUYqjHAzk0I+hXKbKYBioRg/WLkCd9iq6f/J9n76HdEhZ0PS9gd
         +u5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596770; x=1797201570;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmHu8UodJegGRB73Iqo87PzW5sYStGIXbu0JnkEDqyc=;
        b=ruqyyRQ1d2+EyjU4DhUZHWTocc/vXxc4Kec/6mQpFm84s213PvrbJLFTuB240ZdwJU
         Z6ZbhoZhlj0oC7VkD7UfDQ0Vz3Jz6VnUkmY8ULF4AAJmVy2Vh798MnTs8ZhcsV47NfeS
         cjYNgz7Lj4pZmcazhCxWsgpGNJ2V98GHyKjzCO8G8HBAlGF+waRig7x9f04CtHtSi5R/
         bSUgE3qYboRA6sc0NJkJy8caelWuUxVaEx+1KVWean2mTDvXU8rQO/fbgq1YhR/C9SV1
         gnM8+pYBW1vyXVQaq/Yl/MW/RP0I3GJWbqK+Fo5mkkEmPiGiXVfMXHvN6a6HI8NSSq2F
         D24g==
X-Forwarded-Encrypted: i=1; AL+hErEpPGOUjafq3VxYUax1B1QnUzSYRf7Zye8J2c9EuepPGWDZ0junVZ9FwPUZTwMLdxYrgumt4HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfQX+yS8hRG8Qa4eoPdobY4DcrYRHgBbElrHVRIjofixM2A64z
	15yfcFcICy1hFPkZrjYzpK41AxUkdqmculW70GTGxG1xf/DC5SJyR5sWvRXUB7R6vhwYW0SW8mb
	uOoQrpUEi1wBaBzV4xfVvHA01yjRxuxk=
X-Gm-Gg: AZFdTZeKFNvbjGcnZrAiGjx8mRveg6f9aSPO3fbzdqP0I7HI8toINZGuj31jnc2iHC4
	iXfINGf3jW/uezfVbDWQlbaJ3dV3r2YDGdvxtigQh7SiBRY6UQGtqhjerzeZ1740ujGHL5+I1+S
	HntKuklVvp0sTohfX3YG8jE6eap8kJ+AXcgLMkLf6xr1k3I2lhFHx7x7o/xsvWtJGIdhWCqdDkX
	ogy0kBCO9lqFTjM79SY3FJLGbvXkMiV0X+vfRVioCqx/+RIdTMPl/YPsZdj4pAVnpzYb97V+Sme
	eKgWiDt4+3YT59EDR8q7wjVIEePoarZzqJ6L1YYmmyv9y7iawqkivnB9q4CdRSv8uX8MeXAziXo
	QKwW4ceZ8oeSWc3oVjAg0+PAGrL67h+jPHONZamb/IJkePbqMYYojqLe20Wgfdt6QmD6F6dFW4f
	hdeDOvb2CEdLD+rKFBNjUuaBLBqT32y23Tu3nHDLQNS4t3f7hA
X-Received: by 2002:a05:6402:5109:b0:6bb:a495:426b with SMTP id
 4fb4d7f45d1cf-6bcc1642182mr5044752a12.20.1796596770103; Sun, 06 Dec 2026
 14:39:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Mon, 7 Dec 2026 01:39:53 +0300
X-Gm-Features: Aa3M54ob8SAAHCRQyymMpEWWAmCm4kTfsEX9fIBMagdunZg-jBpy7b7x8cfDeaA
Message-ID: <CAMnMt5b6TsxNqZF4qEQaj77LXd0Ra2CN19V2ZJ4wj04upW4m8w@mail.gmail.com>
Subject: [PATCH 4/4] netxen_nic: convert printk, strcpy, and sprintf to modern helpers
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From 7f80b0e944138597791ff3f45a2fc3d530983dd0 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH 4/4] netxen_nic: convert printk, strcpy, and sprintf to modern
 helpers

Clean up deprecated logging, string, sysfs, and DMA mask helpers:
- Replace raw printk() calls with dev_*(), netdev_*(), and pr_info().
- Replace strcpy() with strscpy().
- Replace sprintf() in sysfs show callbacks with sysfs_emit().
- Use dma_set_mask_and_coherent() when mask and cmask are equal in
  nx_set_dma_mask().

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  5 +-
 .../ethernet/qlogic/netxen/netxen_nic_ctx.c   | 25 +++----
 .../qlogic/netxen/netxen_nic_ethtool.c        | 17 +++--
 .../ethernet/qlogic/netxen/netxen_nic_hw.c    | 28 ++++----
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 26 +++----
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 70 ++++++++-----------
 6 files changed, 79 insertions(+), 92 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 839c2ce1eab9..25704d110343 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1839,14 +1839,15 @@ static inline int
netxen_nic_get_brd_name_by_type(u32 type, char *name)
  int i, found = 0;
  for (i = 0; i < NUM_SUPPORTED_BOARDS; ++i) {
  if (netxen_boards[i].brdtype == type) {
- strcpy(name, netxen_boards[i].short_name);
+ strscpy(name, netxen_boards[i].short_name,
+ NETXEN_MAX_SHORT_NAME);
  found = 1;
  break;
  }
  }

  if (!found) {
- strcpy(name, "Unknown");
+ strscpy(name, "Unknown", NETXEN_MAX_SHORT_NAME);
  return -EINVAL;
  }

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_ctx.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_ctx.c
index 79d6a819bf90..86a14b3e6a2d 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_ctx.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_ctx.c
@@ -55,15 +55,14 @@ netxen_issue_cmd(struct netxen_adapter *adapter,
struct netxen_cmd_args *cmd)
  rsp = netxen_poll_rsp(adapter);

  if (rsp == NX_CDRP_RSP_TIMEOUT) {
- printk(KERN_ERR "%s: card response timeout.\n",
- netxen_nic_driver_name);
+ dev_err(&adapter->pdev->dev, "card response timeout\n");

  rcode = NX_RCODE_TIMEOUT;
  } else if (rsp == NX_CDRP_RSP_FAIL) {
  rcode = NXRD32(adapter, NX_ARG1_CRB_OFFSET);

- printk(KERN_ERR "%s: failed card response code:0x%x\n",
- netxen_nic_driver_name, rcode);
+ dev_err(&adapter->pdev->dev,
+ "failed card response code: 0x%x\n", rcode);
  } else if (rsp == NX_CDRP_RSP_OK) {
  cmd->rsp.cmd = NX_RCODE_SUCCESS;
  if (cmd->rsp.arg2)
@@ -351,8 +350,8 @@ nx_fw_cmd_create_rx_ctx(struct netxen_adapter *adapter)
  cmd.req.cmd = NX_CDRP_CMD_CREATE_RX_CTX;
  err = netxen_issue_cmd(adapter, &cmd);
  if (err) {
- printk(KERN_WARNING
- "Failed to create rx ctx in firmware%d\n", err);
+ dev_warn(&adapter->pdev->dev,
+ "failed to create rx ctx in firmware: %d\n", err);
  goto out_free_rsp;
  }

@@ -408,9 +407,8 @@ nx_fw_cmd_destroy_rx_ctx(struct netxen_adapter *adapter)
  cmd.req.cmd = NX_CDRP_CMD_DESTROY_RX_CTX;

  if (netxen_issue_cmd(adapter, &cmd)) {
- printk(KERN_WARNING
- "%s: Failed to destroy rx ctx in firmware\n",
- netxen_nic_driver_name);
+ dev_warn(&adapter->pdev->dev,
+ "failed to destroy rx ctx in firmware\n");
  }
 }

@@ -488,8 +486,8 @@ nx_fw_cmd_create_tx_ctx(struct netxen_adapter *adapter)
  adapter->tx_context_id =
  le16_to_cpu(prsp->context_id);
  } else {
- printk(KERN_WARNING
- "Failed to create tx ctx in firmware%d\n", err);
+ dev_warn(&adapter->pdev->dev,
+ "failed to create tx ctx in firmware: %d\n", err);
  err = -EIO;
  }

@@ -513,9 +511,8 @@ nx_fw_cmd_destroy_tx_ctx(struct netxen_adapter *adapter)
  cmd.req.arg3 = 0;
  cmd.req.cmd = NX_CDRP_CMD_DESTROY_TX_CTX;
  if (netxen_issue_cmd(adapter, &cmd)) {
- printk(KERN_WARNING
- "%s: Failed to destroy tx ctx in firmware\n",
- netxen_nic_driver_name);
+ dev_warn(&adapter->pdev->dev,
+ "failed to destroy tx ctx in firmware\n");
  }
 }

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_ethtool.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_ethtool.c
index e7d8999049e1..f2bc0b304ada 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_ethtool.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_ethtool.c
@@ -207,8 +207,8 @@ netxen_nic_get_link_ksettings(struct net_device *dev,
  }
  break;
  default:
- printk(KERN_ERR "netxen-nic: Unsupported board model %d\n",
- adapter->ahw.board_type);
+ netdev_err(dev, "unsupported board model %d\n",
+   adapter->ahw.board_type);
  return -EIO;
  }

@@ -423,8 +423,8 @@ netxen_validate_ringparam(u32 val, u32 min, u32
max, char *r_name)
  num_desc = roundup_pow_of_two(num_desc);

  if (val != num_desc) {
- printk(KERN_INFO "%s: setting %s ring size %d instead of %d\n",
-       netxen_nic_driver_name, r_name, num_desc, val);
+ pr_info("%s: setting %s ring size %u instead of %u\n",
+ netxen_nic_driver_name, r_name, num_desc, val);
  }

  return num_desc;
@@ -514,8 +514,8 @@ netxen_nic_get_pauseparam(struct net_device *dev,
  else
  pause->tx_pause = !(netxen_xg_get_xg1_mask(val));
  } else {
- printk(KERN_ERR"%s: Unknown board type: %x\n",
- netxen_nic_driver_name, adapter->ahw.port_type);
+ dev_err(&adapter->pdev->dev, "unknown board type: %x\n",
+ adapter->ahw.port_type);
  }
 }

@@ -592,9 +592,8 @@ netxen_nic_set_pauseparam(struct net_device *dev,
  }
  NXWR32(adapter, NETXEN_NIU_XG_PAUSE_CTL, val);
  } else {
- printk(KERN_ERR "%s: Unknown board type: %x\n",
- netxen_nic_driver_name,
- adapter->ahw.port_type);
+ dev_err(&adapter->pdev->dev, "unknown board type: %x\n",
+ adapter->ahw.port_type);
  }
  return 0;
 }
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_hw.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_hw.c
index e96a268067f2..088d280573eb 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_hw.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_hw.c
@@ -758,8 +758,8 @@ int netxen_config_intr_coalesce(struct
netxen_adapter *adapter)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "ERROR. Could not send "
- "interrupt coalescing parameters\n");
+ dev_err(&adapter->pdev->dev,
+ "could not send interrupt coalescing parameters\n");
  }

  return rv;
@@ -785,8 +785,8 @@ int netxen_config_hw_lro(struct netxen_adapter
*adapter, int enable)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "ERROR. Could not send "
- "configure hw lro request\n");
+ dev_err(&adapter->pdev->dev,
+ "could not send configure hw lro request\n");
  }

  return rv;
@@ -813,8 +813,8 @@ int netxen_config_bridged_mode(struct
netxen_adapter *adapter, int enable)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "ERROR. Could not send "
- "configure bridge mode request\n");
+ dev_err(&adapter->pdev->dev,
+ "could not send configure bridge mode request\n");
  }

  adapter->flags ^= NETXEN_NIC_BRIDGE_ENABLED;
@@ -865,8 +865,7 @@ int netxen_config_rss(struct netxen_adapter
*adapter, int enable)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "%s: could not configure RSS\n",
- adapter->netdev->name);
+ netdev_err(adapter->netdev, "could not configure RSS\n");
  }

  return rv;
@@ -889,9 +888,9 @@ int netxen_config_ipaddr(struct netxen_adapter
*adapter, __be32 ip, int cmd)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "%s: could not notify %s IP 0x%x request\n",
- adapter->netdev->name,
- (cmd == NX_IP_UP) ? "Add" : "Remove", ip);
+ netdev_err(adapter->netdev,
+   "could not notify %s IP 0x%x request\n",
+   (cmd == NX_IP_UP) ? "Add" : "Remove", ip);
  }
  return rv;
 }
@@ -911,8 +910,8 @@ int netxen_linkevent_request(struct netxen_adapter
*adapter, int enable)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "%s: could not configure link notification\n",
- adapter->netdev->name);
+ netdev_err(adapter->netdev,
+   "could not configure link notification\n");
  }

  return rv;
@@ -938,8 +937,7 @@ int netxen_send_lro_cleanup(struct netxen_adapter *adapter)

  rv = netxen_send_cmd_descs(adapter, (struct cmd_desc_type0 *)&req, 1);
  if (rv != 0) {
- printk(KERN_ERR "%s: could not cleanup lro flows\n",
- adapter->netdev->name);
+ netdev_err(adapter->netdev, "could not cleanup lro flows\n");
  }
  return rv;
 }
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 08aee0eec01a..6bb6f06bbdc2 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -359,7 +359,7 @@ static int do_rom_fast_read(struct netxen_adapter *adapter,
  NXWR32(adapter, NETXEN_ROMUSB_ROM_ABYTE_CNT, 3);
  NXWR32(adapter, NETXEN_ROMUSB_ROM_INSTR_OPCODE, 0xb);
  if (netxen_wait_rom_done(adapter)) {
- printk("Error waiting for rom done\n");
+ dev_err(&adapter->pdev->dev, "error waiting for rom done\n");
  return -EIO;
  }
  /* reset abyte_cnt and dummy_byte_cnt */
@@ -438,8 +438,8 @@ int netxen_pinit_from_rom(struct netxen_adapter *adapter)
  if (netxen_rom_fast_read(adapter, 0, &n) != 0 ||
  (n != 0xcafecafe) ||
  netxen_rom_fast_read(adapter, 4, &n) != 0) {
- printk(KERN_ERR "%s: ERROR Reading crb_init area: "
- "n: %08x\n", netxen_nic_driver_name, n);
+ dev_err(&adapter->pdev->dev,
+ "error reading crb_init area: n: %08x\n", n);
  return -EIO;
  }
  offset = n & 0xffffU;
@@ -447,8 +447,8 @@ int netxen_pinit_from_rom(struct netxen_adapter *adapter)
  } else {
  if (netxen_rom_fast_read(adapter, 0, &n) != 0 ||
  !(n & 0x80000000)) {
- printk(KERN_ERR "%s: ERROR Reading crb_init area: "
- "n: %08x\n", netxen_nic_driver_name, n);
+ dev_err(&adapter->pdev->dev,
+ "error reading crb_init area: n: %08x\n", n);
  return -EIO;
  }
  offset = 1;
@@ -456,8 +456,8 @@ int netxen_pinit_from_rom(struct netxen_adapter *adapter)
  }

  if (n >= 1024) {
- printk(KERN_ERR "%s:n=0x%x Error! NetXen card flash not"
-       " initialized.\n", __func__, n);
+ dev_err(&adapter->pdev->dev,
+ "n=0x%x error: NetXen card flash not initialized\n", n);
  return -EIO;
  }

@@ -481,8 +481,9 @@ int netxen_pinit_from_rom(struct netxen_adapter *adapter)

  off = netxen_decode_crb_addr(buf[i].addr);
  if (off == NETXEN_ADDR_ERROR) {
- printk(KERN_ERR"CRB init value out of range %x\n",
- buf[i].addr);
+ dev_err(&adapter->pdev->dev,
+ "CRB init value out of range %x\n",
+ buf[i].addr);
  continue;
  }
  off += NETXEN_PCI_CRBSPACE;
@@ -1410,11 +1411,10 @@ netxen_handle_linkevent(struct netxen_adapter
*adapter, nx_fw_msg_t *msg)

  module = (msg->body[2] >> 8) & 0xff;
  if (module == LINKEVENT_MODULE_TWINAX_UNSUPPORTED_CABLE) {
- printk(KERN_INFO "%s: unsupported cable: OUI 0x%x, length %d\n",
- netdev->name, cable_OUI, cable_len);
+ netdev_info(netdev, "unsupported cable: OUI 0x%x, length %d\n",
+    cable_OUI, cable_len);
  } else if (module == LINKEVENT_MODULE_TWINAX_UNSUPPORTED_CABLELEN) {
- printk(KERN_INFO "%s: unsupported cable length %d\n",
- netdev->name, cable_len);
+ netdev_info(netdev, "unsupported cable length %d\n", cable_len);
  }

  /* update link parameters */
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 9293874b8251..09b57043561f 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -241,8 +241,13 @@ static int nx_set_dma_mask(struct netxen_adapter *adapter)
  cmask = mask;
  }

- if (dma_set_mask(&pdev->dev, mask) == 0 &&
-    dma_set_coherent_mask(&pdev->dev, cmask) == 0) {
+ if (mask == cmask) {
+ if (!dma_set_mask_and_coherent(&pdev->dev, mask)) {
+ adapter->pci_using_dac = 1;
+ return 0;
+ }
+ } else if (dma_set_mask(&pdev->dev, mask) == 0 &&
+   dma_set_coherent_mask(&pdev->dev, cmask) == 0) {
  adapter->pci_using_dac = 1;
  return 0;
  }
@@ -786,16 +791,14 @@ netxen_setup_pci_map(struct netxen_adapter *adapter)
  db_len = pci_resource_len(pdev, 4);

  if (db_len == 0) {
- printk(KERN_ERR "%s: doorbell is disabled\n",
- netxen_nic_driver_name);
+ dev_err(&pdev->dev, "doorbell is disabled\n");
  err = -EIO;
  goto err_out;
  }

  db_ptr = ioremap(db_base, NETXEN_DB_MAPSIZE_BYTES);
  if (!db_ptr) {
- printk(KERN_ERR "%s: Failed to allocate doorbell map.",
- netxen_nic_driver_name);
+ dev_err(&pdev->dev, "failed to allocate doorbell map\n");
  err = -EIO;
  goto err_out;
  }
@@ -857,7 +860,7 @@ netxen_check_options(struct netxen_adapter *adapter)
  if (adapter->portnum == 0) {
  if (netxen_nic_get_brd_name_by_type(adapter->ahw.board_type,
     brd_name))
- strcpy(serial_num, "Unknown");
+ strscpy(serial_num, "Unknown", sizeof(serial_num));

  pr_info("%s: %s Board S/N %s  Chip rev 0x%x\n",
  module_name(THIS_MODULE),
@@ -1100,8 +1103,8 @@ __netxen_nic_up(struct netxen_adapter *adapter,
struct net_device *netdev)

  err = adapter->init_port(adapter, adapter->physical_port);
  if (err) {
- printk(KERN_ERR "%s: Failed to initialize port %d\n",
- netxen_nic_driver_name, adapter->portnum);
+ netdev_err(netdev, "failed to initialize port %d\n",
+   adapter->portnum);
  return err;
  }
  if (NX_IS_REVISION_P2(adapter->ahw.revision_id))
@@ -1219,15 +1222,13 @@ netxen_nic_attach(struct netxen_adapter *adapter)

  err = netxen_alloc_sw_resources(adapter);
  if (err) {
- printk(KERN_ERR "%s: Error in setting sw resources\n",
- netdev->name);
+ netdev_err(netdev, "error in setting sw resources\n");
  return err;
  }

  err = netxen_alloc_hw_resources(adapter);
  if (err) {
- printk(KERN_ERR "%s: Error in setting hw resources\n",
- netdev->name);
+ netdev_err(netdev, "error in setting hw resources\n");
  goto err_out_free_sw;
  }

@@ -2147,26 +2148,19 @@ static int netxen_nic_check_temp(struct
netxen_adapter *adapter)
  temp_val = nx_get_temp_val(temp);

  if (temp_state == NX_TEMP_PANIC) {
- printk(KERN_ALERT
-       "%s: Device temperature %d degrees C exceeds"
-       " maximum allowed. Hardware has been shut down.\n",
-       netdev->name, temp_val);
+ netdev_alert(netdev,
+     "device temperature %d degrees C exceeds maximum allowed.
Hardware has been shut down\n",
+     temp_val);
  rv = 1;
  } else if (temp_state == NX_TEMP_WARN) {
- if (adapter->temp == NX_TEMP_NORMAL) {
- printk(KERN_ALERT
-       "%s: Device temperature %d degrees C "
-       "exceeds operating range."
-       " Immediate action needed.\n",
-       netdev->name, temp_val);
- }
- } else {
- if (adapter->temp == NX_TEMP_WARN) {
- printk(KERN_INFO
-       "%s: Device temperature is now %d degrees C"
-       " in normal range.\n", netdev->name,
-       temp_val);
- }
+ if (adapter->temp == NX_TEMP_NORMAL)
+ netdev_alert(netdev,
+     "device temperature %d degrees C exceeds operating range.
Immediate action needed\n",
+     temp_val);
+ } else if (adapter->temp == NX_TEMP_WARN) {
+ netdev_info(netdev,
+    "device temperature is now %d degrees C in normal range\n",
+    temp_val);
  }
  adapter->temp = temp_state;
  return rv;
@@ -2177,8 +2171,7 @@ void netxen_advert_link_change(struct
netxen_adapter *adapter, int linkup)
  struct net_device *netdev = adapter->netdev;

  if (adapter->ahw.linkup && !linkup) {
- printk(KERN_INFO "%s: %s NIC Link is down\n",
-       netxen_nic_driver_name, netdev->name);
+ netdev_info(netdev, "NIC link is down\n");
  adapter->ahw.linkup = 0;
  if (netif_running(netdev)) {
  netif_carrier_off(netdev);
@@ -2186,8 +2179,7 @@ void netxen_advert_link_change(struct
netxen_adapter *adapter, int linkup)
  }
  adapter->link_changed = !adapter->has_link_events;
  } else if (!adapter->ahw.linkup && linkup) {
- printk(KERN_INFO "%s: %s NIC Link is up\n",
-       netxen_nic_driver_name, netdev->name);
+ netdev_info(netdev, "NIC link is up\n");
  adapter->ahw.linkup = 1;
  if (netif_running(netdev)) {
  netif_carrier_on(netdev);
@@ -2776,7 +2768,7 @@ netxen_show_bridged_mode(struct device *dev,
  if (adapter->capabilities & NX_FW_CAPABILITY_BDG)
  bridged_mode = !!(adapter->flags & NETXEN_NIC_BRIDGE_ENABLED);

- return sprintf(buf, "%d\n", bridged_mode);
+ return sysfs_emit(buf, "%d\n", bridged_mode);
 }

 static const struct device_attribute dev_attr_bridged_mode = {
@@ -2807,8 +2799,8 @@ netxen_show_diag_mode(struct device *dev,
 {
  struct netxen_adapter *adapter = dev_get_drvdata(dev);

- return sprintf(buf, "%d\n",
- !!(adapter->flags & NETXEN_NIC_DIAG_ENABLED));
+ return sysfs_emit(buf, "%d\n",
+  !!(adapter->flags & NETXEN_NIC_DIAG_ENABLED));
 }

 static const struct device_attribute dev_attr_diag_mode = {
@@ -3462,7 +3454,7 @@ static int __init netxen_init_module(void)
 {
  int ret;

- printk(KERN_INFO "%s\n", netxen_nic_driver_string);
+ pr_info("%s\n", netxen_nic_driver_string);

 #ifdef CONFIG_INET
  register_netdevice_notifier(&netxen_netdev_cb);
-- 
2.55.0
