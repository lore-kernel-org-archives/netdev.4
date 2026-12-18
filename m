Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609023;
	b=tXUbbaapE370z/ddwyPnnxMD+Prg2WNOxgy3U4iO40P6IOl+4zh/gieQfJA1auFHfQG2
	 toPxFbH5RIq2PT+oQCMl3ZGrTN0x7N3ODdpEiW6JxRM0snwtSt0Smyg/G/z/yJEfTRY+6
	 rzl2026IM+0xkOWG+7D8G1u+uAUnHguXluQxGbZwNyKGuCqbNSUvVTgdHpdH9YaLRoUYg
	 rpLpbPLHeq44ew+36rE+dXbsL75VCFLKUrSJZI8/A35HSp/EICMLURq+U0bSrMwAQKPLz
	 4o8AM2gJeNHezq/+5+bHQdODwgt3bPbKr/VqxBZOMjl7Qwh7VxxzXXMmH2CBnfoh63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
	b=ghTza4GQx0zmpQK0dKQh2c/0Gi3o7HnMOe07cLfj0AQeghL5dd1ggtRJ8JNj6GHd/Czh
	 xSjuw87LXE+DCcw5jG3vOVWV9MOXqwDclIohWClVxPkPVWmflmhTdWcPROCwUtBDkN/Qe
	 9nfHBvpv42enD4rgQ0SsXE3Qne4n1J9HAJ1X/DQD8JlXIw//Y7VnMXCmnu4mhe8jx9UEt
	 pfG84+ZqvEK9ARkXkkhj5JmqfAaWm1MlSis0Bve4Natyw+tYyVf57ZyM26nWg4nAgb/4f
	 3z72nnJ9NdL8QeEUq85xE8cWAJsipcb3EutzceroR4CHmYJT06vieASE28fjEhD+/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE04606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE04606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56bf0629c1so136295666b.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609021; x=1798213821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=o4fJUJGXX7wGpr/ZJB55PrKvsJbiyyDubMm1aT0wN5ZC7BbWwJHo9QHm6XM8hraPNJ
         rqvlhfQUWBk1uEGgN4xoRrmabAzwTY5zqhVNmiEVZGdproZ5nl21Tv+v01EbAlFTPcM6
         6iQBx5O0RNuAm/1L4Yeb3xXgdJrWjQNN5FuvlSwAcJOCWkkJrRtOrv/r2D6unXAmQee+
         xyuh1B2vgs6zbbcc8T/ZCabzMdijRZbpNA59tUQGwRJGgQ6QTiSgn5Zi7W1rvf8yYOtn
         v3k5SB/gP4MKd/IbrSESHJLMD+PpyVtddQxd1l3U8AD43OliCktohLl7TrxOgFmAvrQF
         w7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609021; x=1798213821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=S1QPIIqwZV9lc9YwmwkB5dON/nelx2ppi1hhH6fbRgs4BJbV2lqqqk5xhlpIvlDdNp
         x7OikEi0IMA4sOOPKnKUtKCMT63gC/C7XeGmyfQ941D16H+rstbj4fmVZhh/FdK+veE4
         fXD5JxjXxkxcBKOas8ybjRaOX33ZdH/jfiU2mjzDftnaTlXgRMhHvCjuu62ZFS2VrmJp
         MHScKD3UJCBeQZ5byZJlR7iQDL+FxeFBfO7yeR2guZTHPxRWwdizGbPklutBlLWMlL13
         mu/6qTYkuxkFM7YQ3WX4r2Imyg1ZIjcfkPIlQEt8jgYUULGTLhP2taB+ljoBpaN4R4Jk
         wGZA==
X-Gm-Message-State: AB4q+uHcNNk5Xcr044ihCR64cPcO8EvP6yRBkVmFPI2dgGvgHfh95P80
	VDMRrKBBRz3aEy48FYBLPyqZWIB0vJ7vQ6BbpadEcY6jLiQK85e4hIdCuDzGP6Q99FCg0XxcMKC
	0rRiZ+Os0
X-Gm-Gg: AZFdTZdXdicuICmsoK1DoL8OgkIsEgOKCSOi/9QxhkZRxylWivT6hEIVNsghj4mP0Sn
	PVG79MAHrt8SSdlVC+rEv/6uRpNHmJmAvgIuO8J8acFahiRHabx5otdikqvwXrFg6L9+GXdArP/
	XeuWu290ARl61NCUkB+aH6PouMIaXbC3cBAncYn2yofw7pFVc81sIqV1gF3suYh7zmS7RRr8XB0
	fvG3thJfFFkhcOR3DG0S4ik6/GldDebcP4OKgNWoQviIwO5gVosdb/thN6XQZ3vUg+4oDd0Jtvy
	eRXbXSsQQuj+xABlT+h8Bo/dHh7LbLIMHkqUAe9yBwFQjbTTjJykEtIBu1Vf4pcrhsjKbQmZ7ak
	GobJr1GEY/1BAeogF3qnrKNaGQ9eCnt/vZa5P/ghc7Dl+k/Ih5Xd3+ps4HCRvn8yVVVbr2xGSNu
	tTPvwxEqemJl/OU1MwwON1IXdxRMxy1pCRRk0WtwEe9A5vUR8B4iH3hcqrS5LDAvG2/sMzfa9Qu
	lUaD72qHcgt4ST1wiXMu+4L/qR4cHCveRti7pYkuI0jeSf46lNX90t1b1tglsoOnSKNysBLG9J0
	E9GDtofEtm0X2PXUwL1nzw1jbtJLJDmAdSgY9qdTvwCFX1S9TgwJaD5QPTJss70+k0HxfgZ/8nb
	sHvYnPIHDL6uODp5+CLd2lC+3AyJ6GdA4EYft2Tg7QC6tgLgFWuYhQ712gMj7KLyCeQCfA8/mFI
	qRWjdFC27dr++IxWwdl1SOGXdMycUZQYycIPLiV2sB8n5CdlILPCv7LlnTqMlpgGshdMDFWf2zZ
	DcblXmUwjoZKlHWHMZFUyrFoj+IYcSVddq7CG9N2P777Yb044LZIYrY+tQg7MtnemE6elrBKtWD
	Rcbv36M+mmVVXoAgsYPuLi/7fhTzGVzFD+GHTUZsYPCNTq4g3YXaYtq8
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr24233966b.26.1797609021125;
        Fri, 18 Dec 2026 07:50:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Fri, 18 Dec 2026 16:50:17 +0100
