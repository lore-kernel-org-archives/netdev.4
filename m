Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224125;
	b=ana0SDiejqbpveadq39mVwnnRVC2v79yOP1QeifLoj2AkY4rtWtVZ2hI78ccP30G2yck
	 Oe4la8rX32780CK3MdsfAsZ+i6z70o/NS9ckeODQWTZpcZV8eGGrQ/jRYE7ADsPej4h7O
	 2nW1EsuTI3u8mf4utkb71FSAe6aGoT3f2wfL2kWJansJOwn0nio/goWBwlDOcHVdY4QPM
	 k++AUH8A/bdjocj7mTy85IhS6uKwD21q8fhlwq1DeXndkJPwK+qseeOfuPquwiv8B/BFI
	 XHmafoZA5OC4N4HAKYzQR0MVx4MzaU1XuXOLKoR8UpLgKNKx4uxVov5y5jEsLWvN0Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
	b=fXq9o2ycd7n/GXUQ7Nv6jTa2xnv6nHr1lVirLU7PuCf4qkJDHWC6AVDhElJtQCQMxXkF
	 WCXdy1w/kpeqdhFSvorAe2s5ZIZoYCpMYQ/oNkeafMeJZCVaIq5bqR1db11ic44v5g1B8
	 XY7cbN2o29yghFfG72HTYQAypmR5s2xZ4TL9PsY30OZTa3nMOCf26mGktp/miyor23muu
	 9bTDIbnjToxzfSN6D31vae6iWRmYEAwsUpslkXck7I4bdtGtRvtdsMPWRt2qZSDCMl3nG
	 eM0wBy4flOUkqfWCCbZ1RpXogTfTbXFhM7X87WyhyAgx2GTHbkbSvln0Y/+g5AzWcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSn78qut;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416DC606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 18:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSn78qut
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2671822f8f.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224123; x=1798828923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
        b=zSn78qutYSihR5GNekQuoz2pjyQBAMsEEP95medcDYpO4UYSL+8pbrBGhIDpCY2c3E
         iK7baOmsqpWv7IpXnpcQv/wu+HNVaPbcvOAlwyt0zF3myMG5PUkQAL9QVM7QMAePwDVk
         4YJYSJXzs4nDZH57TgD+QNpF9T3HvB8dDvPHpqKY8dSXi7lmZHxbJ0Mc/x2Zx3bdWmQ1
         odZpKqGiuhah9q79E66ptdJbrK2jETGKfv0DadCNsHfwoKoM0uZKBc/VIJZNq+H3Dl6J
         ItxMXYl5xoKV0TdwMHNw3iOWpXZDc6o7/ti/S1v4b80QS8cClkbgt0fkK5f6/rgxaTbV
         n2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224123; x=1798828923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
        b=x0T9myKNhAyej7meZ4LJEzqDlzYPsQEIV+a9mAr7PoUcJPwa0Dfm2mYBMzGTkXYnwW
         l/cI83zIkiNGTnXzwZfj3TmBIezeZ32noiYOfaj3Zt7GrWtjcAbJy37ddo33x6j5iIuK
         ZgI1iQo1aIKXMC1JoHStLxKj5Du9hFYe+LMmUndSo/HGO2CcET/MzjdnvXR68tY+evfl
         0/g6kB1aSaQNokGN7PTkZVBMoofOJkbe6b4nW2h0hLGSAt4+vfWzCunvUTYA/d+N8EeQ
         xKldN5XiQqXIoE6aCFX8Cr6eOIurpubfSLCkqNmLOdF+gLIFPgnuJ8N3UrE3D7Siudih
         A8WA==
X-Gm-Message-State: AB4q+uFGGTcc4a/LBRKjjRlMr8BEBvppGg3TfU6uf3ZA/3u9PZnnIu+5
	0CDU9fQGVC4Hb0GEKcHNEcO/ovOFam7izqmo7VN3suPZIeZonjG2pesv5Sb3DFaAtzA=
X-Gm-Gg: AZFdTZfgGbq1+hcCA+ecfDwNhUpTPvv4Am0Ly1rAb/mFbgeySe+Qw+Zifjq61SfEs6A
	rNaIxjOd+FYVZxIb/9/muC0woLDdZbvbe4t2NYJN/s3jAa1vCnhJKq44vKC8Py80ZrP8xzFodUa
	4yCMeivx6vkW+YSumKl36N5vosOcO9Yc6nrI1XtP6bSV9cNY/g9+E21Pgo7qtT0ryJGn06zpcqp
	Rgh8o5dcdAfb/3bUOPgWEV/MC3faT+tAYmAUmCr61Z7B01gL4Kn0stWw+1Ephg3grjaVESFN4wr
	AKV7WOZbqVrIjGoDLS/4azI+4mPP+ljXn15eBE0x4OHl6SioTJ4iRW62yx8+Ha2qB0yzHvdGI2g
	HYnwoAtpDxtWPVjHqzrjQO6LJp04vKCL3K1drizLBE4gATxJpcAriePAxmdoLIZwfdZH0oyQOy7
	FbmY6n/vBNKPQZqzBGpiOVeQQf9NfjcjmqPDihsxrz5i5NUqFSY8pVnNEVctnAfYaRhLrgI+xye
	WHRxTzxaxH2N+w+fv3SAMfaWL6N1Ngj4jenpKQBGkzy/jVSYfIO7jkW+KVjYOGmqfE5QFHCg5ml
	7L1IXLhFFTWoXvhC7kZ8IMtqH0B40r41lIcjFQa8Sk9l9mQJT7wpBDjQQIdHCNwI065Ik28Pug+
	M8CElgRVfesZCZt2qSfj3v5Xv2wuOUngJ1JDDtyAt8+MqaCRIs4I9J/k=
