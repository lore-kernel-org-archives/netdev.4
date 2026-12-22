Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925657;
	b=KExtem+vc5UOwZBRgga8qG7YTgkklrvFLVVbOF6edzq1pAbYEig/xXipbfcSURimqNJz
	 mKOTdMpGOWtJnJ9IuaVbmbtG5X/jWfvxuAKD9Dk83DTmqlf74L0oLjtlwUqFg3L/e0drx
	 5EJEDA2vjGouj5D7R7d3+ijX64xsI4LXL7ibxMqjCqWeWD7yaoDA5ekhYFWPTN0N5Cncs
	 qtgVMBbUQl/LqwKL/e5wiIuHgxlSl3zDvTNwhYvxJ+k29oq+vmp6lOgolGti+VUFMY787
	 sBxF9xjyse7m4Ng8qBfHzNQ2CyG0dKVCWDd0FeLLI1uSvGe3wrPJZqwXY9b5/VhvEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925657;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EDDIqPE8Nzm1LgxTloGhIYMYxslIM0OcYIhAmV2qhzs=;
	b=lC7kedoe/UmwGckqb/gF1lWvdx9iYSjZG99szc9uhTtm9sPin8WfJmax/RcB9iQu9FzW
	 TaROgdx/Q8FRwmQgTAHH4e0hsjELja5jRX+eEnvUer1VxXTgN5Uf/mxmpxrKfxEm0B7KA
	 53hLYHAy1sN0zreAfMFQvNh3FsyUz9W22C/PkMCVkcoHZyZ2L2PT8GGWtc5UDvi2RyGwR
	 KflfJvBPqzJ4GliB3bhJ84+Z6yl/HBOFilunNC1/OLjI310MDiTFtWoG1NrjMeNAU51pY
	 bH2HI3m+57rB5IyrIbb7jUOC3VOqmI/tnsyDXdOV5EP/8C+DyGwZ7gO/kH71bt+0udQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SVUZ3gW4;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E86606A684
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E86606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SVUZ3gW4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797925646; bh=EDDIqPE8Nzm1LgxTloGhIYMYxslIM0OcYIhAmV2qhzs=;
	h=From:To:Cc:Subject:Date;
	b=SVUZ3gW4zIOimeUrrvgiqAjE/r8ithQZf+aZZtmzgyABCc2K9loNdRSrXqrKZcMqF
	 S3qZNHG6cm2SrmfQXTvUq7uLTLAITwIdor4d8lijU/qbj+tsn9wTMxnDNsQYl00dWh
	 rZWMSvO1BdRR6cQGejB9Nm4+4rDvPadDOIfYxe3s=
Received: from server36.. ([2001:da8:b000:6213:5e7c:5217:a5c:3fbf])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id BD7BFE0B; Tue, 22 Dec 2026 15:47:23 +0800
X-QQ-mid: xmsmtpt1797925643tvdcs1im0
Message-ID: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJcREJkrvuUFDhmtScNiEV11ngTZdgsQmacYKSCucrJEgaacT7TY
	 gdUXvxC5wSjM9CPeBmcPJv6KMnWVI4+eSjkzcLj/MYL7BgylpJYup2jWTH5DYbewrW0E8AFmegIT
	 5zp6MPeeTYt5fO+QgBN6ndEFdbuiiAGf9IWQPUoeJwUgCATMGChbctpLEEHzRaDQfxTQTnM9X5a+
	 tdiWAhEbOWwbC+B1IzGuG+GzO8KJGkO7gq2mFHNRD6VAiXKHgn7kve19Zc0I2h7aKKuIm/sKkSmM
	 Qc4aZOFBLktG7NDTAGI4zBlaL/rd5ULlfx7F0Rf3cW2Jyj/nGFijVznPnlQxq7qPf8Ujg5ap1Dlh
	 Z0K6kRNMym1yHDXkCGX6Y122/eH5yxLoQ6ulRclVsRm9F25y7UlAufk0UviKgCce7624EAOBPeIW
	 M50QidM31DuXm6UrCL8JgHrXnc2fx6f6d3vEdiPpaIe2S99Ds9ipFb2RD5RJb1Ql4hhjYJ5xWZLK
	 goFrTuYSkDegUP0vk0H5bm0DG4361oYhlovWuFunXPhcyxx37plhInoqO7axjuWjp0bvQv9Dvl3n
	 M5dEE5sU5HeOKf6jiOOMRtXSWNhSK7lXmPFefI3EQ6q2Y+zhm3iRPSxRPpqGHmgb7dE8FnOB/m7O
	 j/sQaU6CUzlFnFe37V0WCexheDTerhb5fPXT800Y0IcFiUvH6P5/Ge2qp2Y2xhpOTXJGrcgx8sPG
	 gTlmOEAxRgcjqW40PB/cKq7FrGwtu0nQL50XE79sB2oDFWN4/hr1JDAFWvyuDnPLImhmPRRfE4nj
	 f/LkWO+RQ+p2zG5g45nwfnN9SU43hZ1EDsRk1EkerlMZd3AuRb5fdrv4MGiw61Dhp8VeuKOPVyco
	 4/QkW8L+7YTLwK2SuGfuPxaA4IE5DduAqj27iACsdUDXUfGysCxSyLLlW1i3pS+1fJ7bSSlbveCo
	 VpYv7Fh9YrKDA4rl/BFmlG2TKV0NO6WRsNZKUVx3OB2bFWWEocKiiccAJn4JDXweSKXA2KY8v0OG
	 JSYEmXkSu+JQa2nTHwvrIFrd48S3FOm/0cKelJr0gOJOQeGoBSPfz1iOy79Lay+flkAXAqSQxFOx
	 ur9DYC9l/xx0PofK63F+z6jzmz/A==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Syh-Xiong <1850029304@qq.com>
To: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] amt: fix TOCTOU use-after-free in amt_err_lookup()
Date: Tue, 22 Dec 2026 15:47:21 +0800
X-OQ-MSGID: <20261222074721.900833-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

amt_err_lookup() validates amt under rcu_read_lock_bh(), but the drop
path calls rcu_read_unlock_bh() before accessing
amt->dev->stats.rx_dropped. After the unlock, a concurrent
amt_dev_stop() can unregister the net_device and free amt,
so the stats update can access freed memory.

Move the stats update before rcu_read_unlock_bh(), matching amt_rcv().

Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/amt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca6ed..05fbf196430c 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3305,8 +3305,8 @@ static int amt_err_lookup(struct sock *sk, struct sk_buff *skb)
 	rcu_read_unlock_bh();
 	return 0;
 drop:
-	rcu_read_unlock_bh();
 	amt->dev->stats.rx_dropped++;
+	rcu_read_unlock_bh();
 	return 0;
 }
 
-- 
2.34.1

