Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685086;
	b=JZ8dKuAnvh8FR/UedHAomdUFzt9KDX8rizAfwJ0ulITxosTjmbjbE1CYWgW8e4gcHXsi
	 wYJCHagBHKKfHcAGc/G09qbn78rCXi2QWP/bWIEW/tJcLhNVlYaRVOM4w/M2EzFGwx4ka
	 rR39jWG7ij5Uwo0k6niRLPFKTjQcqKFdoW0SGOOU9YCcmfpFFP1nlE8wQ3Hu0m/QEvFF1
	 LfvKzs+Sm1fZab7Y1aANJLUVkRP80L8lp4WsY9JHIXQjSURV1mqnjVqMvt7t2M0wLQf6u
	 Q0KxLG9K31Vnugn65HB2C7vxDynZYHBG1YkwhYyVznhAA84MEhfNzc4ua13Ju7YIMkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=5U0xw2yIWzUeGRUg6YKPkYSaSK7RAZFLle7ByjIIS1w=;
	b=qNYILLrAodTnV6hzYgxfACn2vv+qOMBTEDDcr7RgX5cnK+r9IrSBNOZWUAgWEELM9xSc
	 QQ33gc2f2H7JAhoJ2W3s/yIwBVLRW2dd4P9M0H7juBxtFIfoiNu9plJf/aPVcXtwvdrtf
	 g3jO6DUulbtFWXBmXiSsj1s5PyQx7RhsMtwvu6gNxpJfPDhpMXJYmHR1G5sXKfLDWZrBl
	 22HbPBa1wLjUlCvCVxAFr6QajYEs+eBzjTwC5L+isueDe3oH9WEx/Ehxj3sA7UQ/ITNEH
	 M/rS/2HXpdkzpLBz32iER8RNMf0ORSOcNWSWxFXcSIpNxgsGY+ViHe+8YZAhPmiYdSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptjXA4Xd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032EB606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptjXA4Xd
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4573211a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685084; cv=none;
        d=google.com; s=arc-20260327;
        b=E824B8OgNVo2zcHs8jdrGWkIK9UiSDQG8EwXJgaXqogmDeIqE5Wau0KjlFO8tzrDm2
         JiZfp0xiMTerCdEpprtsOTh2Q+910lAtmqa1pKTojUZLI77VdthPNZgfUii6Ot1xR8vV
         HXgy1pbBJHIIvXWfxcRmA6/K79LWZlGi5R2UbhEY9e1vfoWi5HxNHMxETkfkcHCExxSW
         fxQ9A/faH3helYNwBIy3tAcAb57OP5jasir8IaI3KnVRKlcHBHWL+R6I9f4MdN8fs2gW
         qJviI0FznEM/7Fa75o1YFW65OjPjvkFtntXtUWwXP1mKrTrDyeF3mNFZgfiw6zPEfuom
         5E1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5U0xw2yIWzUeGRUg6YKPkYSaSK7RAZFLle7ByjIIS1w=;
        fh=4o12PRwkwY9GCwZZllgknWJl/hoZSbhM2YH97UQ59/s=;
        b=mb06DXXZxlEKe3cpN7lkXAJUGTDhI9lUOhdaq+QW6ZWdOzIYWnlD++PbKd8xapgYw9
         +o458oDWH8vWoMQLXSeo+zwQ5PLWiNRo60ruIpYdAtr2pQd+bcQqsoyjx//wE4+qrvNW
         gQiNECUfz8NGZud//srJyxJZ97w4p3KvDY5ocPwBPkP1EMlZ4+rueex+vS8fnM4HfKmU
         MeJavIPaLxeJGJBdMhF8VboJsM7YTxhBI31rvRU1i5RWXM8jmDhLi0DWkyT8W00JMPRN
         NmmpPwjEXJkBzn6O4iJrim6csS7Kyb1+1ojHkaJ1WhqbGN6UvXQpwquJPrKTVdsMYyaM
         Ddbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685084; x=1797289884; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5U0xw2yIWzUeGRUg6YKPkYSaSK7RAZFLle7ByjIIS1w=;
        b=ptjXA4Xd3dgR7U5DaHGRhdJmME8RqMhuX18TIU8krg1dqZ/7b6ABAH+hGyz266r4Oc
         RRJhNLMijCbxZwyh8XFYXLG2Ylhw43mYfh5H7zvzErbLsPYl9w4uLpUi0pHseIMeqdEW
         isMbBrtEh6QOd8cdrPS8Hd9Lex3MSGlXzR03SCWodHDmSmBaa99cWUvAzYxVpWVi+OF/
         nMsRK5A+Rs14RBxyATmBu2k5suOiUXkW1AnREmkbcMhuz1FV67xWPHJq0tsZVreDo9gA
         uCrt3AA5l8G+4Oz3TR5BtOe+a1oSmln7hs8VVjTwEjgThHFGS5U8cFWpc4Mc5o4WGTZk
         oDdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685084; x=1797289884;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5U0xw2yIWzUeGRUg6YKPkYSaSK7RAZFLle7ByjIIS1w=;
        b=yS0NZV1LourFsH8rPZZKFmgLLJ0TRpOqvLSFmuVVvTboiHG+aT2TILma4GaYnIJlhZ
         kzfLIKE4stZZowexyG8i4eZF0vYXUwmo3PECAuQGMcsnohwFvb6BGmpx+kzRyE0qRZkJ
         P9PJ39JDf1GXWedUjOii2aaiRhyTrmbEXHOmDwS7DJRRiaR410/lwutKsTqH7p5WQhkg
         URXCwErBsNZczPS7Mzc+O/iYU7dHdI3ZdnKDQtXXaqEjDJ0FqNBqVUtekKb7LKNotdm9
         hRPhrLSPM4EI+PIZ9b8zAWCCecFCHdnDWufkoKizrHLblXUvmJx0PKELwmhdD0ZYLxuj
         hG1g==
