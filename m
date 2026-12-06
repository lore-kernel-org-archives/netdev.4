Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595381;
	b=k4WzW5CPvrYVQoK2VzABIkUNsWQmmerkQNybufGYUxI4U7JaWcJrAmGBZwacvgvhpEiw
	 cU8izRi/91NK9Mhzz329d9c0OrcnBLSaxx3JXVKPtP0Sy8A2HBK3CoIGNXrA1vfJBPPrX
	 83+GBXljN3OtHsj0q+Pb1oePDLnij4ghpw4BZ4yQu6Nlaa7or+nuNpVZvMlfNQofdKeXP
	 VOIJCHYpyKgo894HdMPRWK/hXEd1nxvuf9o8Orm46vDSji6ypuAYsSwSLSbmCUgXuquQW
	 2dmmTZ9lmXpDI4o05PkwwoElzTACrR83D7zQ57g7ei4MfGxxdmN5icDRCIcGDLopPFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
	b=cD1kHi107Y61usnC6zyy2dRXlhVb1dGDrbF/dgaSzTdidfFQY+NklvElK9m5y9MKr7Jb
	 PaJix/Zy/FxI1mxizoYBnYijNTOI3+46m8GPhCNJBqcbmuYgLjlZbiD23r7/1yTwEDhvJ
	 agS/SsK3mjEAskvzqoMH4oc84DLye39iB5k+gZPKvp5JtH0/jFXBI392yNp6pbzLo0rdj
	 ar9zpWY+EkIt6cEOdiHm7d8GGU8fH1HZBg34aDyk9nFVTPoUDHw7/mcL3hHrhlAt33SQ+
	 W6ENSu/JKazW/SQVMB36HYsYonDlSXQF4wAp3AcDOkIXf0m4QOfM0V/QFtkxX/arceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0+2moNc;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38179606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38179606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0+2moNc
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-3869f03af6aso3319617eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796595379; x=1797200179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
        b=y0+2moNc8oW2CAxyIh1rROdJscijQYNmmbIC9rF9pxiYGxowJY44qUVGyC9EEKX/Hk
         omI6J98ZG0bUpbwg2IzuwfyxnISB/zfiUGzzAk6Rwy94SsWwLQ3OkZSoaw/veq3Aw41r
         Vs8ysDwU7NbEGEmL047MM3f/EgM3+UXxJZqmsrNMJZEKIOu/ijl6iZwJg91SYYzY+hgr
         ot4Tsru54IDQXtwUhaSZOi8qqh74fgu7NwPpIAVxVTCEvPSJJDOX+BSwIjwGZN+wEZkT
         KjrJq/CwX4UATseVk8xMO+FWD/Gu9tZ9rnhiQIQ7P8MELabX0all8T9541Gr7OpacU6U
         TPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595379; x=1797200179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
        b=gyA4/yJh4O9mtpsQpXq6vNIpG29cqvMLIQBR9muqR18Sdmzb70Rao3ODBbjPts+MAw
         jXHRSIF4ylbFZqoX47adFwqfbz6QU+eISkWnQaUxJe9OR/OllBa+JHcERhrm6qWY/Syq
         RlPGFhRLUUZS9kD2z6OaU9zfWs5w2PZDq/E8B5/SYPnDOUfuSUMcOcl1WaDgr4W2wCDT
         3BwZQSzVsj1r0yEjETra1KczBzmV2VeSgYZnuHWHIS+kBB7lBvs+tZZwofXI1gxzsdLk
         +ozp/CGlWbED0kJWdCPJbKMzzVGCq1XjrsQMtJSdy72VXDg1/QKfDy+PlHTE1c2qQXWP
         pRbA==
X-Forwarded-Encrypted: i=1; AL+hErE7k9BhR8PsFfGkEiOb2ihsI1U4yGM7R1CXAHMf8xljvha3OQerkm9ALkWnq5V7E2d6nSTSI7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKyMeyOBDYf3NfwsiS8Hki2tW1HBFMdYva65sJS+MOUOrNMMFH
	1cfiY0Xr4R6SbM0CN8hTl8dN4Iq/8oFawCe34xYSD/Bjy4uMjtEbeGcl
