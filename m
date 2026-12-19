Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707764;
	b=NDalxgY+Raa9iaufPly6miyU85GxgWRxqDDOArj/zdMMrKZUGQSk9gHFlE5PeBGITH4Q
	 Kw9lzxywDuuVoiQgVbqlY2bJR4A5dkfh11QJmmZMQzu9eBn+/QRGZuhFqkjDUw4IynnGk
	 i/pSREPWcbXzEyhoDa5TCV7NvqgdYQHEUZOm2TsF+eJVVrxd9T53QMJoI9emZVU4tt5LM
	 /qsqGQ1BJsiTwUGp83XhEHZPCzTGcZfWkUwRwoyUobRnEEjC0x18aJQQHkwVqSS1URi1m
	 VhsQY0VtFGj1qaYlanoucD5D1Sj6ZTKsrgc5rGq6rJ9QhsLqQf9OEAQJIFcsGbfc7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
	b=JhMHtEZy+T4a2vLZFoJvzAyZqeE45ETOUb/Z+xnOBYVOaQ5Te0fBqYvYgwvfEzRWeeKN
	 YrXnhSzJXir6GWEe28+xJVA5XROdk9DW/1HpV/NJVNxFxmgAxBn++5jCmRRYIorTkRPVK
	 yYDkQbuR7RlxB4jbP26owhpnZx0/7R0y5zgz8U9qZj7dltqMrc02EFBNNQYEIC9EJlTVw
	 BN1ItZcYIcolf/MJyenfMav1i60HDf3cr5jRrxIt4jnJIC0qVjKxP2mhgq+NCU3YtlehX
	 HC/hM7/7XlFMSD2IFdrALvCV+YQZQUxkAwRiEZn5W509N31aK3Gd/a6twat9logNgxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnn2Us2K;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55274606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55274606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnn2Us2K
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92472350cfcso378946d6.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707762; x=1798312562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
        b=pnn2Us2K4QxsatPO7wTBGxcR4rsiFQQ9w94l1goYnRhc98R5SC3mUBl36iPajpar8e
         tMZlmKb7E0UNWGNiAfFMsdhUXBvrQJmwExJx5iolZJNuxC+ijW9YIG4ksQGnqxlnRTCS
         7f6JkJkMbUnD+o2m1eqlnLwLnCEsT0HiKhYJOR4XoCvabJtPHUATLXvPV9mgaq151Uue
         8mHGx28rzDH2q7VY9a9/GhzPbT5gQfRF5FY5IgWq3JCWcU4yBODpp4EpeVnHuJZKBRW0
         ZjLBAe4w0OtVSi3w+1RNrKqGqNtwfeLExF23QMEWgYYG+mfIqGKMgIFMBh0UjVn0nNjf
         6xvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707762; x=1798312562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
        b=qrlHGtO3+RyDQWK0UvWj6EjkI3OXZFiG9ItpyanGSS/ZgXe3Zi3GzqPvzN3GgWo9jh
         eApbjynq39n9pw60s5CsSYA8HqYYBSMFSN+iT0TfMy0ZMmPLtxkvLuzzOp2PVTJWlQgZ
         tM3gAKxRpVQi8+i4V8lau+U5Q5laEauj3UzbPuhTyiLRAdx/TL4oyAomUMwSnouRTlfG
         G9ItapjAZr5XxxGPVSth1Z30xUf6BWh/P67/BALsruG5356L0v1GoPyj2mTa1HkAODrL
         +277ENMQWRGN5T7n8g4xfzx7o1DAAfOSxrKOLH2eIjIDeZjqkqCDq9SRuZlKQU9ymeSE
         xwow==
X-Forwarded-Encrypted: i=1; AL+hErF6L2X9r5Hd3aCXEdguGOZ6rRAb4r4a7uwkoAwu2MQsvjv+fMnXUwaQQJW+d2W4vaAXstm9IB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBrZl/P+fH9PvYfYclH1kMRpUxQ7GtxYbxOrRprHebtovrFqId
	fZk6Phxeja91nqLSgo4ipPoCbsAgOWXLku9xGZYuFPlMsF6S1Y4McEptGcSVfvDl3mpP
