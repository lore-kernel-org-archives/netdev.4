Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449399;
	b=Kr/Wu1dam4/7VMsRwmtizm/FW6nb8sgkg1S9EOJPdwxtwAHRXH/XNlb7eY3bBF10o/41
	 GQQPFOIQvZ1ziCTWhT7EzLJr7M0nxrlKD3qKGuY5vH16C16YPUX9tLf5bLWqg5XYhWzXC
	 n3HxwUtfIZrqn3XTlNHBoEuKoUQvZ0LYRkNIk9SkYdo5bp5H8lQQzQKt01iBGxkZ0KAMo
	 +633dWSAorYZnnB5tfx3xJz7/7abnp3euiA/OnAA1hvbgA7yJ1Cil+DiQ4MotFc5xnasr
	 wQoUkSIBl9oSchVd3KeFkJ7Fa1ufAWjHqCIbuVctQ7gKLBOpNwY7HpkXhiuvrE+1S+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ol0+Tw5q+1TV3GEhLzsmulOk0WrQKWZVF4LQvqaXaRU=;
	b=t7N840HDIhMzP1X+/8JfGeKafvfuRUJW0pJRklWaQdQ3tWyG1tYcem7jCJyLjVnxSJXp
	 2JSlLWQG9aXkiBpD67BL4vO4gW+Ga457Dp1aHsJvNqgYdBZnjhGDeMSzaJgT3y7rKVCdT
	 ho06gJxMnVKuvFiuzN8u2tY8XesfJA+uOrTV8xEdi9o69umADfML9685jmqskivLAkggJ
	 LIAIUJljhvjpXf71zdYr+dmSzFiMj1JvOk1TzfXhctV1XwIW5n6wyrRq+IRwAP8m/oW0Q
	 QCq1mZcAfLiRkYdM8fEic8O0so57wnJsYUMViEBHcZoW8TwhTxHgNIcBLic/Nm3Ml4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BhAPVU6/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760AF606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 05:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BhAPVU6/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ol
	0+Tw5q+1TV3GEhLzsmulOk0WrQKWZVF4LQvqaXaRU=; b=BhAPVU6/24ItLsy/pq
	tekef73c4Tu5G2/M7cbmUD8k88DAmfmpe7Tn06ZApJE1PEhVPNR8tB3vcHRymVgZ
	vMeSisIxkw//oLrmq2WCss3z9ghpWn6mYDp0TZmKMmfobwWYr9SzwIhkSbPtJqWo
	48rm4kLeMAsQe/JTDYKhmcbUE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCnH55bpBNrfcriJw--.4423S2;
	Sat, 05 Dec 2026 13:42:52 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: edumazet@kernel.org,
	kuniyu@google.com,
	pabeni@redhat.com,
	willemb@google.com
Cc: davem@davemloft.net,
	kuba@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH] net: preserve recvmmsg count after timeout copyout failure
Date: Sat,  5 Dec 2026 05:42:45 +0000
Message-Id: <20261205054245.2964596-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgCnH55bpBNrfcriJw--.4423S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWkAF17Zr4xJrW5ZrWfAFb_yoW8Xr4rpF
	Wjqas5G34xJrWj9asagF4kXrWfWFyxJF4UGr9Yy34rZF4DXFn3Jryj934UtFy7Jr4kXF1j
	qFnYgFyUZFn8ua7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7Z23UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hzf7WsTpFxZVwAA3S


__sys_recvmmsg() replaces a positive message count with -EFAULT when it
cannot copy the remaining timeout back to userspace. The datagrams have
already been dequeued and copied to userspace at that point, so the error
hides completed receives from the caller.

Keep the received count when the optional timeout copyout fails.

Tested on x86_64 with QEMU TCG. A read-only timeout mapping receives two
datagrams and returns 2; writable, PROT_NONE, empty-queue, NULL-timeout,
and pselect controls pass.

Link: https://gist.github.com/shaos26/d697e44ff0f9bd801f61f2ce00a2dd51
Fixes: a2e2725541fa ("net: Introduce recvmmsg socket syscall")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 net/socket.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/socket.c b/net/socket.c
index 08658a9b8065d..02b7e813c902c 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -3151,11 +3151,11 @@ int __sys_recvmmsg(int fd, struct mmsghdr __user *mmsg,
 	if (datagrams <= 0)
 		return datagrams;
 
-	if (timeout && put_timespec64(&timeout_sys, timeout))
-		datagrams = -EFAULT;
-
-	if (timeout32 && put_old_timespec32(&timeout_sys, timeout32))
-		datagrams = -EFAULT;
+	/* The datagrams are already consumed; preserve their count on copyout. */
+	if (timeout)
+		put_timespec64(&timeout_sys, timeout);
+	if (timeout32)
+		put_old_timespec32(&timeout_sys, timeout32);
 
 	return datagrams;
 }
-- 
2.34.1

