Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962669;
	b=dAGjocQRo2gw8GK1jDoQiytUWH1ppZ66eMTYsQ9puACY7h7SF6dJtRvmYvmpN6wekND9
	 uhOZoNKPUWYUfTGcBQx9APQTlZ2SqVTQ91IP9diLPzJU+Q4Fzm2CWExSFGZWZ0C2pa/da
	 G4BQdweEEWV6batqc1fr15+u5Y1iMn6vdfqvdL01vUdl8S7NOmxHaHTkFSeygdWTytRfK
	 CXZOk/oh1ld8LFlUVEUuZW+XpDwPZMM7XzcKRW3N1ddEM3HBEKI6ldDKuD9PmA0+TDlTt
	 Ed7k3tnpFKOazl242H2mepDg/wjhFGyhI/u2FEVjefqykDpYff7JzylMYkmnWzSoqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
	b=cehB+uq5xLYguMZp8p/Qv69of0maxgaztT2V//I9zwhldUwVFt2/Jh7H7NJDyw5RmlNr
	 WxTFKaZjirIMRozl0X5f6E6gIlhfOMwccBVIEwyceH5KAU+aAvF/P79iBJG/dsJaS4Wl4
	 N1Gy+1l0iXY3yMMaXMjA1fm1fzyw1JGLjzgfIAojo0L1lyItVkhBadJEZLm2GAxRjLk5Q
	 sgn+R2jV3DvGTkFls75BvvoNYXUtVcCB0fQNftZ1V0Qd1q8e5nfQji4IyF2j/P13u8lbD
	 EjmoAX5LfaIKWPopMWqL6m9Sdy6TqlPW9y4c2dvqw4wtpsKQBthUI1jK0S3OpEgqsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47693606A327
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 14:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47693606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91e7af9a67fso58505976d6.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 06:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962667; x=1796567467; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=S5MQvhxifajPlTvW9Gi4l85N+SVh3uXeyxZFBIBiVVXLI51YhX1JG9CIFXzhir9U+T
         bBfMtJfv2zNwrSIvaotDMdsF9e3W+byyaex2Yab/F0TpMib5IIXTuq5BdAiBIytE2QKb
         uGqqNkiPU3Q+YKP1558iQdp6ydVgL9vOYFd+40PoVl0FtYqYtMPVimul9OX3gQIEfxpy
         hhUFYAXxP/rKereJTLqRvy6DUmuq23KCPzDHz+SVh7VkxEA9A4lEugQHWkMB1nJ8oID6
         Tl7cfh/E0phf+TcPMIDfeSnmJn2ldrmYfEyvOY7ThqSx5el3K9xR21B+ljtUQzgl1K7x
         VLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962667; x=1796567467;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=sdHnb6GMiXdRYmI3EI9CMM0KA+ddOCPgSDMkG9o6IcCH0H0ZrJUM4XV3o/bBHKDbRs
         0qJ+HSz8t+Q7Oj0vTVENAso3SlDJt2IW4D1SOlzprycAMZKtGZgGKS7K60Wh5JeF2Wl+
         AVV6BARqeCbzt9O4sjJmgVkihSzCLvwDoqmwv4zNj1b/sppjU9Lw2YMQE81KiF4nEhvk
         mIB49whoID2qPtYt8CuAe6bvi19ELeAvIqhcuZnN4cJMuvB/0Lbp/8EA2EompCYxTZPj
         MmFuMB3Z/1vBJ3uID6HzsAalD/SYqVbiYiZHqWcoYUZZx/ZJsPvgz9VImt5cl+ByDE4j
         K6yg==
X-Forwarded-Encrypted: i=1; AL+hErFPKJSGoOtM4yGfz/ZN/VIdBui51GoL2wS1Pux1Euv1i/J5e+cS/d1QXGhKnyFFkorOb9e8H5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UiNRAgUeS8lQv0InXxvXKhgBddJIdPneH2O0ZbkO31dDQXz9G
	mpEthlgQzTz1eJsOOSvwc50xSGOf8cxnedOl81TP1rKb5WdT9t8yEjwCdml0QD9X3YU=
