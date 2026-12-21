Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873553;
	b=uJoO7062hOnvxOW6P/F8Hppkmpr7onttfFiMTXhCxZPpeELj8vSNqk6YS2eHGMmSxT4M
	 PECJT0N5Q/d3NhndFGW8NWIzvfT5dzSRt4ZYJQZypJ9MfmSvqe9Kg5M4ZUQOefHs9EwR5
	 4ktEpMgZcdEjwG2Y/eA+GfnjDNmfD9wHc1UJB7MCk4Bo9BijXik+D9UBJSsDyV971Tjk0
	 6uCPSjzMkZL3HraC7bS2exZMAP2L19wnRAQoaTdR42dh1issK+JD1e6EkkaX23xCkI/0z
	 DtaLM4zOWbJClxdzOlFbtQzgG1OTMI67MxdKVeXZXJ0r95C4ckFoB5D7hRjO3FxM13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1oMZn3fGZPj5t6tnL5C9ltoSHvqmY5k1dDc0OnlYMDE=;
	b=OAZA0WJjLiNwALovIUydBBIXkwmcgsDz+kLq2RQXilGOpoyuIrXCIUnFgHKgxXcpJHJt
	 djwB4f4ZnutOtCljt0PQjL9WiHDXpA2/oLX16L/qWiiGZHtSAATkxIWj1th+oK79gN0d6
	 CMghcS8wwaB/jAc1/unwMfQCQ3yur0P9rXTf3nrkGQRvEnFMYAUx548NAx4u3cp+RJYNn
	 B/F479HgTawCdL0Fcds8JokOy+xWp6lLA8TnM1Gwi8As6k5VfG++/036JDNVq92arpezq
	 kGD5bXJz1czzLT2tGTvwOw3RcNZC220pUFifCFrBwNt/lG5qd4ckw6yFDAkUIn2vwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CabXkInK;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02684606C8BA
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02684606C8BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CabXkInK
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3430457eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873552; x=1798478352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1oMZn3fGZPj5t6tnL5C9ltoSHvqmY5k1dDc0OnlYMDE=;
        b=CabXkInKniA1ka2GZONFDnqLSI1rA6RTU3LbJa1t2JFOcB0XnuTW77Cwa8kPZc1z6b
         joVVZVDIDfclsWVlIPRKcc8Jqs4H4AXKDICR+AZpXFOp0WRxckQ5Eb6H1k6oeW3q07n2
         DfSv0sviSa03uYeAk73dpMKumzGWwt3f8DO2lg67KL5lHrcwufssRmPh5SAa9haw28lP
         arGRPzWNeL3ul7wRxBBvXs8UrlO5xnLCIrPzE+pJI6yq4nl4/Bu4ku9lf7AlY8HkgVtT
         r9A5I13bDlVmwYNIqrOjTHxTlFTAQ7AuZSDFSQDdMZbhVIaqmF2PE0LHu9JWhci172N3
         bb6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873552; x=1798478352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oMZn3fGZPj5t6tnL5C9ltoSHvqmY5k1dDc0OnlYMDE=;
        b=cvW4nyL96zSfoe7ZaFQScycBmhXOi/h9G9KX87UQR+jA14XHxNNM6oBmCePGVPckwl
         Ng9QM8p6rsQCKh49IdDJ7JyYcIoIUmeGU40H7g3z4hFPf42mo1kKKtUGSjuar3iQn6hk
         iIxtxdnwSvgyTpYAUck6JBtqxxBRcN7eGA1ajBiwnNtsuacfbNy5//dnfacC1DYjwiHp
         z4aITgyXlg3KQFPnad/2Eyh0qCzGfQET9bMhIQO2QuyW8EQ/kCOEH6aajgH8q16fU4GL
         NVtyNojpzr4TFaK3/396AbRRkqiy5JLCcnA+VDoxzUQPCri2sljQ9oDXpG2pvdQTkp9U
         w7AQ==
X-Gm-Message-State: AB4q+uFsMSB7mdJN68Pw5j+G7VFlZTKfN1rdl0AZ+frUf9QqNkwvjQC5
	0MKdUxwL8D6Fv0bspUeY63tBdUkr79GVxKfE7EzklAEDV4AOSTqwHMf17NePwBMxEYw=
