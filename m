Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628991;
	b=UBfE1udqCbcl0y8BcxDdOfv+NbgYqaz9UtIQ7lp3/3JI6s8bChu8EgA9/KW0eFD3fed1
	 K7lkqSgymhDQ2BDig7QIRz0ir/w2rxYRGfvu1M+J01Sv/7mMATHpTx0PYvieJIRnH8/WE
	 VTfjYr+3jJZwAV9OnZfEjK0GP6q9eE0bL+pTMOAiAAwCHkO0UZSKe2QeD/Ng7A7IBXfp/
	 iALhJKF52TFKYDTXfN+oPOnMxlgP9IeRrDWIZQpv8E3R66mIFSHcHjKO6OLOzRWVzBBbd
	 /KvXtvVKZj32rSurFQfHfoVbiu5IVT8bNySFn6P9m37n7YwqJMvczwkOY5yvq90CQ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
	b=Ysche1iF/EYAWiIIT5+JITDiGP+1siAlExcnBirmpy9/CLiuFqv65G669z7gDAgOTWJ1
	 3BhQHjHL+PN5B/wUVBCqMKWikqXnyyEPM2268UWgqawnmnrOv0tvLssE40XtDCKCHRKOb
	 155ff53cEZbJNvDrybDJayERPvQ30U5ntw+Sl47RpdrV2PylRmUr3uhkMBvPkipco+jxZ
	 uHrjGd27qbgLzGmKtRncrLx5ImwYVm0JLK1MiPBKOsx67IipTAFGp74ps/MSWCRt30EOx
	 Lpg1fT7lo1SiJX801LlN2rTcfxf7oTlnrfnvcH+VD7VX0aJ7dM0nb4s7mPja+VPdX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aE/dW5EQ";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F15606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aE/dW5EQ
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1324270eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628989; x=1797233789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=aE/dW5EQueBbal2loCNZ6guhlgRlUVy0k75g02FneGtD/80+dy9CH/2AcJWaq1/J5H
         MyGch9aoAZ/OUJo9jmqvOst58k6cQkr/8lVOL8yeY4xslOE//2oULdrc2bRz3pYrKXTe
         OtqPM5OcImhwUg3K50fAPtDkM6vSFKSNg4i/phDO7qFzmhXXAwV+yTYJVCDWbbKccV+m
         FaL2JWEYhssrEcLh0dVe0mVeUpqCcyQMlGHeVkdTIlI5q7cd7CEhHAcj6XclZUY8heQc
         mLkPEh8lEyc0rYNqu7KeG3utNgyMe5UtDhwR9ElA1N/lxILdujnie2JqoBvMU1tKqq8r
         fKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628989; x=1797233789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=Q8nJ40w5iXxSoGfyN109N7HTZdObjjHQY9WCBS+zCZyvPHS8a9L5yFajkgaIkYEJr5
         kxML01jdTg87y2516/UVsUJgbPoSQ9T2Q/DDqp4giafqxW32AryMjQ4HZxkGeCW6YQaV
         ZaPIO05zaHt/fT7Am9qiAth2mofyYcyr7q9Wo4zu2CCdqjmWEguG83GDRVG4g6fDkLxf
         T+OIKdrR3N/GRDXPKUGXh/1X8B+QZJ2hHa90O3dmBoiDLf8Pm/WjGS0qpZ2ww+JNhYB/
         ra0VwSMGS1k6Av0OiuoUHJCpX2hWOhIwPyywB8Nm2n8/X6yEWST+6g3Poqn88M3ypiyQ
         Nktw==
X-Forwarded-Encrypted: i=1; AL+hErFtVwLwdPJ37mslyctWVQ9hCrBbdH+Bw9SG8c1JA4+martRbBckp2nmC3JuqWFpWhgBMNMH8e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPDeAe/Ta7lIcewYhNALHMIvGCbJxkHnUr40qA9NUnnFPhBiGo
	Ck3UvlGTCn4Ejwb3xr5gMVwXn2kBWUKCAhLh6Fs+eGTF0y74Scx7xGL8
