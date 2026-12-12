Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097341;
	b=HWxQuX8zsdj0A2xYKqfQdn9oyYV2yAQTFzFuS2TwslPF6kXucJ0Ds9+5d7uR8BEV9JDZ
	 eaTeS2TsNMxydrSU071jSJb+wqgUj8tfI9yW/8tIgFNdmJXrtbNudO75fB1SBPeP55rax
	 FKyCxBjEKtkZE6yTfCb0z47HPN2Axm55mD9KO8VUNa/veTbQlVEwQREx5HakTkaT+f1pE
	 iR5aei7PU+JZqsii2vn3wijx+XiFtqnBuw5wcOEqgQ+RmYyiKDbZMdoxPddXddciEQBXD
	 bfDITDMa7FrQnXeUuWZkL3+1r4bpI9UAu1AUdeHnd6hLs9hrrzNNFGt6cDn4eQLmXyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IQh9XHoeQP/tmj9wP/cEXyo1rpyaliFXnmvS0rbi2sc=;
	b=niaJJmf6FvP+0RQ6dB6cB2wiyVMtSby7M1CPA8PrFa5SqUARfKvz6XEfiStk2tlqP20W
	 6mw5VyS6SREQB/MsFhmbqED9WvNqyxEXqfn7aq/Ut67TJFO32BHokPsO49b1xqEasGMYY
	 T72EP5gKjOt4oRBGqiEHwWoVy3JhvVJ5c2hj02HfQYv9qgI6Hz9K5E8CIgrwYVAhvj19Q
	 jGmVqNEmuK4BCSTdAGgWXhp0zhqqfT7W15NzOnDRI0QeIfG9OhqZCXnwnE31rulBcWCOC
	 Yhhef7wrOYAKrIKqzYd3V3WwtJyAsXnY1wHddQyzpN+YzeNKkzdv/8Da6AuiUldHsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZpWcKh/0";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C339606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C339606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpWcKh/0
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so10875975ad.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097341; x=1797702141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQh9XHoeQP/tmj9wP/cEXyo1rpyaliFXnmvS0rbi2sc=;
        b=ZpWcKh/0TBz/a9ncOvVgaWjAkDTRqPFkg5RFF7CCr/c9axePg+M/4ihNuStPXdHVtS
         3LRNdUBiMSpmsqQwihom2zZ3XOdGzHtpSEzdyqj38U0DO+zKLFKvb9PUwV6+y/P+BmMh
         70ElLJP09n/AjV3ShDRx7ClGqTke/Gjl4rUeJJsLrNAuKk2Uxy0xnU0MyM5qG/m3QkPR
         IpBCWM7jMty9lMw2DMd9cBUmu7SC9Vrihf8Zs/IZMoUpeOqmxDMpwsf3Sj6NQRTaKSeT
         y1zLg4+hjTU9U847QVxVOIXICu0TGOiocZSgy2U+mcgKZoLi65+3ikCZCilwB8eu/CDk
         9pmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097341; x=1797702141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQh9XHoeQP/tmj9wP/cEXyo1rpyaliFXnmvS0rbi2sc=;
        b=H7MS2CWjKTYz9pZFw8Lk8lV/jto3MvlScBi7wWI7H5whMYN1RUN6ut7c+vxJzF5szD
         QZmhRvlD8agcukmqGM13H6xviM2vGd1bd2kq8cvh4IMNudqX+hO8UFpU1ypPT6aXtw76
         gTgSEAznkOft/fbsobVAZpagldvxuYd9yHmjNYzg+2QxFFTX83Fz+ab+qgwyuua9R0DM
         3R8m0dN7IoLfeAB5/p4gmL0zOxGEFxkxQO0PfqwW8LDC/JSMB0cddoviH0V3hweaUtwP
         DaGJLEg3voRk7AmI3p/6i58ti935qQFWlo6qu1nTb/Htd1JE7VQH+LyY9XKC/v1mlX/e
         L9rg==
X-Forwarded-Encrypted: i=1; AL+hErGm4d2CDgCILqS/RLQdC5YCNMWyqNs/wKGJDVaabotEmYKcM3qXfo67nSoB6460360DRAaj0/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uENWI1AqweyW38049znaml7p6pQPfTpBR9DCXjBuo8HyDhXpGw/
	vMQ5HWrasGDK10w4/eC3YJWAh8JpvBMwlmFmi3DauUNgwmWjbxktBQpN