X-Forwarded-Encrypted: i=1; AL+hErEUuT8gfHhEEQ8ytcWH7vgOwUxrLMN3hqzhRUm+eb7/rGkrdj2OqUSNXcwgHBjeS7Qs4Mns3Sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUxNkGLWPok1TaqvKjgJvipTB5ZRgaROKaop8z1GCcpTg4TGPg
	ecEm01q/3KCCUpA/KMGTkWAsR+CIvMgAUu7U/b8q950V9ZU2GCZAKfkrCuBeTyRiwqAXv8CHDmV
	hm7xUQtG9/Tk7IAp5RzNoFlZ1dZR2brQ=
X-Gm-Gg: AZFdTZfsyycwr6ao6uFbVVw0Gs+/dPg7AjHwTnOEjadn8nOODzYtgGV2dHEoHuxLSwZ
	BlftbrTgE76N70kw9EJDAfgCBnrfpddxgre0Inx9EkuZz9M9eVU4/S+XL9xbMWjbHm+3v5HmtWh
	1S62TUuh3sxw2u5GJSfvWCGXwZ6InXuFsbKEfKb+TCBs04FOr5bGYX7ygMeeJMHrdaUq1bvIP0r
	Z3E6ZHwVXvbcMQ3Lwqbz6XfhLr3lRWqWRDTLkhi+kRO0kfLOHltqoEJ4qnF6sO8paXXkosdmrN/
	6+D7mS3/dZMWM/E2IJRa3TIEbxB3dkFRBIgoMCRNzI7556waXSa1BFxoNWzxlGkAqjYfk+Ho59z
	bBnzB5Ucn8k9AOJijFRoYUu8ho28K3q93w6xDKWC49spyJBWLcIhmITAKEj+qAQHIvzLYVL4vSw
	5x9Z5rc9X7HpbocmbniYAAEy1VBf5rS28lUf2EwIyMFxSCc80J