X-Gm-Gg: AZFdTZeS5WOl1s7JOtVzHxrM9hsPC+QrKJqYeDjD53AvR6AGZokQaBlNmSNkdKHBdAg
	gio0mTbyzuXH7NTtUXsiVs9jgz+YIgnZq3YpiCHrjNfL904ZTW5vaabqa9Ymr+/+j07B+pMhaw9
	w5wtwJHRnIM61Ene4q/RgOVm7P/oVK89SHTDRSCAkvspAVUUsumnR+X0I5GigMwcBvBSp5Gc5P/
	ggDY72HBqlglTe25OOOxEMwk6g7Rip33s19uopnXRcZqPgquhouA/+I+7cemYL8DNRnS1vg4qCv
	LIsAxzZCXNGKLrUksvMYhL4IPHu+x6AZWPRV5t9VjORf3msB9/HbkIayOVWuS+qds6sIjMvITA9
	2ZpXlbHEzu0bjruw56U3WqoTSAyotuKQbYww2ABt+1fKRX1JG1rQIAAmq1W283tfO+Y+ckYsO7x
	9kgyz2xeDEfKkEmvOqi+FSNNZEm/KHPY8bO2LHJF3iFAKsdFBQVsf8iSSwnTj9uHlCnMmxM1Yap
	Qdwp/UNi6ENq670h2Zl+7XwFY9KvGGgTVek5jnUN1H3eyKhsVt6TbFYM/OtOcJXXM4l0SLcdQik
	mMmEgAtX8J/8JjtA
X-Received: by 2002:a05:6214:861f:b0:91e:7aca:9344 with SMTP id 6a1803df08f44-92134a78f39mr561458426d6.17.1795962666941;
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Received: from [192.168.56.1] (104.244.89.145.16clouds.com. [104.244.89.145])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm114520386d6.42.2026.11.29.06.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Message-ID: <6b0c372a.1800fd7e.25977e.57fb@mx.google.com>
Date: Sun, 29 Nov 2026 06:31:06 -0800 (PST)
From: zhengzongmin <zhengzongmin8@gmail.com>
To: linux-usb@vger.kernel.org, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: zhengzongmin <zhengzongmin8@gmail.com>
Date: Sun, 29 Nov 2026 18:59:36 +0800
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown

hso_net_start_xmit() stashes an outgoing skb in odev->skb_tx_buf when
hso_get_activity() returns -EAGAIN. Neither hso_net_close() nor
hso_free_net_device() frees that skb, so when the device is brought
down or disconnected before it resumes, the skb and its head buffer
are permanently leaked. syzbot hit this with an IPv6 Router
Solicitation packet allocated by ndisc_send_rs().

Free the stashed skb in both paths. dev_kfree_skb() is NULL-safe, so
no extra check is needed, and clear the pointer afterwards.

Reported-by: syzbot+bf62ca9997f43d2fa521@syzkaller.appspotmail.com
Signed-off-by: zhengzongmin <zhengzongmin8@gmail.com>
---
 drivers/net/usb/hso.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/usb/hso.c b/drivers/net/usb/hso.c
index 71caa37..2f46d51 100644
--- a/drivers/net/usb/hso.c
+++ b/drivers/net/usb/hso.c
@@ -726,6 +726,11 @@ static int hso_net_close()
 	/* no longer running */
 	clear_bit(HSO_NET_RUNNING, &odev->flags);
 
+	/* Release a packet stashed by hso_net_start_xmit() when the device
+	 * was busy. Otherwise it leaks when the device is brought down. */
+	dev_kfree_skb(odev->skb_tx_buf);
+	odev->skb_tx_buf = NULL;
+
 	hso_stop_net_device(odev->parent);
 
 	/* done */
@@ -2357,6 +2362,11 @@ static void hso_free_net_device()
 	if (hso_net->net)
 		unregister_netdev(hso_net->net);
 
+	/* A stashed skb may survive hso_net_close() if the device was never
+	 * brought up; make sure it is freed on the teardown path too. */
+	dev_kfree_skb(hso_net->skb_tx_buf);
+	hso_net->skb_tx_buf = NULL;
+
 	/* start freeing */
 	for (i = 0; i < MUX_BULK_RX_BUF_COUNT; i++) {
 		usb_free_urb(hso_net->mux_bulk_rx_urb_pool[i]);
-- 
2.55.0.windows.3