X-Gm-Gg: AZFdTZfjp/2++8KfCfvm2+Cvmttx6rdRi8/xghlqmf3BysRTQVTKN/yK7g1kSir9zI/
	I7jtdlfb4+FsMFa4u6SyTOWlSXlAz321hEj26OKVkerfgX2o49MEgBtI3E/v60yRlsG6DEawqXi
	RMUAgz9Y+yH1aJmDaJGQfgc0442WUwomkdAiT1u+Q6BLTLtc6SHRYj7OrL/xyhd2WRmUJ2M3IAZ
	P4luGHaTN4OvnZXV9t+clpzawb7LwlPIYLD3vY7qi/g+5oA0hBdlf4aKVUuNNndDWfOqkHF70Ob
	wXlnPOQwS5COhtntL6RWXFGWqVn8FWBIGQd+rIUAjKyStcNOB+H9zBYFS1RY/TAamySJtdvg0o7
	9oA4h+nCuVWMPPK/kc7xP4B8t1+rjvRNrNlwiVs62hP4j47BS84lN4ENhRHEIor+StVE57u7fPJ
	hq/0dOYQ2ltklZORRxcTruT6jYKTojVR7fMY4Nf3P146gh4BESxNyFa+YzY1ZEvm5UNCAxQbZkY
	m4if9H2uGSdD4KTgOSwK0A60mXxs+i3+psa78Txv4TARXGx1oYUC7ogT2d2mdIxmHvufKLJnDw8
	0YYiiYgHc8YY3jrltCCl6g6RHXAYv4oecwVxUq7cRALw9BEjRJS8mlK82Pm7jIRO+wiW7zHO+n5
	l6QoZtsXTinwtIpI=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr12353772eec.9.1797873551824;
        Mon, 21 Dec 2026 09:19:11 -0800 (PST)
