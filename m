Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768655;
	b=um6jD6iFhSo+sjQ9+f0URp9G00aa/dUXlP6ji9kqY/05IK0JgvCedzR1/5KGOpK00U13
	 fVSioJRWAloqdN+mbZR+5TDMVMuC//Co0XI7ogyF1BzVN1A/rteG6g91lIHpZRF/BNhiP
	 ytRpd8T+IESczJwqxz9qO967vPC5nYcTVtaHr6d/bh+DCt9CoCZbv3Fl1FRJnH0PtxkhH
	 qJh0jvDd6oy9jKDKPK8RwY4ldQ3Xz70/II/R6HqkG0RQz5oSxYV4EGYxqyEGIHWWZ63YT
	 EG2ZgMt8EOufHjFyFUTN47duOxKb6d37vIyIIckhTS9UroI+zSwzrlf0VjiWWRiNWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768655;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PBtNUSo7aygUXb4D75VczFz7n592G05zHlwMNWhtrmA=;
	b=WiQaZ+unlLxuySPwqoJCzCzzsBsek41GepEizlRz/KLfpB+ZwUK5bYRrgrZFqCfSV7+X
	 LtC+EkElkKHljs9toNiOhvDPwGgAkXxFpkB1rm4WmwLu28a2N6zsavoJWaa5IkwTL0i6a
	 zMD/A4rqz01irwl5n2DqbUP7wRIyW2/EJnSNa/OYGYyU0J5WmjBXxcAQL0p14nMmczx0x
	 lBlaYN7hOW2zupIivEnT53hgq18yAWlmPft5pleIUTLa2WiRf5csZ6upJbgTyBPfivAA2
	 Xq0NShJz+0Jk8XW8RTPm9Y+Am8mcFE/5/AhpbuqGANL7MBf2Y6IU26Zbm7+jKTi3UTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qTW2lrRs;
	arc=none smtp.remote-ip=95.215.58.253
Received: from mta1.migadu.com (out-253.mta1.migadu.com [95.215.58.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB80606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 22:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB80606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qTW2lrRs
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fmt4wLBKky1d71tqhM/snkQkHJuOMUfr+ySAvBsb8qc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768652; v=1; x=1797373452;
 b=qTW2lrRs55OJ7w7ZxTiFuV/StLhSYWqgUweFec67LPvT80/H1fooflhL/j0CnhWUlLjqC7Jz
 Hzh3jP+/fj5Jblz3viM+m/6e0CjC2M504fNgG1RtRpj5c69VGvGmeV7WAVsSsSnNZ8SVryH8/mn
 lGCxEfeJh7TufyH6II4PIs7g=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f42d00e9e415f5ac;
	Tue, 08 Dec 2026 22:24:11 +0000
X-Mizu-Trace-ID: f42d00e9e415f5ac
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 0/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue,  8 Dec 2026 14:23:31 -0800
Message-ID: <20261208222408.67218-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

seq_file allocates a PAGE_SIZE buffer on the first read, so with 64K
pages reading /proc/<pid>/stat or a cgroup file takes a 64K buffer, all
zeroed with init_on_alloc.  On a 72-CPU arm64 host with 64K pages,
99.4% of the seq files closed in 10 seconds had returned less than 4K.

In a 64K-page KVM guest on such a host, the series makes an open, read
and close of /proc/self/stat 15% faster (2840 to 2405 ns), of
/proc/self/status 11% faster (3923 to 3480 ns) and of cgroup.stat 14%
faster (3075 to 2638 ns).  Nearly all of that is the zeroing: with
init_on_alloc=0 the difference is under 20 ns.

Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
instead of letting the buffer grow once a hash bucket prints more than
the first buffer.  That already happens at 4K with 4K pages, and would
happen at 4K everywhere after patch 3.  It can go through the netfilter
tree, as long as it lands before patch 3.

Patch 2 lets the opener choose the first buffer size and has sysfs ask
for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
default first buffer for the rest, as kernels with 4K pages already do;
larger records grow the buffer by doubling, as they do there.  Patches 2
and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
from vfs-7.5.kernfs.
 
Usama Arif (3):
  netfilter: xt_hashlimit: don't fail reads of large hash buckets
  seq_file: let the opener choose the first buffer size
  seq_file: start with a 4K buffer regardless of PAGE_SIZE

 fs/seq_file.c                | 33 +++++++++++++++++++++------------
 fs/sysfs/file.c              | 10 ++++++++++
 include/linux/seq_file.h     | 15 +++++++++++++++
 net/netfilter/xt_hashlimit.c |  6 +++---
 4 files changed, 49 insertions(+), 15 deletions(-)

-- 
2.53.1-Meta

