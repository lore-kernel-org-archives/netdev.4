Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693409;
	b=OV32zSgeYXaEcObX/H8coTZ80nxANdkexcTL2v2t7cqx3EYPrGRzyeQVFBTxg6XfMUAl
	 FVxgwYDMaMk2JaeAV44bMPnxm/gxPfgni8oZ/GxYOsSdhCBpYHqZmWtqkY2q2z67YbXBX
	 XLwtlN+jpebnNMmf/WvbtasmjxPsbiBDTzbuF+K46dMrPKW8RfYW9XQekQFHvBDmqlCLC
	 nBb+AyP4u61OysJmBCsQqCJfMWEHWYbBOBcDw+Pj9FRiWHirBZ7GuFQNp7gr0PXCMxV3n
	 Xtef8JKga040YcevXbKJuK3lK/pD4kUm23PnVBtrGNclibAM2BGR383x8lcv4LfTmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
	b=GNRE3mWSE5L9A8UyTCGqGNkcxXyFFthCleSv84GcsJj8sm+oORlX68BjPjAtyGUVXKqB
	 K0TngYmEVFe7Va0vdEpM/X33/+KfnehUcA1LxqKd+ErI06/mLjxm0ZSdV6xrD+MZyXcKH
	 UT4rggb9/XcQHdVdvmSvIAsVGFLIdQ36Zmtv04Yhxg/N59syUl8WX62bV86Xe6dgpeOf4
	 v1dMS81zXXccU4RUNSBAI1jY7w3sUitGSEqKa3v5msWZ0T8szsSYjghVNebZy7f8SNrWv
	 MCwFysJRlXA3t7Vha8akqkwY/JTwmypXyHltiwqooxV53DIBeBKapS+OH+2pXtamlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1epedD+;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DC9606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DC9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1epedD+
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3291105a12.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693408; x=1799298208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=l1epedD+rpiJ6S3sKOwB5BwBbpnGvJ2pE5P9ZCmqtlHqT3bjxywbkjhDVLNEjyHSqt
         gqYC3M97adXd95jJHlwIrm8elMW9il/v15PfawUoKwxDjGdMPnYbOuDP5+TcFSE4dHhK
         /jGbfkbrZfZJttruWs7J0jinfUykRLmlAlkgyERFY86IYXLcxQXJU6RnF058wuIMS+g+
         OUacp9M6u1qu8DkSADwDNnT5T2xRs4QfBMNsn9P3S+JG0S9t1PQaQB/CEbBBlma2C/j6
         bbSXInKF/7Njtf9UKw5ht5nVwQ/n0q9rBvb+GsEcpTGyguVM1POySywGn/xSfhZ3AZ1c
         OSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693408; x=1799298208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=rUZZReTEw5ZkkYf8XjsCh4A3C+T/60bLiI2imDqjD6vh8ikWDYB+haVAGezrhDS+Rx
         YAdpKgXCNmGbKFRukC1Nmj/r4w+ZdlvBe820rTsAMCd0Xo3FXbgzVxeB0iKyx7+WdwSE
         pz5RsXNw0laYyQA9+gzo0leLnKBhFqQFU+wQsYvpqH2wjqYYYLZIaV2B3RziCEqL/6mT
         iCU0Wpc/LGHrc/sOdbYZb+SCgO3j64lBqWL6Ufh5lTsvYgs/JJ4Fmxs+cr3JmzaIg9XT
         uHd/XijghNHXBvv6fFgx24W0jjGrmSShzGRidhSKDxtkpi0lBv8pmj7SN2P6Lu7lWLcv
         oPYQ==
X-Forwarded-Encrypted: i=1; AL+hErE0q1HNnNshPsB9luHfXEexnrEczv4MtlPvVgWoyd3Y+jTeCulNpD34t2xPbS+YZ7//5qdKfnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi7n3+KUv+um3kMcLxRsTX4qxTdlB6OdcmaWyWWdxVakQI0cEd
	kNpDcVMO8v30d5sLtx7ssU5OL1lylPaWzyXP/avc1/urbbE6+L9rRpYL