X-Gm-Gg: AZFdTZeQySDmRJBO2azhrH2LYohEiKPI5Ap6zqVQ+KSJ8yi3ALlhBekgD5q76sQ4M3b
	uGBimDb5Eax4MX1Rk2wVM8IywjGCEBPmBhsmO0Uz8vZ0GYqBxnJN9E9ufypN93/gkL/7y0jlK69
	HHjnt2MkZeLCAcB+0c8h3mWnrSPlIyOoheZkEs0eGlzqa/yCKvy2FSLF0RBiA3Qj70MMeOIeF8Q
	D+Z2uNg7AsQ6szu7si4mNENHIjUYjqFjy9EV7yghifFfvOJ5PjLIrUHTsYTSqvMQ1wqoPe3RHCW
	uO4DNZ9j3bLv8M5Y0crWYX2Y84oeExLZF0OmrteKw0KvYDA6n9HLEePxw/e/Lx7ufswRAK+SPv0
	ZCqtbwUNlK5lHb+MYrR6y4PzAxBMn4UEf956znrC9/eQaR5t6kfrFUUozLh5h0UVChHo7eTJUAQ
	w0WZLAwHKQBbmLxZ5vIU0RV50wxusqDOYZn+y4dxgEGBst/7TC8DurevEI4PNXVJCyl3sWaMJ3f
	pr8bQ6T9W16UyIXK4fDKXqm13kzzl2rz0EZcQjcbbvIaSIS17uKuxe+uhVhwUO7wuIaZZYQ4gyR
	g/L9GF/Kjf0G6pvbgDEFAxYRdyYMdpyJEdu82R1oSGH6xncxctReD2g2
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr10506062eec.23.1796628989218;
        Sun, 06 Dec 2026 23:36:29 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm38092462eec.15.2026.12.06.23.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:36:28 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-wpan@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] 6lowpan: don't take RTNL in the short_addr debugfs getter
Date: Mon,  7 Dec 2026 07:36:18 +0000
Message-ID: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Reading /sys/kernel/debug/6lowpan/<dev>/ieee802154/short_addr can
deadlock against deleting that lowpan device.

lowpan_short_addr_get() takes RTNL. The lowpan device is deleted with
RTNL held, either by "ip link del" or when the underlying wpan device
goes away, and the deletion removes the device's debugfs directory.
debugfs removal waits for reads that are still running on the removed
files. So if a read is waiting for RTNL at that moment, the deletion
waits for the read, the read waits for RTNL, and RTNL is never
released:

  CPU0: ip link del lowpan0          CPU1: cat .../short_addr
  rtnl_lock()
                                     lowpan_short_addr_get()
                                       rtnl_lock()
  lowpan_dellink()
    lowpan_unregister_netdevice()
      lowpan_dev_debugfs_exit()
        debugfs_remove()
          waits for CPU1

From then on every RTNL user on the machine hangs.

The getter does not need RTNL. short_addr is an aligned __le16 that is
only written under RTNL, and the receive, transmit and neighbour
discovery paths already read it without RTNL. The wpan_dev that the
file points to stays allocated while a read runs: the lowpan device
holds a reference on the wpan device and drops it only after the
debugfs directory has been removed. Read the field with READ_ONCE()
instead.

Fixes: cfce94653dad ("6lowpan: add support for getting short address")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
I found this while looking for debugfs and sysfs files that are
removed under a lock that their own read or write handler also takes.
Reading the file needs root. The delete side does not need a command:
unplugging a USB 802.15.4 adapter takes the same path.

I reproduced it in QEMU on 7.4-rc3, with syzbot's upstream config plus
CONFIG_6LOWPAN_DEBUGFS and the built-in mac802154_hwsim radios. One
thread creates lowpan0 on wpan0 and deletes it again in a loop, the
other keeps reading short_addr. Without the patch the first delete
never returned, and the hung task detector reported both tasks. With
the patch, 300 rounds went through with no lockdep, KASAN or hung task
report.

I also checked that the file still shows the right value: set the
short address to 0x1234 with nl802154, read 0x1234, change it to
0x0042, read 0x0042. The result is the same with and without the
patch. Built with GCC 8.5 and W=1. The two test programs are small C
files, and I can send them if that helps.

AI tools assisted with the analysis, the code and the changelog.

 net/6lowpan/debugfs.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/6lowpan/debugfs.c b/net/6lowpan/debugfs.c
index d959b13..237d2e1 100644
--- a/net/6lowpan/debugfs.c
+++ b/net/6lowpan/debugfs.c
@@ -211,9 +211,7 @@ static int lowpan_short_addr_get(void *data, u64 *val)
 {
 	struct wpan_dev *wdev = data;
 
-	rtnl_lock();
-	*val = le16_to_cpu(wdev->short_addr);
-	rtnl_unlock();
+	*val = le16_to_cpu(READ_ONCE(wdev->short_addr));
 
 	return 0;
 }
-- 
2.53.0

