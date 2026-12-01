Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107299;
	b=j9QvRd+b+zE6vMX+hp9s3eN3cUkhzv1T2bEgkM9MCjTFhjD7WicoaojvYvxzO9omQADg
	 C9OQ4tMwKiPs8Vsd0Rzq5X+A9K2HpjDcek/eyt7nSlyI3TbbjdNPM0lsaBv71ziKQXZTu
	 01/IkCFT7jKzQnFQauFeogLsbfCCSxA3Lro0deOxdtmBrV3VsP7pM4GULWE0dLhHoVt0J
	 wPat16GMtfyxTa/SYI7Q7mTNHcU2xR5wmzys3WujA3ID9rTg68/mN3RVKrjDPKT80V96s
	 PZAgtGjwXFdqqhIDYErLe35B1YDDptVMQzSJx2ezn7aeC5KJLHS/AxavPFa/NGUEQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qnJRenLIGItsud48PxJZI+XLOkaYRtTxla+5dojCGiQ=;
	b=njKAewURJjSmR3ksU3t0kEXJ6Mo27EWLYk3e5NxJsySXZDZh/JLGdZJKMfjGyZ0nMnCP
	 9Em9x+xC2sa266lOTPQZmYD0/00G/1YZIZChTfvsCvpYpPXtaVNKrUnHIrYg9r8rpa1Jm
	 U/+XzFKx9epqN55YawijOQvC1Tn3mKF5WtrlZiRxZjZ0dp6pIc9JuBODT3skaxvsioh11
	 Ajqo+25PosD8AeZ1ijPCX0Zb6YgETEBXT/ry1CSvK1yG7vC+/fvHNGHAAswtYFvIWxBXQ
	 4mA3lQllsRBHoeZaQPQp4w8ZGN20dxDBNc74+zlkLpCJokDDSwvglMvXsJmoeLFL//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FRDBW7w5;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD82606A331
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD82606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FRDBW7w5
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so7177667f8f.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796107297; x=1796712097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnJRenLIGItsud48PxJZI+XLOkaYRtTxla+5dojCGiQ=;
        b=FRDBW7w5abal+x7WBDN0CucwOOpJjvB/M+r01f2rpAAIPGRp88k+OJro04jMndRJtV
         ODtSydKLRZcCLjyE8gEKewRHwe24idJqTOvGbYjFglowz0TIaIhgDzQEfnTcYATHgwWu
         Ne6YG7uGdWpJNNYWBm+1bSiJ0+olQqP4aLtbf+E7hCcBf+QvzzRPIC65AYVD5/x0Fs8X
         IJb9p1u5skdzgG7g+CIhEeLD/t+iRntbGIXNOdRIDyKn1Bq21lQdCh07v3J1h0L+/t/b
         4APsCHmU/tnkTbrJOkrOv+8ajc+nF0MAFEkPYQXTPqu7ipnJGmgF6YqIs2639ROGS/Og
         RU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107297; x=1796712097;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnJRenLIGItsud48PxJZI+XLOkaYRtTxla+5dojCGiQ=;
        b=FANrwkULrFJFfFdvwEZSVEuZIeiSH6QYxH7+l3HmdjroofYFMrT/n+YTZRwVu0Migq
         2LBCplBngX6oRWq5FZcQ5V3uvXKnHVUnar6rsp3vvimWWWkd3lA9rfJSvzB0tkyPYJwM
         bKxlToeapiB43JBm/2mA4wTs3m5P9spa26HL7NuxyYoN7GnBu5GbQ1RD/6nDXWSxNaa1
         PdwQoCDjxnFxKzlPyqiRxtbNyjzA8mypZ001jMr0H9kqQXDthL5Uvb3AHxRFEuYOucD0
         k3VIinYMT3wLxD3lS0PPQt5iRcvglgtpwTiBffl/xIzFyyiPCvK3YZM7wTcensNyljC4
         63Pw==
X-Forwarded-Encrypted: i=1; AL+hErFTgEqaTdmCuHeIcVjmqAjkhPIVp/EmoW3Z/UatWqTfLSSOGiQaIjQzBVTVd5mVGZw8mk8wER4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IUD0UshfHRMEmuj7B0mqJ2xVE4M3SDhUY526nbkRAOlpfKKkC
	qVdInCZqJDkXh0l3ZXvqWxP3WYC9Y6i+7w1TvDx6dasWJmrsJ+nmZNWCEzDzH9j+z6M=