X-Gm-Gg: AZFdTZfyR0KOWeYpJz7a0ekh0XJaT9IoJ0HxAvB73ZnS+EKbfIYHkRynKD4wJjZHatO
	MzlrQVTuIH4jyeAHOIry4wIDHjJ3I5oF6n9UoglqBi3WVmAfkWv2pJJ24/CL4I0i+TMFxSi27Fm
	f7N7cE2s3QbYymUOyL8a5wBkf8Yuv4YgyquSrgakhnQXmbXqPDLpqW6hKbobURC3yqBhxK5dKUM
	kBjIEIh85nZfXCQBdGeYvYUEE2rQjGPEAE1kpO4muEk1pCOHVKLU1ltmvqBMgMBlRXCoWDsnETs
	tX/lL5WRodZAvONPL8lsgiBvrRueiLaj9LQ3aw2ONwc+r5UpCjGGF/w6L+N0e/dRq0zlTVrFMox
	x8amErM8Ip/hRDgHMUSlwSI6zlc1ylWIBTRy8iVZPxiUPHzwDEf7ZMLTIzHUfIc33nhWGRXk7KR
	BC1b9IimlbpF25gvumlWgQ+fFv5Vohfq6ifCI2MWM6uP8ZZZbzk2dG8scOKy5NWjuKaa1ZnBMZT
	o3OPxDjLYsNzb/m4Oq5PoNWUxD8H6oosl1+M63w9o7icrL6xtYAD9Fb9kYoIXWLFtpcke0kF3HT
	Ere/BMFTycCHqzkEFj20DUfjiAgXtMw2chvr4zfMbl3meV4r9pL4z9xBA3NqezhRWdRF0XA/S6w
	BfDljC3wXCkyO/aO8J6dwHZjn50C0DDyjuWwaxOPanIf8S9aRNPRd3pwzMdQL0HJZBqledZdw5f
	ia1mxQMtqri/9jSeyCROk=
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-38742d5d9dfmr15814406eec.14.1796595379215;
        Sun, 06 Dec 2026 14:16:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm38766380eec.2.2026.12.06.14.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:16:18 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Sergey Shtylyov <s.shtylyov@auroraos.dev>,
	Jakub Kicinski <kuba@kernel.org>,
	Peter Korsgaard <peter@korsgaard.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH] net: usb: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 14:15:58 -0800
Message-ID: <20261206221614.307652-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A few files in drivers/net/usb contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/usb/ch9200.c | 6 +-----
 drivers/net/usb/dm9601.c | 5 +----
 drivers/net/usb/sr9700.c | 5 +----
 drivers/net/usb/sr9800.c | 5 +----
 drivers/net/usb/sr9800.h | 5 +----
 5 files changed, 5 insertions(+), 21 deletions(-)

diff --git a/drivers/net/usb/ch9200.c b/drivers/net/usb/ch9200.c
index 5cd825f26420..b7aaab4c147d 100644
--- a/drivers/net/usb/ch9200.c
+++ b/drivers/net/usb/ch9200.c
@@ -1,10 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * USB 10M/100M ethernet adapter
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied
- *
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/usb/dm9601.c b/drivers/net/usb/dm9601.c
index c8e0f8868210..1b42dc323124 100644
--- a/drivers/net/usb/dm9601.c
+++ b/drivers/net/usb/dm9601.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Davicom DM96xx USB 10/100Mbps ethernet devices
  *
  * Peter Korsgaard <jacmet@sunsite.dk>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 //#define DEBUG
diff --git a/drivers/net/usb/sr9700.c b/drivers/net/usb/sr9700.c
index 50981a28376a..f6108d0eccfb 100644
--- a/drivers/net/usb/sr9700.c
+++ b/drivers/net/usb/sr9700.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CoreChip-sz SR9700 one chip USB 1.1 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
  *
  * Based on dm9601.c
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/usb/sr9800.c b/drivers/net/usb/sr9800.c
index 6fd33a5b2279..c4ab23b9cb0e 100644
--- a/drivers/net/usb/sr9800.c
+++ b/drivers/net/usb/sr9800.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /* CoreChip-sz SR9800 one chip USB 2.0 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
  *
  * Based on asix_common.c, asix_devices.c
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.*
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/usb/sr9800.h b/drivers/net/usb/sr9800.h
index 98ac1c45740e..1917f8892008 100644
--- a/drivers/net/usb/sr9800.h
+++ b/drivers/net/usb/sr9800.h
@@ -1,10 +1,7 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /* CoreChip-sz SR9800 one chip USB 2.0 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef	_SR9800_H
-- 
2.43.0

