Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795873112;
	b=SchhYPDEkbzUBaQQxy+62rjWh8VLIPpXIW2gdjZOT8yDaOsOSKe+GDWOCzcx9PF4Xj3X
	 KC/mO/NULs8v/wKMvWayzRiqI/JCxtjGj2RsDb0YEGorDHYbcBIfkauRQ/BvuTN2UKrDz
	 3PUhoyxMABKz6+eELGmoCJizaJsnWkQ0TDrLxaa2WvgPZtRuX1xV87/zPj8h1k0uRlkow
	 wOhw6w9ukvAJpR+fENMeYY+rwY0B4tdoIfVI7qw3rsyZHZ+ySMidtiuPfyfZZy5EKrLML
	 ogIkbvC4lBfPRSSXpEo/nLv47gLm86Q6FY6oyfR98Ml04MhqkQ5YKoaK8qmLyUCKzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795873112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VTacDzAA1ESFTjHp52qh+p5lhJ/YIsbYiH3IBIWoBxM=;
	b=47MnczzdDejePTRjmBXci9kmo1N36JvVa0Gz9abJDvYwremE9Ltdo7MjbU31W8T+Q3m3
	 KDhxoX7ktBbZQgB7D6IbGo4WlLmu3O3Kl3jBzSjM3yHaaMtMxW05mIkEzbBsYH6ZyRJyB
	 ozYYvKIOcPvZPRvINoHeXmORhB9Vv3elXlqnjJFb/0SWZEmNCGODR/sJGLXwQSMgOA8L3
	 b7RBIxVYPfaYe3Q+8Sg+4KqbfsBMX/Ytt5LPo9XdaaXTzkZ/069qJRbJZaS8U5VPfyaCo
	 ckX3+ZgrY1QX9IFoc/8T+YnPlyTpcwpa3ueQtx7Vwj0Fa2lYW7DLQJLF2epFGfZxApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjfgeuEL;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1699606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1699606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjfgeuEL
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so84648325e9.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795873110; x=1796477910; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VTacDzAA1ESFTjHp52qh+p5lhJ/YIsbYiH3IBIWoBxM=;
        b=fjfgeuELEZMeBDrsrIQzELostqzTXAegTAWekuSYvYMBLf9i+mo09XPI0IqSPzxkmM
         O//X6YH2UuFf58xgWQZsCJ82YjRSrZZzhuSHyhZRpd/YwEpVN9rlhqYhYFMRVk9EpR8D
         UCHdfM9QRBt1aY0eybCUu/BnPkJ75+/i+F/jtaXHECfKxpPVE6KwGlgqZL3OE8kbFcvD
         jzfdf4CU/GYkwyIwE8ALIFqipKBJyqndYJEboXlBqNIlRbaSc8WgXGmUY2nRmHWfFAQs
         5invxAv91Xsu2WUtjAW+towu+NTWWkn5/8z/uQeoOf9qsjkNAM/iG0p7JBu3tf23JsI0
         K5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795873110; x=1796477910;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTacDzAA1ESFTjHp52qh+p5lhJ/YIsbYiH3IBIWoBxM=;
        b=Xv9mWU3w7rZlQDBa35Fl/v3VnGzxBnZ8cuD/090IhbqTcqhvIn5eyzfe5hyIjYcVxI
         ZrA/hHofE0c0qG0O2bEsGkON/FG+ZDFlWhpTC6F+wjTI6WM/eGi8RftoWplUiwv4qjmM
         p/AdlSNv2ZotxVUhI99HsPwFDkxaqkhkgQa79c1EYqI/JW20+7ys4iIxvydhsFAxl2RL
         dT4/F8EPVcOCzL+99XIj7hjRcVfbVgpgmfR4KAr8I9F8IKrqv/3EyAX6CcerNBTk/iWq
         AtVxFfZ3mt5eOzfY2P9iSlojdgMrj/mgyN+0X/4MMqAnj6unyZ1hLfh6gynzqwe7BMFN
         dxWg==
X-Forwarded-Encrypted: i=1; AL+hErGB+0I6We0tNPDXr8h+VdoKufNs8WSbpWFJ3wwt6uNAVeMx+SLyKXPvCJNWRerDYY1pMqXEsfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NIaHbdMGRme2dLnBHnHpZgU5SmV0v8cZr3IhVdAqvSDIR9U0z
	yWcMN1paaJ4Fas/zxbE30WU/DbaNICQQX8DHA74cRqmaAarlxnHjxp75