X-Gm-Gg: AZFdTZduvw9Uu4+GfqayYE6tXJJnjYE6wjBA0pK0c9xlgOHxEdDA48DQ7geAZYjeUE1
	+G5gsVOCoxtjlYmYqGxy1tzJM5HIFyM9n09a23CYtW3wYXZ7fgSD8meoerqYPid2XIolru7DpHC
	efIGTg/gPoW4lnqBJL6WRwQ6z0VH2knfRrHCxCZQ+hwQNjiOPTngSQ5BluwW4q0rIk0/rrKPud/
	2mncP3+/yw04jm6D/rylfG2QiBELNH9rH0hl8Lw+Ka1bCCOiDH5gx9pQRAWfSbSW/e2vYXrcfrI
	Xun62LoOtn64LF9rNPBoWzkIDhiY7s32QoYlPrByPeAp9eqam6BOiyusxBN2QqpvOIycS3rPPLX
	twNBLRTV42fO9pPZZnbrnpaIlO6qd+qd3+nYj3rMQ95eNeEpJr5XEdDMB5wFrrf2S4qI0ghZWZ4
	Fs78CSaRvsE0va5UQi1x8obVu+MFyGt6H5LYAvz6z9DsIxRI+kFafUnyqrrn6ExJUaxrksF2+iw
	sMXo+XTBzSlXNh8cqvoA8i163uWLS9RDZHs4Cq/Wnc8ICIXEiJfgfgex2OZDQxRKh6OCfMsNITM
	RRcuxQyn3Z2qRg73AIZcWtwWOvpNTj+y24l3tOi4PPjYXm0JfJpHwuOJIMQUYVLs37bWWoe9bW5
	NrjCje1tnSp8YkBc+M8qInlB3ljvya4Fq7vIIrzup1hCkABc8aYGAoZEJ5o/HTH39O6ltWnVGbz
	yyYXxbiQw=
X-Received: by 2002:a17:903:13d0:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f49f587293mr17342935ad.71.1797097340505;
        Sat, 12 Dec 2026 09:42:20 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm6224725ad.43.2026.12.12.09.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:19 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 0/4] rxrpc: fix client-side use-after-free and BUG driven by the peer
Date: Sun, 13 Dec 2026 00:41:26 +0700
Message-ID: <20261212174130.138-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

Resending to netdev. The first posting on Nov 24 went to the rxrpc
maintainers and security@kernel.org only and got no reply; the bugs were
found with an AI coding assistant, so they are public anyway. The patches
are unchanged, rebased onto net 035e85510185 where they apply cleanly,
and retested there.

Patch 1 touches rxrpc_post_challenge(), as does Lin Ma's pending "rxrpc:
Bound the OOB challenge queue per connection" (Nov 23); they fix
different problems and may need a trivial rebase against each other.

Four related bugs in net/rxrpc, all driven by the peer that a userspace
AF_RXRPC client socket has called. One patch each; the commit messages
have the details. Reproduced on v7.3, mainline 20eef29b7c84 and net
035e85510185. First affected releases are from reading the history.

1. rxrpc_post_challenge() uses call->socket of a released call whose
   socket has been freed (KASAN use-after-free read). Since v6.16.
2. A call aborted from recvmsg() after a DATA packet failed verification
   is never disconnected from its channel. Since v6.2. This keeps the call
   of (1) on the channel.
3. rxrpc_process_event() leaks the ref taken for a CHALLENGE when the
   connection is already aborted. Since v6.16.
4. A client connection displaced from its bundle keeps its ID until its
   last ref is put, which can be after the local endpoint is destroyed.
   Since v6.2.
2, 3 and 4 each end in "kernel BUG at net/rxrpc/conn_client.c:64" when the
last socket on the local endpoint is closed.

Conditions: a userspace AF_RXRPC client socket that is later closed. (1)
also needs CONFIG_RXGK, a client using a yfs-rxgk key and another socket
on the same local endpoint; (2) needs rxkad or RxGK. The peer needs no
credentials: for (1) one bogus DATA packet and, after the client closed
its socket, a CHALLENGE; for (3) one CHALLENGE. The in-kernel AFS client
does not close its socket in normal operation and was not shown to be
affected.

Reproducers: two C programs. Available on request.

Tested in QEMU with KASAN on 20eef29b7c84 and again on net
035e85510185. Unpatched: both reproducers
trigger every time. Patch 1 alone: no KASAN report, BUG remains. Patches
1-3: the BUG still occurred in 2 of 6 runs through (4). Patches 1-4: clean
in 8 of 8 runs. With all four: calls between a userspace client and server
with no security and with rxkad levels 1 and 2 work; an RxGK client still
answers a CHALLENGE for a live call; after a DATA packet that fails
verification the next call reuses the channel; 75 seconds of randomised
packets gave no report. W=1 and checkpatch --strict are clean.

Not tested: patch 2 without patch 1, kernels without KASAN, a full RxGK
handshake, kAFS, the reproducers as an unprivileged user.

Threat model: (1) is a use-after-free read caused by a remote peer; 2-4
let that peer make the kernel BUG() in the I/O thread. The peer must be
one the victim chose to call and userspace AF_RXRPC clients are rare, so
exposure is small. I would treat (1) as a vulnerability and leave 2-4 to
your judgement.

The fixes were drafted with an AI coding assistant; this is stated in the
commit messages.

Lee Seong Hyeon (4):
  rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
  rxrpc: Fix call not being disconnected after being aborted in recvmsg
  rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted
    conn
  rxrpc: Fix release of the ID of a client conn displaced from its
    bundle

 net/rxrpc/conn_client.c |  7 +++++++
 net/rxrpc/conn_event.c  | 15 ++++++++++++++-
 net/rxrpc/recvmsg.c     |  5 +++++
 3 files changed, 26 insertions(+), 1 deletion(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.53.0

