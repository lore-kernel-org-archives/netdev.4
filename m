Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751221;
	b=YKiXq0cX12aUvYuaIXckSlLxp1zhea1nkraDGmFtoOt2mWgPBVh/JCprKWTtO4+GDd1v
	 NJ6U8fPo7hDLTwuUKJ7M35CFQuwcOBWDXCBYSNuvTTJ8Fab8oEEdo7/lXKT1tMbRMrTs1
	 3XtGZS+NOenvJJUEj1KuWoDp8whBPu5YYVdV9cWUiU7x3IMwpLaCqgk2QmGFJmDhnglob
	 ebupc68HbtQjZcfLlzBLgvbE8mFLqaeQ4jRHXn+O8vzofylym6QfJJORIBdzq58Y87MYR
	 UZuWinkg5+Q9LkM20nRxsMi3bw4du2YdL4AoqSg15FGs8tRbsUqqgCdINI/JU3tSLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHwU9JqWxt7o+fUxiiiHzrFp3Qv1f8RjldWjrLB9Usk=;
	b=pYJS13OA8m+On8Q2XvFOgS1/2vygMd4fM0949G9i0JoYUr3NiYhlCCzVOa011Hw1Rr0l
	 6xF/eQeyY0Z6/uWPaeWYO7RMFtcJxoqZs2kKswS3t2A6j8gxz8qE1iGVzwzcocwkdeI7i
	 9+9+Y4ykthfKCYiEdxCcxIz8Yjt4lOnA3Es34s8+Z+ahtP7Q+mnn/wQvUJAlCN8C/qeOr
	 26HLr6cKAe72w9OC1f2RyZGGKpIq7ecL/dOtW93RhyW1WwmXJXGS82ewqkQy6qWtziIUq
	 pmxZY7Hp6iTfWCkgZLzubkI23YNLzun7kPlOTZwWowl5Os1I0b2ncs17k+DViTtDj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cb+8V5wf;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771C0606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771C0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cb+8V5wf
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso16891a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751221; x=1797356021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHwU9JqWxt7o+fUxiiiHzrFp3Qv1f8RjldWjrLB9Usk=;
        b=Cb+8V5wf1B8gi8K/bp04gUrqxq2aaSPiv5KcWEehgyvFai896GE/dWxDtu89ZfG16Q
         9XquHliSB+6L6rPfLDqa38jyb5OW5lE+wsOG8VG/Kc5IwK2FOW4JDJpu211sN9GPpvPm
         pQg7zX4y9bDVRkVB9mGrtsp49ENTjWwDs1zn4E9DaSJa5IOXIITcRZFA4SavJgHlbEjr
         0127atSfRwHI0nZRlR2jvpJ6s1bUgn7eKJhXNhIg1KGaY1xYVe+UurL5LeWoDfv3rpaK
         bryv+mqPIie4BlyCDTc2z1ya52sT9WligD+zR/TnfG6MHqaOlRE2Q+MNp2BkoMs0HvYg
         wTWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751221; x=1797356021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHwU9JqWxt7o+fUxiiiHzrFp3Qv1f8RjldWjrLB9Usk=;
        b=JM6/48jH8Wl70GX/khppsJzeyrEqG7w5SoOymHaT55oN8cDOHKIC4Kqfxdg0qWbANo
         i5AObdJxy4qhDD9gMMRkxiMUS/2UdKRRtt36xKnxLV8AzXlQ5+HiqRpFNTe0TcOsSx0Y
         nke4w2NGuW0JYOfD4S8VHFLIl73nDEP5V7aIOBCZ4QhnBMKvSCqp4D+EpD2asGuL8CiF
         QRNNYT91ZEjQ5mPnc+zGqH9bQRQRtIQN75ANhk30/6fcI4laf1dtKRtRNgI/83vmmsDP
         9dvvAi8FZaFn/7sRRF1bqkeMXJmxi9yoBoyoS5mcAEsQ9gSU0LWNabAmFZuHzWO+8/Sx
         6GXw==
