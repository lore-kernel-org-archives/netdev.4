Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654640;
	b=oI9cCDzlNmGjUwl38LDXtSCOUj94c116Y/Yhbp+SFY8S/jiK42iJ2/sfbgc1I5GbcvS5
	 GLjwmuYb7GsAhE690vvgLT/YiQtkEtdPvWUmFdb+8oty8NOPB7Ocb4yxM3lFZl9Vz4zCf
	 nlOATt3FLJqqsrEgT8vDjkutH3buG0YDizY+X6vEZ3QE+6WXqGKCHdJUT64151Xl/zRZn
	 NviN27szpgr+xdEyapXk4Vf+oL0YccQsoZLUR59kuL4rVEKyZeAHXgDiBXpwiYAXrzFWq
	 I7qAas74m3NnzcAcHN9Eb9pFZwaJzsn+Nv4IkMEzvFeVAuNhqh1pKsClbfXwDLQSr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GPEqLCTFdr7aSQuo0jEC1Y6ESOK5X0/QXW9EsHFYsms=;
	b=sBuEmBU0P+yJFksy/uAnJRYtOfTzcTFN6nrlwRCzfNHk2AZ8pTcbs+Yqy+8NbQJJ/XWu
	 X0/8RsC4Nc5te+I2eDg/UNPV6gsS2mTiNt6z50v4xL06Fre7kDwQWnRypwC1JcW6TKJzI
	 lz9bwP6HrKgar8nzHk57vMIxszDa4dxaSCGCdEBc17YJHCaQgaoF/HwrC47OZGkZ73oXr
	 KoCDT4PNYSX5WFdU3Ij+uVWOYN4G07MpizR3MIt0dIMTRp4OOX+kwWvg/0lwphWqgpzKN
	 KE0nlyOwlH1sULncgBIluC0oSpAlF4I+QczqZ0OOtoukqg6+DEQTYpvf3awOUXBYWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwZM8ou2;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C51606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwZM8ou2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=GP
	EqLCTFdr7aSQuo0jEC1Y6ESOK5X0/QXW9EsHFYsms=; b=CwZM8ou2jAggrJxHxR
	kVBQ1NKD396030ar6QpoGPmsh92rZEjDJRZxBTje4YhcCqEBj15wXdoidrxayEx3
	03ipmaQq0lfMzd29G2HX4E6XedPjJ8kemrRaSNJyIfc+bsxJmdDPQGe/uJHhW8I9
	djbYSVoOi0gZsimP13XUObBqo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDX3yQAxhZrd+NWNA--.23263S2;
	Mon, 07 Dec 2026 22:43:13 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: edumazet@kernel.org,
	kuniyu@google.com,
	pabeni@redhat.com,
	willemb@google.com
Cc: davem@davemloft.net,
	kuba@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH] net: sendmmsg should count messages before copyout
Date: Mon,  7 Dec 2026 14:43:12 +0000
Message-Id: <20261207144312.4092480-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDX3yQAxhZrd+NWNA--.23263S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr47tF4Duw4UAr4fJF47urg_yoW5CrWkpr
	Z8tFy5Kr1rtFyUZanIgF4IqFyfur1Ikw1UG3yUJw10vwsxJFn3ArW0kr1rtFWUtrn5GrWS
	v3yqga4YgF4DXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7SdDUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AISIGsWxgKJ9gAA3m

Hello,

__sys_sendmmsg() increments datagrams only after writing the successful
message length back to userspace. If that put_user() faults, the datagram has
already been sent but datagrams remains zero, so the syscall returns -EFAULT.
The compat and native paths have the same ordering.

Count the message as soon as ___sys_sendmsg() succeeds, before the output
writeback. This preserves the sendmmsg() rule that an error is returned only
when no datagrams were sent.

The unprivileged AF_UNIX datagram reproducer places msg_len on a PROT_NONE
page. On the unmodified kernel, sendmmsg() returns -1/EFAULT while the peer
receives the datagram. With the patch, it returns 1 and the peer still receives
the datagram. Writable-output, invalid-input, and invalid-payload controls
behave as expected. The patched-kernel harness labels the positive case
NOT_OBSERVED and exits nonzero because its assertion expects the bug; the
return value and peer receive are the fixed behavior.

The Gist contains the reproducer, initramfs builder, kernel configuration, and
baseline/patched console output. The staged initramfs was rebuilt and rerun
after fixing its root-directory permissions; the unprivileged reproducer then
completed with all controls passing.

HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
git tree:       e278a1c710c228a94d5da930ac0404597987c57e
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           QEMU emulator version 6.2.0

Gist: https://gist.github.com/shaos26/781b3e555e8339484c85860a8d2197ca
PoC: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/26b502efa431555b37c3a9ab1831792a589a46cd/poc.c
Console output: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/ce97447120eba1b60cb22467229bd2e2b5bfc3ac/console-output.txt
Kernel config: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Thanks,
Shawn Shao

Fixes: 228e548e6020 ("net: Add sendmmsg socket system call")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
net/socket.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/socket.c b/net/socket.c
index 08658a9b8065d..d54ebcd525523 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -2853,6 +2853,7 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
 					     &msg_sys, flags, &used_address, MSG_EOR);
 			if (err < 0)
 				break;
+			++datagrams;
 			err = put_user(err, &compat_entry->msg_len);
 			++compat_entry;
 		} else {
@@ -2861,13 +2862,13 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
 					     &msg_sys, flags, &used_address, MSG_EOR);
 			if (err < 0)
 				break;
+			++datagrams;
 			err = put_user(err, &entry->msg_len);
 			++entry;
 		}
 
 		if (err)
 			break;
-		++datagrams;
 		if (msg_data_left(&msg_sys))
 			break;
 		cond_resched();
-- 
2.34.1