X-Gm-Gg: AZFdTZfk2G8Fj/5da9lZAwzQH8kZFTVjfU6YHba6BZPvJR8zt939gJtSxNJ2vGTMtyR
	8XV0uBREYK/EBau+l+8WN1QNUvNBBQLapCPzPNMPtfoVO+/NDkcRAvSfHzY8vfnKwZk1CxjiMT7
	I9dEN4JoOHHSLtcAbuUQNbBGdb/MpOIMVGSSoBuNhyYqJ3MeUpLFB/n4QqcNxCJBJ1WgqcBpyTO
	thz8GKW1TbB+1K3v6jC+MoF1EwQ6oNhSNr1B13O20nUfZd+wNor+g0sY92TNJaD5tdcabbr8rck
	CMQGuTra7IgStzvZn6kyKAgsR7NWGTV6dNhEmiwtV/bP2mII8mBlMqMrVLGMoF40eIOCxDVRqg1
	6mlKkML4VHyog1xEzeXjwFWfUOrftp86GeBCoMms/glD+ifkZJC9ku82nixVdBu7L5Fmp5b/9SH
	Q+dZ04KlzjM3lFEoLipR9eTrbPtBQksCYp2s/XrIKj4QruNfLHTl9ySelsofWSKtIHJ0TNQMbi3
	6D//2mJNJLRR32cJIcxsREL4x61zOCbVJa47hVnuyyVou0044vHnfJr3OPQYY9opS3P08qErv0P
	dfmSMQCcjGov2QoStSbz3/WNnPGCaQ9jVgltW8TF+llZXKnH31NoUw==
X-Received: by 2002:a05:620a:a883:20b0:94b:7909:b201 with SMTP id af79cd13be357-951e0a9d427mr403687585a.4.1797707762137;
        Sat, 19 Dec 2026 11:16:02 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm110981985a.31.2026.12.19.11.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:01 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Kent Overstreet <kent.overstreet@gmail.com>,
	Wyatt Feng <bronzed_45_vested@icloud.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] sctp: clear stale outbound stream state on shrink
Date: Sat, 19 Dec 2026 19:16:00 +0000
Message-ID: <20261219191600.90451-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
or when a denied ADD_OUT_STREAMS request is rolled back in
sctp_process_strreset_resp() -- two pieces of stale per-stream state
remain behind:

1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
   stream->outcnt no longer frees or zeroes the removed struct
   sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
   during initial setup retain state == SCTP_STREAM_OPEN as well as any
   mid/mid_uo sequence numbers (affecting both standard DATA and
   interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
   those slots as already open before the peer confirms the request,
   allowing DATA chunks to be transmitted on unconfirmed streams and,
   for non-interleaved associations (!peer.intl_capable), setting
   stream->out_curr to one of those streams when a fragmented message
   is partially transmitted.

2. sctp_stream_outq_migrate() drops unsent DATA chunks for sid >= outcnt
   via sctp_stream_shrink_out() (without calling sctp_sched_dequeue_done())
   and frees/clears their per-stream ext via sctp_stream_free_ext(), but
   never clears stream->out_curr.  If stream->out_curr pointed to a
   removed stream, the next outbound dequeue with a non-empty
   out_chunk_list on any stream scheduler (FCFS, RR, PRIO, FC, WFQ)
   dereferences the stale stream->out_curr->ext, leading to a NULL
   pointer dereference or, if a fresh empty ext is later allocated for
   that sid, treating the empty ext->outq list head as a struct
   sctp_chunk (list_del corruption).

Fix both as a single logical teardown step in sctp_stream_outq_migrate()
for removed streams (sid >= outcnt): clear stream->out_curr if it points
to the removed stream, free its ext, and zero the struct sctp_stream_out
entry so it returns to SCTP_STREAM_CLOSED with zeroed sequence numbers.
Surviving streams (sid < outcnt) keep stream->out_curr intact.
sctp_stream_update(), which replaces the genradix, only runs in
COOKIE_WAIT, where stream->out_curr is always NULL: no DATA is
dequeued before COOKIE_ECHOED, and the stale-cookie fallback from
COOKIE_ECHOED purges the outqueue before returning to COOKIE_WAIT.

Note on tooling and testing: AI-assisted analysis was used to identify
the root cause and draft this patch, which was reviewed by the author.
The bug was reproduced by an unprivileged user on an unmodified v7.4-rc7
KASAN kernel (no kernel modifications or fault injection).  Built with
W=1 (0 warnings) on v7.4-rc7 with KASAN, PROVE_LOCKING,
DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and verified in QEMU/KVM
against the private unprivileged loopback SCTP reproducer with no KASAN,
lockdep, or list-debug warnings (kernel selftests were not run).  The
standalone reproducer is available privately to maintainers upon request
(omitted from the public post per
Documentation/process/security-bugs.rst).

Fixes: 2075e50caf5e ("sctp: convert to genradix")
Fixes: a5f8a90ac9f7 ("sctp: stream: fully roll back denied add-stream state")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 net/sctp/stream.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160..49d8bda80b3f 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -98,8 +98,14 @@ static void sctp_stream_outq_migrate(struct sctp_stream *stream,
 		}
 	}
 
-	for (i = outcnt; i < stream->outcnt; i++)
+	for (i = outcnt; i < stream->outcnt; i++) {
+		struct sctp_stream_out *sout = SCTP_SO(stream, i);
+
+		if (stream->out_curr == sout)
+			stream->out_curr = NULL;
 		sctp_stream_free_ext(stream, i);
+		memset(sout, 0, sizeof(*sout));
+	}
 }
 
 static int sctp_stream_alloc_out(struct sctp_stream *stream, __u16 outcnt,
-- 
2.43.0