Message-ID: <20261218155018.993217-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218155018.993217-1-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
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

rndis_filter_device_add() adds a NAPI for every channel it asks the host
for and fills the RSS indirection table for that count. The count is
lowered afterwards in three places, and none of them deletes the NAPIs
above the new count:

- rndis_set_subchannel() takes the number of sub channels the host
  granted, which can be lower than the number requested;
- netvsc_detach() sets it to 1 when it cancels a pending subchan_work;
- the fallback in netvsc_attach() sets it to 1.

netvsc_device_remove() deletes only num_chn NAPIs, so the others stay on
the napi_list of the net_device after the netvsc_device that holds them
is freed. The next netif_napi_add() for the device walks that list.

When the host grants fewer sub channels, the indirection table also keeps
entries for queues that do not exist, and rndis_set_subchannel() sends it
to the host.

Add netvsc_drop_channels(), which lowers num_chn and deletes the NAPIs
above the new count, and use it wherever num_chn is lowered, so that
num_chn is the number of NAPIs added on every path. Fill the indirection
table in rndis_set_subchannel() once the count is final; until then it
is all zeros, which points every entry at the primary channel.

Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Sashiko on v1: NAPIs above the granted count never deleted).

 drivers/net/hyperv/hyperv_net.h   |  1 +
 drivers/net/hyperv/netvsc.c       | 26 +++++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   |  4 ++--
 drivers/net/hyperv/rndis_filter.c | 19 ++++++++++---------
 4 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..c6033c4a8fb64 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -226,6 +226,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 					const struct netvsc_device_info *info);
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16c91e..a9d7afce4a753 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+/**
+ * netvsc_drop_channels - lower the channel count of a netvsc device
+ * @nvdev: the netvsc device
+ * @num_chn: the new channel count, at most @nvdev->num_chn
+ *
+ * rndis_filter_device_add() added a NAPI for every channel it asked the host
+ * for, and netvsc_device_remove() deletes only num_chn of them, so delete the
+ * NAPIs of the channels dropped here. They must not be enabled.
+ */
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
+{
+	u32 i;
+
+	for (i = num_chn; i < nvdev->num_chn; i++)
+		netif_napi_del(&nvdev->chan_table[i].napi);
+
+	nvdev->num_chn = num_chn;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +121,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -117,11 +136,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
-
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd73f1..beaa67c0c9194 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -985,7 +985,7 @@ static int netvsc_detach(struct net_device *ndev,
 
 	/* Don't try continuing to try and setup sub channels */
 	if (cancel_work_sync(&nvdev->subchan_work))
-		nvdev->num_chn = 1;
+		netvsc_drop_channels(nvdev, 1);
 
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
@@ -1034,8 +1034,8 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..b42eaf44188c8 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1290,6 +1290,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	u32 num_subchn;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1318,12 +1319,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	}
 
 	/* Check that number of allocated sub channel is within the expected range */
-	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
+	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	if (num_subchn > nvdev->num_chn - 1) {
 		netdev_err(ndev, "invalid number of allocated sub channel\n");
 		return -EINVAL;
 	}
-	nvdev->num_chn = 1 +
-		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	netvsc_drop_channels(nvdev, 1 + num_subchn);
 
 	/* wait for all sub channels to open */
 	wait_event(nvdev->subchan_open,
@@ -1332,6 +1333,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
+	if (!netif_is_rxfh_configured(ndev)) {
+		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
+			ndev_ctx->rx_table[i] =
+				ethtool_rxfh_indir_default(i, nvdev->num_chn);
+	}
+
 	/* ignore failures from setting rss parameters, still have channels */
 	if (dev_info)
 		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
@@ -1570,12 +1577,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* We will use the given number of channels if available. */
 	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
 
-	if (!netif_is_rxfh_configured(net)) {
-		for (i = 0; i < ndc->rx_table_sz; i++)
-			ndc->rx_table[i] = ethtool_rxfh_indir_default(
-						i, net_device->num_chn);
-	}
-
 	atomic_set(&net_device->open_chn, 1);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
-- 
2.53.0