Received: from anon-laptop ([2a09:bac5:3fdf:eaa::176:5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm26899438eec.19.2026.12.21.09.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:19:11 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	Abdul Wahid Khan <wahidzk0091@gmail.com>,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Subject: [PATCH net] tcp: enable the TCP_TX_DELAY static key before locking the socket
Date: Mon, 21 Dec 2026 22:49:04 +0530
Message-ID: <20261221171904.1152046-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Abdul Wahid Khan <wahidzk0091@gmail.com>

do_tcp_setsockopt() calls tcp_enable_tx_delay() with the socket lock
held, and the first TCP_TX_DELAY user flips tcp_tx_delay_enabled with
static_branch_enable(), which takes cpus_read_lock(). That records
sk_lock -> cpu_hotplug_lock.

On its own that edge is harmless, but when the socket is handed to a
block driver such as nbd, its lock sits under the block I/O path:

  fs_reclaim -> q_usage_counter -> elevator_lock -> set->srcu ->
  cmd->lock -> nsock->tx_lock -> sk_lock-AF_INET6-NBD

and cgroup_attach_lock() takes cpu_hotplug_lock before
cgroup_threadgroup_rwsem, while fork takes cgroup_threadgroup_rwsem and
then allocates (fs_reclaim). Lockdep reports the resulting cycle when a
vhost worker attaches itself to the owner's cgroups:

  WARNING: possible circular locking dependency detected
  vhost-6037/6076 is trying to acquire lock:
   (cgroup_threadgroup_rwsem){++++}, at: cgroup_attach_task_all
  but task is already holding lock:
   (cpu_hotplug_lock){++++}, at: cgroup_attach_lock
  ...
  -> #8 (cpu_hotplug_lock){++++}:
         cpus_read_lock
         static_key_enable
         tcp_enable_tx_delay
         do_tcp_setsockopt
  -> #7 (sk_lock-AF_INET6-NBD){+.+.}:
         lock_sock_nested
         inet_shutdown
         nbd_mark_nsock_dead

Nothing about flipping the global key needs the socket lock. Split the
key enable out of tcp_enable_tx_delay() and do it in the lockless part
of do_tcp_setsockopt(), the same way IP_MINTTL and IPV6_MINHOPCOUNT
already enable their static keys. The per-socket srtt/rto/pacing
adjustment stays under the lock. Out of range values still get -EINVAL
from the locked path and never touch the key.

Fixes: a842fe1425cb ("tcp: add optional per socket transmit delay")
Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=95c9d8eea222a3da64f8
Signed-off-by: Abdul Wahid Khan <wahidzk0091@gmail.com>
---
Notes (not for the commit log):

syzbot's AI bisection blames nbd 9280e6edf656 ("nbd: don't warn when
reclassifying a busy socket lock"). The splat shows sk_lock-AF_INET6-NBD,
so the reclassification did work. The sk_lock -> cpu_hotplug_lock edge
comes from TCP_TX_DELAY itself, which has flipped the key under the
socket lock since a842fe1425cb.

Shuai Liu posted a two patch nbd series for the same syzbot report:
https://lore.kernel.org/all/tencent_0F3EA50900D7580C6C42C3FD433A9F455A05@qq.com/
https://lore.kernel.org/all/tencent_AFF2DF4D64B83F62CF13DCEE4BD2AA2C3008@qq.com/
The shutdown deferral removes the tx_lock -> sk_lock edge in
nbd_mark_nsock_dead(), but nbd still takes sk_lock-AF_INET6-NBD from the
receive side (recv_work -> nbd_handle_reply() -> sock_recvmsg() ->
tcp_recvmsg(), under cmd->lock), and the sk_lock -> cpu_hotplug_lock edge
from TCP_TX_DELAY is still there. I emulated the deferral locally (I did not
run his exact code). With it applied, syzbot's reproducer no longer reports,
but a variant that does the nbd I/O over an AF_INET6 socket still reports
the same cycle, on 2/2 boots. With this patch applied, the variant is clean.
The two changes are complementary, this one fixes the edge for every
TCP_TX_DELAY user, not just nbd.

Tested on net.git main (8092f60a2062) with PROVE_LOCKING, x86_64, KVM:
syzbot's C reproducer hits the reported splat on 3/3 unpatched boots
and is clean on 3/3 patched boots. -1 and 1<<28 still get -EINVAL
without enabling the key, and values read back correctly.

TCP_MD5SIG and TCP-AO also do static_branch_inc() under the socket lock.
I did not touch them here.

 net/ipv4/tcp.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f4a0afa86..56ed3dfe9 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3617,19 +3617,30 @@ static int tcp_repair_options_est(struct sock *sk, sockptr_t optbuf,
 
 DEFINE_STATIC_KEY_FALSE(tcp_tx_delay_enabled);
 
-static void tcp_enable_tx_delay(struct sock *sk, int val)
+/* static_branch_enable() takes cpus_read_lock(), so this must not be
+ * called with the socket lock held. Otherwise sk_lock -> cpu_hotplug_lock
+ * gets recorded, and for sockets that sit in a block device's I/O path
+ * (nbd, iSCSI, NVMe/TCP, ...) this closes a lock cycle through
+ * cgroup_attach_lock().
+ */
+static void tcp_enable_tx_delay_key(void)
 {
-	struct tcp_sock *tp = tcp_sk(sk);
-	s32 delta = (val - tp->tcp_tx_delay) << 3;
+	static int __tcp_tx_delay_enabled;
 
-	if (val && !static_branch_unlikely(&tcp_tx_delay_enabled)) {
-		static int __tcp_tx_delay_enabled = 0;
+	if (static_branch_unlikely(&tcp_tx_delay_enabled))
+		return;
 
-		if (cmpxchg(&__tcp_tx_delay_enabled, 0, 1) == 0) {
-			static_branch_enable(&tcp_tx_delay_enabled);
-			pr_info("TCP_TX_DELAY enabled\n");
-		}
+	if (cmpxchg(&__tcp_tx_delay_enabled, 0, 1) == 0) {
+		static_branch_enable(&tcp_tx_delay_enabled);
+		pr_info("TCP_TX_DELAY enabled\n");
 	}
+}
+
+static void tcp_set_tx_delay(struct sock *sk, int val)
+{
+	struct tcp_sock *tp = tcp_sk(sk);
+	s32 delta = (val - tp->tcp_tx_delay) << 3;
+
 	/* If we change tcp_tx_delay on a live flow, adjust tp->srtt_us,
 	 * tp->rtt_min, icsk_rto and sk->sk_pacing_rate.
 	 * This is best effort.
@@ -3980,6 +3991,11 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 	}
 	case TCP_MAXSEG:
 		return tcp_sock_set_maxseg(sk, val);
+	case TCP_TX_DELAY:
+		/* Flip the static key before taking the socket lock. */
+		if (val > 0 && val < (1U << (31 - 3)))
+			tcp_enable_tx_delay_key();
+		break;
 	}
 
 	sockopt_lock_sock(sk);
@@ -4178,7 +4194,7 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 			err = -EINVAL;
 			break;
 		}
-		tcp_enable_tx_delay(sk, val);
+		tcp_set_tx_delay(sk, val);
 		WRITE_ONCE(tp->tcp_tx_delay, val);
 		break;
 	default:
-- 
2.56.1