X-Gm-Message-State: AB4q+uGgtsYQlHerAjVjfyM1wT3/9oMJ57+UBa9IGoMvb502KY8PqOe0
	kMiVrUbteRKyfyXHjj1LB4VR/0FPKf7t55XTzyTgDdnXWasQAlB44YBmhoVJqUqH
X-Gm-Gg: AZFdTZcba+uQvym5ljONELLsBn0cAB3SCNQ2KQ5jI4vxT8vQ4bjVgq8oCzIcM/zj+pY
	/cRsoHqBE2YbK1IPK11s7v75rMj/vw+6Iw+bCTbk545C9PK6hqLg+qBNyUGk/vxryiD42rP3+3Q
	+4aCYAbr08QKOi0/K9IRctVknssARU0g5jdlygtAesVYxsoFbt98yohXKKZnuA6b+ydtYTk6Nx2
	wMsfxRXdxfT5TaqETqDhb8FTEaNMiLFIf+N60CqgPqJdbux3gVQe1Sfs/Vp7c679pAGCs/c80Ir
	HwP0o0OznTiECv2+4kYhX5Lp3FULqygdkKrtUCK/HrkPjuFUrctoBhQXLawSQO9ZLMgobkQlk3K
	OKyiIW91/nLqDfNa5/254Bomz1yUU/7O9UZPjZJ2QtyukX1WJgYRxmUUDyLuX97kewla/8M/p2A
	eDfl3gbgnGTfT0UN/cv2Mo/NY9O+dPmSPIlkHB2B2Zprpuegy7vHjj+cu4jYQcwlC1TbTyZYu7k
	xXJDVdm96fr2WvfOcY1WQ+vF26fI956JBgFHMB1B+5e52yw0udi0E1kWQHE8f5EeNi1GxPUh51N
	2aFVAgKcFdx0xBqYtbTRSeuerTdVwVU7H5e1LyEbUHaGwlY6sQTH2CPxELUurYOeBrfxQ/hzLTi
	4YQDaH2mxb1cTpDd+V3W992gaVkKTjG1qX4+OcW/nnXkf85BGRA==
X-Received: by 2002:a17:90b:3890:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b86f72738fmr254907a91.44.1796751220708;
        Tue, 08 Dec 2026 09:33:40 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:a096:b84a:16e6:b883])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm121579b3a.32.2026.12.08.09.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:40 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2 2/2] net/tls: don't use the TX software fallback for RX-only sockets
Date: Tue,  8 Dec 2026 23:01:13 +0530
Message-ID: <20261208173113.144471-3-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208173113.144471-1-anantxgarg@gmail.com>
References: <20261208173113.144471-1-anantxgarg@gmail.com>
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

tls_device_down() installs tls_validate_xmit_skb_sw on every socket
attached to the device. A socket can offload RX while using plain
TCP or software kTLS for TX. Neither has the TX device context that
tls_sw_fallback() needs to process an outgoing packet with payload.

Install the fallback validator only if ctx->tx_conf is TLS_HW. This
relies on the preceding change publishing TLS_HW before releasing
device_offload_lock. Without that ordering, device shutdown could
skip the fallback for a socket whose TX offload just succeeded.

This issue was found during an LLM-assisted code audit and checked
by manual code inspection.

Built net/tls/ with W=1 and CONFIG_TLS_DEVICE both enabled and
disabled. All 965 software TLS selftests passed under QEMU/KVM with
both patches applied. No TLS offload NIC was available to exercise
NETDEV_DOWN on hardware.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org
Signed-off-by: Anant Garg <anantxgarg@gmail.com>
---
 net/tls/tls_device.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index f1457df2feb..fa59a3ad3da 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1357,7 +1357,9 @@ static int tls_device_down(struct net_device *netdev)
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+		if (ctx->tx_conf == TLS_HW)
+			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
+				   tls_validate_xmit_skb_sw);
 
 		/* Stop the RX and TX resync.
 		 * tls_dev_resync must not be called after tls_dev_del.
-- 
2.43.0