X-Received: by 2002:a05:6000:288f:b0:4ef:bb36:7f8e with SMTP id ffacd0b85a97d-4f00e1e80c8mr20835727f8f.57.1798224122544;
        Fri, 25 Dec 2026 10:42:02 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:42:02 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 1/2] tls: push pending open record on close
Date: Fri, 25 Dec 2026 19:41:42 +0100
Message-ID: <20261225184143.1976951-2-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225184143.1976951-1-bohdaq@gmail.com>
References: <20261225184143.1976951-1-bohdaq@gmail.com>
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

Data written with MSG_MORE sits in an open TLS record until the next
write without MSG_MORE. If the socket is closed before that, the record
is freed and the data is silently lost, while plain TCP sends whatever
was queued before the FIN:

  send(fd, "head", 4, 0);
  send(fd, "tail", 4, MSG_MORE);
  close(fd);

Over plain TCP the peer receives "headtail"; with kTLS TX set up on fd
it receives only "head", for TLS 1.2 and 1.3 and all ciphers. The
close_unsent selftest added in the next patch is the complete
reproducer.

Applications that end the session with a close_notify alert are not
affected: sending the alert through the record type cmsg flushes the
open record first. Closing without close_notify, as on error and abort
paths, loses the queued data.

Before commit 9354544cbccf ("net/tls: fix page double free on TX
cleanup"), close pushed the open record (with flags 0) unless waiting
for a pending writer or pushing a partially sent record failed. That
commit removed tls_complete_pending_work() to stop freeing partial
records twice, and in rewriting the condition inverted it: the open
record is now pushed only when a writer was pending, so not in the
common case.

Push the open record again unless waiting for a pending writer fails.
Use MSG_DONTWAIT so the push itself doesn't block close() on a full
send buffer, and MSG_NOSIGNAL so close() doesn't raise SIGPIPE. Skip
the push on sockets with an error or already shut down for writing.
If the send buffer is full the record may still be lost or cut short
before the FIN, as the peer would see on an unclean close today.

shutdown(SHUT_WR) drops the open record the same way; tls has no
->shutdown hook, which is left for a separate change.

Found by reading the kTLS TX code with an AI coding assistant while
comparing its behaviour with plain TCP, and confirmed with the
reproducer on unmodified 6.8 and net kernels; no kernel
modification was needed to reproduce it. The pre-2019 behaviour is
from reading the code, not from running an old kernel.

Tested on net with the reproducer and the new close_unsent selftest
(fails before, passes after), and with the full tls selftest on a
KASAN, lockdep and kmemleak kernel, including close() with a full send
buffer, after a peer reset and with SO_LINGER 0: no reports, no
SIGPIPE, close() does not block. Not tested: the device offload path
(no hardware) and async crypto.

Backports to kernels before commit 79511603a65b ("tls: remove dead
sockmap (psock) handling from the SW path") run the psock verdict in
this push, which may drop and retake the socket lock; that path now
runs on close and should be checked there.

Fixes: 9354544cbccf ("net/tls: fix page double free on TX cleanup")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 net/tls/tls_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index 002cc5613bd1..12909a91c506 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -336,9 +336,15 @@ void tls_ctx_free(struct sock *sk, struct tls_context *ctx)
 static void tls_sk_proto_cleanup(struct sock *sk,
 				 struct tls_context *ctx, long timeo)
 {
+	bool push = !sk->sk_err && !(sk->sk_shutdown & SEND_SHUTDOWN);
+
 	if (unlikely(sk->sk_write_pending) &&
-	    !wait_on_pending_writer(sk, &timeo))
-		tls_handle_open_record(sk, 0);
+	    wait_on_pending_writer(sk, &timeo))
+		push = false;
+
+	/* Send data queued with MSG_MORE, as TCP does on close */
+	if (push)
+		tls_handle_open_record(sk, MSG_DONTWAIT | MSG_NOSIGNAL);
 
 	/* We need these for tls_sw_fallback handling of other packets */
 	if (ctx->tx_conf == TLS_SW) {
-- 
2.43.0

