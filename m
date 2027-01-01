Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822579;
	b=mhQKAnHilQ+G1+asLh6mUeTZrWy1uMpHbgoVIHvQXDZMscxZyyRsGHc1BS9yvR7jMPog
	 LBM909aJxDyAmO85vNUka3JTycJV5KivhGBWmYOld4Ht+JcO07DrTLFRKBzFd3Zq7qvio
	 FSRDPl6NfbZdTUBIZ0rAvqw/LHKoI+V8ITua6iZ7FImZzeqTWOLvXFCzQ4+Jnm763Lu3J
	 u7bIKAhXOgfVSAe7WSiAXe5p+V2C/f9iL1uNJF5i1wMg6bmWkO1MTi/wjqNfs+hSoHy9C
	 7TPgd57ke33HOyObW2/PEYvRrHjs0QGmAWliuWlz5WK0/czj8fl1sMwznN2C2mI3fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
	b=fFx6oGC2LUDydrSCMvGCY+H0cmJooumV3wn41HRVKL0pc7A81VPBC0cl85Kn5pX6YT+p
	 DwuaTfXTC/If07s0osN7mY12TKsorsAzRO+DGAPWADPi3WCPfGwDyPXe54ahUq6dVclVH
	 QaWepjVrqn7zg6PW14BIhHphAOSxEP10dK7nXQKa3p6Xjn/6a+46ANTefp/nu60TMWX9h
	 UOmDCEzAjyQbO9+gRlgev4B4G+o1zuhv2B0KLO5ksWOr1AphbJcwKwSjW4MEgxDl1J1yM
	 kC6FlVQ9PyZn53hdzqHEbT5lj5D4woQK2tvt3LmtY2NX76RDMSFT0/p2xczdecS0MsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuuFoeQW;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE73606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 16:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE73606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuuFoeQW
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f843a0e381so21561305ad.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 08:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822578; x=1799427378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
        b=MuuFoeQWcKqhpFVYofVmJpLBSsmyiLobRrIEQ1TW4jD1/Nsfxoow07PKv0J39o/Z11
         eME1zzM0Co+kByX/hKiyFyjel70yhfv/KdiU23RM66wVxMpjPg3kWPleJ2fOcz5cBkb4
         OtbpRlcfFYldS/tlzw7W1Mw0OZ51fZt7O9++p19S9ak5u7qzoMTvkfMSk9BavRrxcQnF
         bqQmN8+BqsLlqgoEKBuf26/He5oaEP5k2309nHEjPc+RrFf8ZyG8tABt4sO8yQ2hFGlQ
         hnkzxdr/UDAq+XBdotiRgpgXHEHpKBq+xYd6HsZct0w+FxBY3ZTmSSqZg/uPXSyiHZmq
         JuJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822578; x=1799427378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
        b=TPGhZSSn88zZ/wPq4QlXmaIRM4eyN3YIWW7JnA3Ml57p92uUGM2fcsOzktfIaMZCd2
         vc8PjYQdu/pN0wM7cjiioSE6M/qH8ZaELFqZ9TqmnmxSAV4XVC2zgLGlQi8WRYaexr0g
         3P5UIf5gx36CCNg95C1vQQiDqH+68Du1tjkqhsLNQX8R5r6k6LWr9ZjE0/KKBbRAQ6IC
         F8+uDubyxKOEW+/oUGfC1FMiIUpoC9DtlrFZq0UVfL3Id6jjOmZSspIKk6zmeo1lopuZ
         QPjumEAP1+52zyAu2AjfkEux5KKCRMyKWnKYlTUA7CUcEZOCDs4wxiXeo5MV45n2air3
         La2Q==
X-Forwarded-Encrypted: i=1; AL+hErFzbIBq66bjqLeGzcgL0BzV0tQijhCoZR40I3ZUutJapeDpE7mXgv7DbYortX39NK4Q+ycC8Y4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF34kejlYiyddpy++btKWU4jtiDDcRfC7W8DOs4iabAPwebMF2k
	tcLAQSQJeOwQ+qmYFNqbbPAnOATPBe1CZKt1RtarDli59MhNflpWP7ti