X-Gm-Gg: AZFdTZcs9SmQCtVbJ0/BAc35yQHNJwKxzObr3rHZFVtP/WqwYYVCHmeRapaEgN5iAzG
	npMUN8ahnewgm9S+La2h1jRcf3vwa6ISXTOkMEHTPfSARzX7qieTdBpSAdP+7VAaEhguCT2n+dY
	EvPYuVWP27bfLCQD4ZQiE75gYE+6TjTv3dKqgyxg14JzlvCHGPhGTJoYXE0yhCRrYwY0JM15EaQ
	toHpASG+sQEGkMUruxVC7kFuIduW5NNJpzEXbVhPV38eTvAo4nXLGNsWqeUNxK0lr3Ov4O5KDZd
	SB9Hq+RLbpNi59JqR2kOeie+L3DjDdG4jXlYzK8rVXG+U46zmaLqHA8kwCA3ZcXufqbDSvHUaDd
	plT+mTciCBHWoiyaGPGByA7RFryiE4xKzryyJpzrtVIcrGDysGo9VzyKVmtKcwoi0VA8M0fYd2H
	szhHbquDetxG/1Yq8P8YUNpHoeYSpcr2RGkLwTcQL9q4zWXdtrZZvk1t8692aQ8bJQC5VUZSR8G
	/TzqjQqaD2Ka2x7IOIK0PbJ6ztJV7E1Xbod8A92HNBnhP7qjjUaqSWlnlQ1QNXyRIxoTENmP4BQ
	NyatX0BScIbe6Y/hNp0ITyuHY5nttltw5LqDt1KU39kMNhjYQT0b8FK1/ccyh0j4iRIg6UcQMxU
	09C8mS2Tk5nHialxHqQaDMtRTQM/QSS5ZMFQ5oUVBa6uq233dgvP+tXcyTx9N7FfWXvF2+qU2rP
	jLVUHsNU+5iKTf6GypcxtXU5EoAut6UkgnjG86wGJYikrRNip11LJcXqHKrpbFj/xQ+nERfbeeV
	9+dkDZ4gvyOTzjlf2hwqavDyKXwxST9RQ==
X-Received: by 2002:a17:90b:3ec1:b0:3bb:a714:b459 with SMTP id 98e67ed59e1d1-3bbbb7ca3f4mr20917563a91.33.1798693407718;
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] nvmet-tcp, net/handshake: fix TLS handshake teardown and module unload races
Date: Thu, 31 Dec 2026 13:03:15 +0800
Message-ID: <20261231050317.452-1-luob87709@gmail.com>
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

This series fixes module unload and teardown UAF races for nvmet-tcp
queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE, and pins modular TLS
handshake consumers in net/handshake across asynchronous tlshd
completion callbacks.

Patch 1/2 captures THIS_MODULE automatically via macro wrappers around
the tls_*_hello_*() entry points and adds an hp_cancel hook to
struct handshake_proto, ensuring all modular consumers (nvmet_tcp,
nvme_tcp, and sunrpc) stay pinned until ta_done() returns, cancellation
succeeds, or socket teardown destroys the request.  It also updates
Documentation/networking/tls-handshake.rst, kernel-doc return values,
and net/handshake/handshake-test.c KUnit coverage.

Patch 2/2 cancels pending TLS handshakes during nvmet-tcp port removal
and module exit, checks tls_handshake_cancel() before releasing the
extra handshake reference, holds a local queue reference and checks
queue->state under state_lock before arming tls_handshake_tmo_work,
serializes socket callback installation with lock_sock(), and waits for
nvmet_tcp_queue_list to drain before flushing nvmet_wq on exit.

Changes in v3 (addressing Sashiko AI review on v2):
- Patch 1/2:
  * Replace opt-in tls_handshake_args.ta_owner with macro wrappers
    around tls_*_hello_*() that capture THIS_MODULE automatically,
    covering nvme_tcp and sunrpc in addition to nvmet_tcp.
  * Add Fixes: 2fd5532044a8 alongside Cc: stable@vger.kernel.org.
  * Document module pinning and -ENODEV in
    Documentation/networking/tls-handshake.rst and net/handshake/tlshd.c
    kernel-doc.
  * Extend net/handshake/handshake-test.c KUnit tests to verify
    hp_destroy on early -EINVAL and hp_cancel on cancellation vs.
    completion races.
- Patch 2/2:
  * Fix post-submission UAF / live-timer-free race in
    nvmet_tcp_tls_handshake() by holding a local queue kref across
    tls_server_hello_psk() and arming tls_handshake_tmo_work under
    queue->state_lock only while queue->state == NVMET_TCP_Q_TLS_HANDSHAKE.
  * Propagate the nvmet_tcp_tls_handshake() error into ret in
    nvmet_tcp_alloc_queue().
  * Clarify the commit message and nvmet_tcp_schedule_release_queue()
    comment regarding nvmet_tcp_tls_handshake_timeout() and caller
    socket shutdown ordering.

Testing:
- W=1 compilation with 0 errors and 0 warnings across net/handshake
  (including handshake-test.o), drivers/nvme/target/tcp.o (both
  CONFIG_NVME_TARGET_TCP_TLS=y and =n), drivers/nvme/host/tcp.o, and
  net/sunrpc/{svcsock,xprtsock}.o.
- scripts/kernel-doc -none: 0 warnings.
- QEMU KVM (KASAN + PROVE_LOCKING + KUnit):
  * KUnit Handshake API tests: 17/17 passed (0 failed).
  * nvmet-tcp TLS teardown / handshake_done vs. rmmod / timeout /
    concurrent connection regression suite: all cases passed, 0 KASAN
    or lockdep warnings.

v2: https://lore.kernel.org/all/179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4/

Bin Luo (2):
  net/handshake: pin consumer module across TLS handshake callbacks
  nvmet-tcp: cancel pending TLS handshakes on teardown

 Documentation/networking/tls-handshake.rst |  7 +-
 drivers/nvme/target/tcp.c                  | 63 +++++++++++++--
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 7 files changed, 200 insertions(+), 54 deletions(-)

-- 
2.43.0