X-Received: by 2002:a05:6402:548c:b0:6bb:d06e:d2a8 with SMTP id
 4fb4d7f45d1cf-6bcc1f3bfaemr5866123a12.40.1796685084176; Mon, 07 Dec 2026
 15:11:24 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:11:46 +0300
X-Gm-Features: Aa3M54p1t_SfD37hu1vYJpAleDMwV9QTiT0yC_s8wTIdPS9fwUzre_1cNMdqVIc
Message-ID: <CAMnMt5YJJwCeDObkwJi2cc7uonqTBXsLz2mATQ7cfdpkbuF1uw@mail.gmail.com>
Subject: [PATCH v2 6/6] netxen_nic: convert printk, strcpy, and sprintf to
 modern helpers
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 0c802cb6aceceeb6d63ef3cef31b377bf7bd0019 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH v2 6/6] netxen_nic: convert printk, strcpy, and sprintf to
 modern helpers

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
index f8414c2e2db0..fee658774e90 100644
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
index 02119794329b..014cd73e70f9 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -239,8 +239,13 @@ static int nx_set_dma_mask(struct netxen_adapter *adapter)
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
@@ -784,16 +789,14 @@ netxen_setup_pci_map(struct netxen_adapter *adapter)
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
@@ -855,7 +858,7 @@ netxen_check_options(struct netxen_adapter *adapter)
  if (adapter->portnum == 0) {
  if (netxen_nic_get_brd_name_by_type(adapter->ahw.board_type,
     brd_name))
- strcpy(serial_num, "Unknown");
+ strscpy(serial_num, "Unknown", sizeof(serial_num));

  pr_info("%s: %s Board S/N %s  Chip rev 0x%x\n",
  module_name(THIS_MODULE),
@@ -1098,8 +1101,8 @@ __netxen_nic_up(struct netxen_adapter *adapter,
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
@@ -1217,15 +1220,13 @@ netxen_nic_attach(struct netxen_adapter *adapter)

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

@@ -2145,26 +2146,19 @@ static int netxen_nic_check_temp(struct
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
@@ -2175,8 +2169,7 @@ void netxen_advert_link_change(struct
netxen_adapter *adapter, int linkup)
  struct net_device *netdev = adapter->netdev;

  if (adapter->ahw.linkup && !linkup) {
- printk(KERN_INFO "%s: %s NIC Link is down\n",
-       netxen_nic_driver_name, netdev->name);
+ netdev_info(netdev, "NIC link is down\n");
  adapter->ahw.linkup = 0;
  if (netif_running(netdev)) {
  netif_carrier_off(netdev);
@@ -2184,8 +2177,7 @@ void netxen_advert_link_change(struct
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
@@ -2774,7 +2766,7 @@ netxen_show_bridged_mode(struct device *dev,
  if (adapter->capabilities & NX_FW_CAPABILITY_BDG)
  bridged_mode = !!(adapter->flags & NETXEN_NIC_BRIDGE_ENABLED);

- return sprintf(buf, "%d\n", bridged_mode);
+ return sysfs_emit(buf, "%d\n", bridged_mode);
 }

 static const struct device_attribute dev_attr_bridged_mode = {
@@ -2805,8 +2797,8 @@ netxen_show_diag_mode(struct device *dev,
 {
  struct netxen_adapter *adapter = dev_get_drvdata(dev);

- return sprintf(buf, "%d\n",
- !!(adapter->flags & NETXEN_NIC_DIAG_ENABLED));
+ return sysfs_emit(buf, "%d\n",
+  !!(adapter->flags & NETXEN_NIC_DIAG_ENABLED));
 }

 static const struct device_attribute dev_attr_diag_mode = {
@@ -3460,7 +3452,7 @@ static int __init netxen_init_module(void)
 {
  int ret;

- printk(KERN_INFO "%s\n", netxen_nic_driver_string);
+ pr_info("%s\n", netxen_nic_driver_string);

 #ifdef CONFIG_INET
  register_netdevice_notifier(&netxen_netdev_cb);
-- 
2.55.0