X-Gm-Gg: AZFdTZcTVGF+5oC2Ofzssf8pDwEatXnZydDnkLBYXlXQrkaPP8Unq+cyQaDQNXvbRWe
	l5oskECvmXO/888mdi+hjEo4RSA2Y37HOtCmwdqBCmmR2ScAAYlAwrS+Nxd561UjOHlTP44hFaJ
	/Qx2di84/CGGmZMr8uVsOYXMG67UyfP4rvP7ZlBPNw+Kh3IN3g61v+KINgvM5iPKRqZM8JnEp6t
	nV+MeoKnosvwRJ72GrG2KQshrsMAUO50z5hcPr0gf4QJ1PFaK2NSqljpV/WXS0MGEIWjqQL3v9X
	n4mI+IMYsli49sTMyEaXe+myJu6E/G5zwLi8xhPPyupY6PlbexXH/je4R6DrZK7Mss9EyWto3zo
	P1QrUzyHSpkjOz3HK7QKJcGM+i7IOC7L7bI9LzpamM/swJQ/KqkjAKWDR0UITMXm1lzkVXXFob+
	5S+mUBShCZPynHHCo8a/QBRzMyTDYl1dZfguVIEvHwpzP+UFfBLudthBEyV9qauEy3WMHQn9fny
	Z+4F6nDSblBsdpTBRRGAk21KzkeKEkgi/yn6BJZxRgjVhsBK+PYta2nE7c8TEdlW8fAEv3Vl7zC
	SqgAvs1FQq25D2BHHyklyOkpq3GkQwwATClKFgXtsLj3UrW1Jj9jfmKKZnBc5dDRxzg+HFK71gD
	PFEIR+kHKWw6OisMapeRuP23nYDsL6IWyMNA=
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr558194005e9.17.1795873110119;
        Sat, 28 Nov 2026 05:38:30 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906e4ce6sm491389535e9.4.2026.11.28.05.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:38:29 -0800 (PST)
Date: Sat, 28 Nov 2026 15:38:28 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: intel-wired-lan@lists.osuosl.org, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Kurt Kanzenbach <kurt@linutronix.de>, Joe Damato <joe@dama.to>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v5 4/6] igb: link queues to NAPIs under RTNL after
 runtime resume
Message-ID: <jgtd7s37k4srp7zsqp44yrvc675n5pgo44cvkekhdaetmsqddg@56pjiixzbba4>
References: <20261124235723.1135808-1-antonio@mandelbit.com>
 <20261124235723.1135808-5-antonio@mandelbit.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <20261124235723.1135808-5-antonio@mandelbit.com>

On 25 Nov 00:57, Antonio Quartulli wrote:
>__igb_open() links queues to NAPIs with netif_queue_set_napi(), which
>requires RTNL, but RTNL isn't held when resuming from runtime suspend:
>this triggers "RTNL: assertion failed".
>
>Link them in __igb_open() only when RTNL is held, and from the work
>item that sets the real queue counts on runtime resume. The links can't
>be kept across a suspend, because __igb_shutdown() frees the q_vectors.
>A suspend now cancels the work item before freeing them, so it only runs
>after the resume that scheduled it allocated them, and it checks
>__IGB_DOWN under RTNL for a close in the meantime.
>
>Tested with the 82576 emulated by QEMU.
>
>Fixes: b75a1dea500f ("igb: Link queues to NAPI instances")
>Cc: stable@vger.kernel.org # 6.16+
>Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
>Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>---
>v5: cancel the work item before a suspend (Sashiko)
>v4: no changes
>v3: link the NAPIs from the work item added by the previous patch, and
>in __igb_open() whenever RTNL is held (also on system sleep resume);
>dropped Joe's Reviewed-by, as the patch changed
>v2: no code changes; mention the tested hardware
>
>Note: igc has the same issue: __igc_open() also links queues to NAPIs
>(igc_set_queue_napi()) on the RTNL-less runtime resume path. A fix will
>follow separately once it has been tested on igc hardware.
>
> drivers/net/ethernet/intel/igb/igb_main.c | 22 ++++++++++++++++++++--
> 1 file changed, 20 insertions(+), 2 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>index 6961646..acd9a33 100644
>--- a/drivers/net/ethernet/intel/igb/igb_main.c
>+++ b/drivers/net/ethernet/intel/igb/igb_main.c
>@@ -4146,8 +4146,19 @@ static int igb_set_real_num_queues(struct igb_adapter *adapter)
> 	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
> }
>
>+static void igb_link_queue_napis(struct igb_adapter *adapter)
>+{
>+	int i;
>+
>+	for (i = 0; i < adapter->num_q_vectors; i++)
>+		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
>+}
>+
> /* Some settings need RTNL, which isn't held when resuming from runtime
>- * suspend: apply them from here instead, if the device is still up.
>+ * suspend: apply them from here instead, if the device is still up. A
>+ * suspend cancels this work before freeing the q_vectors, so it only runs
>+ * after the resume that scheduled it allocated them; checking __IGB_DOWN
>+ * under RTNL covers a close in the meantime.
>  */
> static void igb_rtnl_resume_task(struct work_struct *work)
> {
>@@ -4160,6 +4171,7 @@ static void igb_rtnl_resume_task(struct work_struct *work)
> 		if (igb_set_real_num_queues(adapter))
> 			netdev_err(adapter->netdev,
> 				   "error setting real queue count\n");
>+		igb_link_queue_napis(adapter);
> 	}
> 	rtnl_unlock();
> }
>@@ -4237,7 +4249,8 @@ static int __igb_open(struct net_device *netdev, bool resuming,
> 	for (i = 0; i < adapter->num_q_vectors; i++) {
> 		napi = &adapter->q_vector[i]->napi;
> 		napi_enable(napi);
>-		igb_set_queue_napi(adapter, i, napi);
>+		if (rtnl_held)
>+			igb_set_queue_napi(adapter, i, napi);
> 	}
>
> 	/* Clear any pending interrupts. */
>@@ -9548,6 +9561,11 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
> 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
> 	bool wake;
>
>+	/* Don't let a work item queued by an earlier resume run once the
>+	 * q_vectors are freed or reallocated
>+	 */
>+	cancel_work_sync(&adapter->rtnl_resume_task);
>+
> 	rtnl_lock();
> 	netif_device_detach(netdev);
>
>-- 
>2.56.1
>
Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>
