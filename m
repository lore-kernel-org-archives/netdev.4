Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364172;
	b=xVo1mOQd4wg4NPZVvZNkOMVkphyPKN2MPBYUqfFAn8oxKbYCgTouj+mOjFAhdKxR4RCk
	 fOquORFQsnp090Qw0NcMFHOtyVMZsgVHtevfKm2M4GKOY0ZZnM0mO9cVtMGaKX41ng+DD
	 /hY2NIrYi0Cn8xKmTMvO3FcUCdOAgKt5Lnvy9mHgxq7x5LALxfCSsaY+5i0OeqaivAJ55
	 oRE5KKEp+BZOw9AUVntdWnSUvYrD3+fZDDAaBENUAR4LuW2AywTXeEbQUcVaElr+GoO0e
	 M6ba4cxmM/R59YTDl4UqnSoqgQKCANBM2Q+/PDeyU+gLV4gtuNVh/La6TNf1ZLEq34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
	b=WhvVphJ3MC4ATs1hRtcF5d1DECieJ2ACyZ1+FyBMF5V1RrOUzJeQIMwC4wq/y6aqoQAq
	 CIok1/Lpcrv/9MhJ/SORQ7s3x1cr1Q5iRMER8JJlAJrQHSf2VfdGJAo10/bUtWSvA8oJ+
	 J952CCTWGKGRyzy1Cls15ZNpCXPFG5mrk+A2FIFImk7nFwedfhfb4HkYRxHWuVbEdOcib
	 XGNsn0AXJVEO5DTC65a/wzW8+5qUIDLCv0/PJTFNcWCfqOqfiiwXLocEttXMhlVGk2tJb
	 AO5s1oHOykZ0aTRVGu/lh8MRttFzHDufXLkQ929638CeLRjeA9VWPrEzz9ll+cBwF5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU91J87k;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE078606A321
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE078606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU91J87k
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f5a03b2257so29514785ad.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364171; x=1798968971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
        b=sU91J87kjp//Oi2n4w7jCry/svvMelsABHf8WfQPFw+CmnrNpig6cZH/+TVxTNGgM/
         RLs3o8noeyOejXo8CbQwaGPOb1Na3h4MFJHKg6BhUKL4DPF34lCcld985VITU60adn08
         cZ1u/+RMflk6eN54i46Hwm+7SxDYx1DnMCk93zNQLLNg6aBrpqfmZwbgjcoM9UaBym8w
         Kq3ANgZm7WMuoiNDNs57d0BNoSOKUnhbzbT5GVKAtLPp7wzcnx1HYBbtRIK0HenDHxzq
         XlXYOPzoBfIT7lS2oVvqdq3+qt/0qOH05Pdk/OqBN4IFi0Se00m2uzQgXle6MjkIAIgH
         gAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364171; x=1798968971;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
        b=0KxdUnBt0BuQvtaUR37ARa6YyFgXXI1V0mwEMnt+Cr2o3646HsNXJY0APra0x1KVDp
         40pWix5QQY3Oby7agXOkTLMjNd7B8BH1IxRByCgmUHLS2pwSyexTG5dE8Bve4OL0bL5w
         Ayod0iDtS7kVtGcNRtNOUB+hM/5qyqbeSTdIzd99Bx/QXwE25q07CRnHhHGL7opGqcBA
         E6AFWg8XCNwf5TQNWH3+ovI/AUHJ8rPoCNIwlGLQYKB2rgu/c0BZcJ05v2FOiajQqWVS
         fb+1x+RPQ5oDAT1xdyvk54kX54lRdFcXYeukckadxTLeFR6pm9R+7MAvyve/EJ2UgOxA
         bb8Q==
X-Forwarded-Encrypted: i=1; AL+hErEdKSuzN87nsxhs1FS58bTXkWr+CuB/MXcaeN2u+VJPSo1hnZ+PDfRUqlfwbVAXT+D2R/7U7XM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6onyGNLJ5ElmWlu6WMjLOI9WuALWaL4ffEVM2UWdHxUl2yx9n
	vI9BX65rg/5/qYbeAx/XjBXri1EYld3kyOy76Zo2ljg0XQL6Ha6jDpMi