X-Gm-Gg: AZFdTZfSmNLF+UbLFKmg/74X4F1UeTjtBRQyMJePOqbjemuZ0dZckxtaK4aomdk142G
	Qoo+yA+asaqxIGytr/pdubIfUNucj+cg8528alqRuZqeOg0Nlz8QwUwAiemBaawhdCSyh5VzTxM
	3eOJd1ji+QfPQoSi+injepdMd5TCOPtrAzevU2YOja8oonIdvRNngkOO8Mq4gGTsR2e9D6aq55L
	tnY7GmWkSJkFc+0IWbZ6xuTaQBM/qvDP10wYtovTRgdVV9BQVpaUA6clE+qS1DW2PVMfbMTxZSA
	TnXptF2UftSsE3vn5zxuOa4cfp/UU8Bj9KSjjRhXegGKzqBnl5azxDz/wqUliF+o0xjfa1xPiep
	rJUAD9Rmpnz2WC2I2YE9+ag9MyeX2VaHzy5SwoqN/d03ZDbP8BXne5WnRDg03redAKiAboxXe4r
	dp7bnLzFT+pQRLmHIUVQLrKWQhWjQBazZP7/jQ/3HwgGOLN2uUy1r7lFbTIOvXNuGxzC3fR6IxR
	ruWKrcS8Aenhp1dNUHDDAE3ZVzBU6S3J/pa2nX+W4TQR3XyvLPENcHHA3RoCrFcZN2kzXxRlt8w
	r6ETT1hfKQtXLFy9kz3397k/1h8xRHKorMWhNV/P+npbjhmB1jq/7Z87Bzki
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr288231675ad.38.1798822577781;
        Fri, 01 Jan 2027 08:56:17 -0800 (PST)
Received: from ubuntu-a.localdomain ([39.118.158.168])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm90405155ad.58.2027.01.01.08.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:56:17 -0800 (PST)
From: Kiwon Lee <kwl3434@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	Kiwon Lee <kwl3434@gmail.com>
Subject: [PATCH bpf] bpf, sockmap: detach psock->cork before tcp_bpf_push()
Date: Sat,  2 Jan 2027 01:56:00 +0900
Message-ID: <20270101165600.320772-1-kwl3434@gmail.com>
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