X-Gm-Gg: AZFdTZfIAjkxVoyETAIWigkKqwxTp+d6Uz5r9wacl+ITY6LzmB/kLHksUL2eDWfeZ8E
	cRHWHzpRTE/JQKWdwYCV2gTOSENdTpxTwvPFe0tVsbtFTUxr4fnpWYAr5RXDorPvVD9ILUCZ28H
	v2+EepZjvTIvmjgRf5MbsQr6WuIdN/9MRR0snfzNYadIsCu55wSz5cbpJMhPUoA3nuK5sVmDYvW
	I/iGj5TyjV2xsFo4sOg68NFFCv+jqEp10eDMPjb/6vhPKmsIRI3nE4wBLOsDyONbVYgHzr5nIDx
	Bq9ApNmxAejtSB4i69WYXnXFWCTnwiOGq56iKN0E176X++W0r4MLisCXQEIrb7X4Rz76h/X7k4B
	ZPEuL3vJ+u+728NboCe1kqcN8s8pTnMceRWbzlKBP3Tz55Wh6P2uOblkxrHBH1L5XmaBe7tl6a+
	maRhLCfQBJfqCZZBuLy0YpBg6ZGoY4N4GFUR7HA3ALTAKQzmngBZLZKb6Zv9YfnGewaCE6/roDc
	oVaBegN3gYTPglN2m75IfwupX/XackUpXy5ZvHX+FgVxgjUchsVzFZknFN4erPY96uEGf4cW6Vt
	QNAbgLHYmQqLxHc+UE8qycje
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr707318705e9.5.1796107297659;
        Mon, 30 Nov 2026 22:41:37 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1557455165e9.14.2026.11.30.22.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:41:37 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: =?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <remi@remlab.net>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>
Subject: [PATCH net v2] phonet: do not autobind a socket to port 0
Date: Tue,  1 Dec 2026 07:40:39 +0100
Message-ID: <20261201064121.2113989-1-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261119122127.1708071-1-amisiurov@cloudlinux.com>
References: <20261119122127.1708071-1-amisiurov@cloudlinux.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=y
Content-Transfer-Encoding: 8bit

pn_sock_get_port() walks the local port range to pick a free port for an
autobinding socket. net.phonet.local_port_range may start at 0 because the
sysctl lower bound is 0, so the very first candidate can be port 0.

For port 0 pn_find_sock_by_sa() falls back to matching by resource and
usually returns NULL, so port 0 is accepted. The socket then gets
pn->sobject = pn_object(0, 0) == 0 and is hashed into bucket 0. The next
lookup that walks bucket 0 -- another autobind, the same socket's next
sendmsg, or an incoming packet to an object whose low nibble is 0 -- hits
BUG_ON(!pn->sobject) in pn_find_sock_by_sa():

  kernel BUG at net/phonet/socket.c:77!
  Oops: invalid opcode: 0000 [#1] PREEMPT SMP KASAN
  CPU: 1 PID: 6883 Comm: phonet_bug
  RIP: 0010:pn_find_sock_by_sa+0x3a9/0x590 [phonet]
  Call Trace:
   pn_sock_get_port+0x1da/0x4b0 [phonet]
   pn_socket_bind+0x312/0x580 [phonet]
   pn_socket_autobind+0xaf/0x160 [phonet]
   pn_socket_sendmsg+0x4b/0xe0 [phonet]
   __sock_sendmsg+0x1ab/0x200
   __sys_sendto+0x1eb/0x300
   __x64_sys_sendto+0xe8/0x1d0
   do_syscall_64+0x102/0x2d0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

It is deterministic once net.phonet.local_port_range is configured to
include port 0. Skip port 0 when searching for a free port; 0 is reserved
for the unbound state and must never be handed out.

Fixes: 87ab4e20b445 ("Phonet: proc interface for port range")
Acked-by: Rémi Denis-Courmont <courmisch@gmail.com>
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
v2:
 - correct the Fixes tag: the real introducer is 87ab4e20b445, which made
   the port range configurable with a lower bound of 0; the previous tag
   5b0c911bcdbd was a later, unrelated change (Sashiko AI review).
 - drop the inaccurate "unprivileged" wording -- opening an AF_PHONET
   socket requires CAP_SYS_ADMIN (Sashiko AI review).
 - the sysctl still accepting a lower bound of 0 is left to a separate
   patch; this one keeps the allocator-side fix.
v1: https://lore.kernel.org/all/20261119122127.1708071-1-amisiurov@cloudlinux.com/

Found during a review of the CVE-2026-53292 backport.

Reproduced on debian13 6.12.88 (CONFIG_PHONET):
set net.phonet.local_port_range to "0 0", then send on an unbound AF_PHONET
SOCK_DGRAM socket so it autobinds -> the port-0 BUG above. With this patch
the same sequence no longer crashes.

 net/phonet/socket.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/phonet/socket.c b/net/phonet/socket.c
--- a/net/phonet/socket.c
+++ b/net/phonet/socket.c
@@ -490,6 +490,8 @@
 			port_cur++;
 			if (port_cur < pmin || port_cur > pmax)
 				port_cur = pmin;
+			if (!port_cur)
+				continue;

 			pn_sockaddr_set_port(&try_sa, port_cur);
 			tmpsk = pn_find_sock_by_sa(net, &try_sa);