X-Gm-Gg: AZFdTZc0aeiBE6WlHtqxVlOip4CRVqm7BbXa5nzMmtZ7LcKjtRDyFGMX4gew5iaa/MB
	NR7+No1YwsUEaAHdWqwXiVcJVmY3gAWRh9YHlkauPNVjVw99FKGnn/pcygxIJa27E/bsp595o9B
	juPmZ3gkWR51o31POp7f/EdiBT5zLZ6IEB/zpBkuSGkUkcuwx0qPlJe1YL3lofhZwbipPwP93Ud
	BDVbNYLk8vciQJRZ3HlfHi4IaPDUcNebGrQJFJOcpiC/r4RA38dwlm0FuCfcPDaa1picRABww4S
	DMIZUTSoWHZUJE3nImwYCEl7rISwFKkNyp2PG6rIn9x5cXasxbohueFvuz7wR0+sOdwaNuFVC6N
	GZzSEowyl/oYNcy8rQaRUdgOhW3h1ozyvSb3OVr2M0qHbL6FaAbUXYCnNEbqjq9FGr+wJ1JfA/J
	t/iKXuv/2Wk3EvuyPCceS7CA+SWHtBDz5I/OYmVU/p3xq7yuXW3i+ww2saPD76TCPB+f56s5vtC
	WNu9GRELxPnVJ24ivikEwtdB8i+Gz3Oe0jQAHshIkwKDSxtJXpiASx78CPke+a8l+B3SMq2m3Gd
	84QvlvUjBSQTpCgggrfEDjmZd9wukknRr2MhX96qHMM1xnuHg43I9Phiuw==
X-Received: by 2002:a17:902:e747:b0:2f7:6f9a:34e3 with SMTP id d9443c01a7336-2f77210db16mr169262575ad.5.1798364171212;
        Sun, 27 Dec 2026 01:36:11 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm58617225ad.27.2026.12.27.01.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:36:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Chas Williams <3chas3@gmail.com>, David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Subject: [PATCH net] atm: copy device type name in __alloc_atm_dev()
Date: Sun, 27 Dec 2026 17:35:50 +0800
Message-ID: <179836415049.27068.6011191152364476713@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__alloc_atm_dev() stores the caller-provided type pointer directly into
dev->type without copying it. However, usbatm_atm_init() passes
instance->driver_name, which is embedded inside the heap-allocated
struct usbatm_data.

When instance->driver->atm_start() fails, usbatm_atm_init() calls
atm_dev_deregister() and returns an error. If a concurrent
atm_dev_ioctl() caller already obtained a reference via
atm_dev_lookup(), atm_dev_deregister() drops only the registration
reference and returns while struct atm_dev is still alive.
usbatm_usb_probe() then frees instance, leaving dev->type dangling.
A subsequent ATM_GETTYPE ioctl reads the freed buffer in strlen(),
triggering a KASAN slab-use-after-free.

Copy type with kstrdup(type, GFP_KERNEL) in __alloc_atm_dev() and free
dev->type on the registration failure paths in atm_dev_register() and
in atm_release(), ensuring dev->type shares the lifetime of struct
atm_dev.

Fixes: c59bba75fa50 ("[PATCH] USB ATM: new usbatm core")
Reported-by: syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/5ddbf1c8-c76d-4d30-a26d-abef7e2201f7@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KASAN slab-use-after-free in QEMU x86_64 with
usb_raw_gadget, dummy_hcd, and cxacru using the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 net/atm/atm_sysfs.c | 1 +
 net/atm/resources.c | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/atm/atm_sysfs.c b/net/atm/atm_sysfs.c
index 0676a9c33..088240a1b 100644
--- a/net/atm/atm_sysfs.c
+++ b/net/atm/atm_sysfs.c
@@ -102,6 +102,7 @@ static void atm_release(struct device *cdev)
 {
 	struct atm_dev *adev = to_atm_dev(cdev);
 
+	kfree(adev->type);
 	kfree(adev);
 }
 
diff --git a/net/atm/resources.c b/net/atm/resources.c
index d94dc8221..49526c33c 100644
--- a/net/atm/resources.c
+++ b/net/atm/resources.c
@@ -37,7 +37,11 @@ static struct atm_dev *__alloc_atm_dev(const char *type)
 	dev = kzalloc_obj(*dev);
 	if (!dev)
 		return NULL;
-	dev->type = type;
+	dev->type = kstrdup(type, GFP_KERNEL);
+	if (!dev->type) {
+		kfree(dev);
+		return NULL;
+	}
 	dev->signal = ATM_PHY_SIG_UNKNOWN;
 	dev->link_rate = ATM_OC3_PCR;
 
@@ -85,6 +89,7 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 		if (inuse) {
 			atm_dev_put(inuse);
 			mutex_unlock(&atm_dev_mutex);
+			kfree(dev->type);
 			kfree(dev);
 			return NULL;
 		}
@@ -108,6 +113,7 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 	if (atm_proc_dev_register(dev) < 0) {
 		pr_err("atm_proc_dev_register failed for dev %s\n", type);
 		mutex_unlock(&atm_dev_mutex);
+		kfree(dev->type);
 		kfree(dev);
 		return NULL;
 	}

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