In tcp_bpf_send_verdict(), the __SK_REDIRECT branch detaches psock->cork
before dropping the socket lock, and later either restores any remaining
bytes to psock->cork or frees the detached cork, as done in
commit 815cfc482e63 ("bpf, sockmap: Check that the redirected message is
the cork") and commit 13c41b87e4a7 ("bpf, sockmap: Keep the rest of the
cork after a redirect").

However, the __SK_PASS branch calls tcp_bpf_push() while leaving
psock->cork attached.  Because tcp_bpf_push() calls tcp_sendmsg_locked(),
which can sleep in sk_stream_wait_memory() and temporarily release and
reacquire the socket lock, another thread calling sendmsg() on the same
socket can grab the same psock->cork concurrently:

  Thread 1 (__SK_PASS)               Thread 2 (concurrent sendmsg)
  ------------------------------     ----------------------------------
  msg = psock->cork
  tcp_bpf_push(sk, msg, ...)
    tcp_sendmsg_locked()
      sk_stream_wait_memory()
        release_sock(sk)             lock_sock(sk)
                                     msg_tx = psock->cork
                                     __SK_REDIRECT:
                                       psock->cork = NULL
                                       tcp_bpf_sendmsg_redir(..., msg)
                                       sk_msg_free(sk, msg)
                                       kfree(msg)
                                     release_sock(sk)
        lock_sock(sk)
    reads/updates freed msg -> slab-use-after-free / page Oops

Fix this by detaching psock->cork in the __SK_PASS branch when
psock->cork == msg before calling tcp_bpf_push(), matching __SK_REDIRECT.
On error, free the detached cork after sk_msg_free().  On success,
reattach it to psock->cork if unsent bytes remain and no other thread
installed a new cork; otherwise free any remaining data and kfree(msg).

Discovery and runtime verification:
This issue was found via LLM-assisted code audit followed by manual
locking and object-lifetime inspection of net/ipv4/tcp_bpf.c.  It was
reproduced and verified at runtime in a local QEMU VM running mainline
(7.4.0+) with CONFIG_BPF_SYSCALL=y, CONFIG_NET_SOCK_MSG=y, and
CONFIG_KASAN=y, using a BPF_PROG_TYPE_SK_MSG sockmap program
(SK_PASS -> SK_PASS -> SK_REDIRECT) and two threads calling sendmsg() on
the same corked TCP socket.  Because the natural sk_stream_wait_memory()
race window is narrow, a temporary release_sock() / msleep(100) /
lock_sock() delay was inserted before tcp_sendmsg_locked() in
tcp_bpf_push() during testing to widen that existing lock-free window
(and removed afterward).

Observed on the unpatched kernel (preceded by a WARN in
skb_splice_from_iter and followed by a page-fault Oops in __sk_msg_free):

  BUG: KASAN: slab-use-after-free in tcp_bpf_push+0x90b/0xb20
  Read of size 4 at addr ffff888004f9400c by task tcp_bpf_repro/64
  Call Trace:
   tcp_bpf_push+0x90b/0xb20
   tcp_bpf_sendmsg+0x83c/0x1e90
   __sys_sendto+0x34d/0x3e0
  Allocated by task 62:
   __kmalloc_cache_noprof+0x249/0x5e0
   tcp_bpf_sendmsg+0x1709/0x1e90
  Freed by task 65:
   kfree+0x30c/0x540
   tcp_bpf_sendmsg+0xe34/0x1e90
  The buggy address belongs to the object at ffff888004f94000
   which belongs to the cache kmalloc-1k of size 1024
  The buggy address is located 12 bytes inside of
   freed 1024-byte region [ffff888004f94000, ffff888004f94400)

On the patched kernel, both the same widened-window test and the
uninstrumented run completed cleanly with zero KASAN reports, warnings,
or Oopses.

Fixes: 604326b41a6f ("bpf, sockmap: convert to generic sk_msg interface")
Signed-off-by: Kiwon Lee <kwl3434@gmail.com>
---
 net/ipv4/tcp_bpf.c |   25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef..c9a63ae279 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -488,6 +488,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		/* The push may sleep without the socket lock, and it may fail */
 		if (!psock->apply_bytes)
 			psock->eval = __SK_NONE;
+		/*
+		 * Another thread can access or free psock->cork while
+		 * tcp_bpf_push() sleeps without the socket lock.
+		 */
+		if (psock->cork == msg) {
+			cork = true;
+			psock->cork = NULL;
+		}
 		origsize = msg->sg.size;
 		ret = tcp_bpf_push(sk, msg, tosend, flags, true);
 		if (unlikely(ret)) {
@@ -502,9 +510,26 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 				}
 			}
 			*copied -= sk_msg_free(sk, msg);
+			if (cork) {
+				kfree(msg);
+				msg = NULL;
+			}
 			break;
 		}
 		sk_msg_apply_bytes(psock, tosend);
+		/*
+		 * The verdict was for tosend bytes. The rest goes back, unless
+		 * another thread made a new cork while the lock was released.
+		 */
+		if (cork && msg->sg.size && !psock->cork) {
+			psock->cork = msg;
+			cork = false;
+		}
+		if (cork) {
+			sk_msg_free(sk, msg);
+			kfree(msg);
+			msg = NULL;
+		}
 		break;
 	case __SK_REDIRECT:
 		redir_ingress = psock->redir_ingress;
-- 
2.43.0
