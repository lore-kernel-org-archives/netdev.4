Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560216;
	b=RDxCs4gp8VvUHTeu73o1cLMIY48Qw2HZUIQmuFCR7uMr9th/0mtGIPe0mly6PkBcGyPy
	 Mh9hMvwiU2WaESpZ7dYXPWzg5wvOmxPSzDk2luioVDXVLd7GQ4QowTfkAvVCUrm1+/Z7q
	 qI0yxXjENxBfic6LV+uAX1JqdOTSP6QSmvpQ6pfp5A1PkqgPgTszzUd7HHRDxcW3aiEg/
	 ymsPB/ZJX/GUxBAfbkWvWSN0wFtSJcEmQ3TEyb6W03apFmHdQhl4yoNI8SMGcCTwqBFFz
	 uBi9NNjiNqxL26SO1idpUr7X66NrE4XcnmlkBBlrcrgD2RCHDreNlUsaJglGi/JRo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
	b=RXTK2KB2AQ8XhiuzLkqyywS8BGqKT+tYHmpVNjR/Bwf9SWa2WgPPHY+bgG/dp8E7/nk4
	 AFjxGSu/RQpr5XDr+/qCbPqrQPCegmWoMxhs27MDMnPpvh1GgfG6RTntnNqyKk2e/OVOe
	 8+doDK81B9RB+6Fzlz81aqVbmfoqTKgJ5MrCU5WHOrtzcKcArPrvSBEqhnDxZbZtaQxdF
	 GCX79CWtAXCDMX/CdG4a+BRY8ax9r1rdGzaz7MochsrTOshKk3D+sOz0cbg8qtJmXV/o2
	 NBT+QTyx7CD5hml/gZ3JZXTchQSkvTNHFaxc2P9WeNCVKDrEVlD7O/Z+yzZ0C+JPhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuo74HLq;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB3E606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuo74HLq
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so1954381c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560215; x=1798165015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
        b=fuo74HLqP+87nbC2ML057GzltS0UKNXQZSE46aLgQNkYOQSC4KzM8sQTeFnSV9j3H8
         VYK/W7NdkojIzqzf/VbNxa+cEhlfIn+jlfSbhpOVJGJlLbxjYF0H4kJGsCKwGjn+oFB7
         V03057NMA00PAFT9QlO83HmwXOsToVqjZFZfqGyBZgcTuNt0fgq2Q9w/rMDguV29+71K
         C9yg0GFSJQSgFz1v86kCGUtj9y+zFNS7PNCsGF5f2FF70FDGUt9WyTI0mVwi+sCIYSvB
         21vWjHGHbuG8ITBaAvaUIunaew7Pq36HKxdLYWt+Yn9BscuogbsOdqrdb1ob2LbkekN3
         2lUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560215; x=1798165015;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
        b=wgxifANJ3xFURHddCwIw3b8NiBMN+aSWxYUrZAOs33LmqLpIsR2evxPU2AJOnkHiAc
         Wz/NRaoKwy55EzysZajgcT3ew15zXau/PJXwKCIxJM6nUSMcgeFw3sWMCrJMfAEfQ0Ca
         6grRaJ4Q8kdoSPSEQcvNYZXxza8/Y9TB4RxWXF9bmn1ITNagqip/TbC5zqK2SqQs0d0K
         wgtc6VFfiU8pAkGrK5Y3oSlIFCxe7eC1QbQqPByYVPZONYJ5uaiuNf9ysymXju6qPLqd
         C0vkBzW+GP8WAddoGHuMz7TNCHz+AXMXrI4Iq8CipmMPL89c0M8T13gxHo19ifKQ9Hqs
         oo6Q==
X-Gm-Message-State: AB4q+uE6XZ8X1ISMyHDAtjo+Tyu8GTT4kf5rIY3ldbH9KBc0lVbkz8r6
	7TOygcrHzNb7SrbY3lF4bjdkEOieV+9vvDNtoqL9myHsD+Shi1UbHQJJ
X-Gm-Gg: AZFdTZftc7RDH7Pklssm74MjPHQaUeAD8EsYAiRDPoRwG1gubD5yDzNlYinrgBqwChB
	zlRQX9Lzu2IZSHiEX6Jx+JYweD1aotfbmChrpfqls8t9mF51IpaBKYnAuO0ZNagV98axmgJXIhm
	MJifdICb82XbvD/kkQrLROfe6JKk+1XUPVYmleQ/itlaPc7pQ6zxFO05sb4zAwPz7YMM8sytZNe
	2+IePMiVTjN6BPE/ch2iH42TTkmG63lj+MKB36ixRZ1SzfbpTpp2Rb4Mja76UEy49so2rz9tZ/G
	gDdpK+uiL94tevk71c+AWDVYGS9tutLvbDemN9Htt0ytPO5HedIQP1RF2+AkZlaRQNqOy9o7Oot
	mhFpcuvyTsABbooGF1Y9aawjH1EBfqBAPgdbcTmp6YEYtjR0pZSOp1tnIgdXEVMzD/HHGPkXZ9v
	pwqrKwK5oT2ibRYKiA9xsOMGJAp+MkBdpa0R40jfz6P23V5OLoY8UFqeIh45IMamDK4nutUT+4R
	YwIp1T1Ro+YcQSSRgCr8Ablf5OPhzlwHz8fnQGHzrGNfStohCS5swQGoCzofIDGa3T9h8EY2+1C
	iCHkKi7D0qpAj2r4SwqAZEaZIK4s82ESF8lGGARFtmt2+i4Jk35kmgT4+o+QNtZRq/jnOIxZkTh
	0z4oyOu2NXQYcM7I4sYAR2xu9zRCo7r/Jqafxpc3AiHIvmMKQqadgLL7i00RYA11HewIa6wdWyP
	qH9JwFYsu5sXUSWb2Yow==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1bc0b6773d6mr3766620c88.19.1797560214648;
        Thu, 17 Dec 2026 18:16:54 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:16:54 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next v3 0/8] xsk: reorganize struct xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:37 +0800
Message-ID: <20261218021645.7963-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

struct xsk_buff_pool is shared by the application thread calling
sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
processing, but its members are laid out in the order they were added.
As a result, read-mostly geometry fields that every packet needs sit
on the same cache line as fields that the other CPU writes.

The worst case is cq_prod_lock. In copy mode the skb destructor on the
NAPI CPU takes it for every completed packet, while the sending CPU
reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
64 bytes in xp_raw_get_data() and __xsk_generic_xmit().

perf c2c on net-next shows this line as the hottest shared line of
the whole xdpsock txonly -S run:

  cache line            : xsk_buff_pool bytes 256-319
  local HITM            : 2476 (15.9% of all local HITM)
  loads (sending CPU)   : +0x27 unaligned     69.2%
                          +0x28 tx_sw_csum    28.0%
                          +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
                          +0x30 addrs, +0x08 chunk_size   <3%
  stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%

With the application thread on the other NUMA node the same line shows
1394 remote HITM at roughly 380 cycles each.

After the series the pool no longer appears in the perf c2c HITM table
in either mode: the cq_prod_lock line is only touched by the NAPI CPU
and the read-mostly lines are only read.

This series is derived from the previous work[1] that was discovered
when implementing batch xmit. The whole idea was originally from tcp[2]
which is beneficial for different workloads.

[1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
[2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")

Benchmark

  Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
  NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
  Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
              10 rounds, mean pps over the 10 rounds

  copy mode (-S), application on cpu2 (remote NUMA node 0)
    before : 1189320 pps
    after  : 1265621 pps
    delta  : +6.4%

  copy mode (-S), application on cpu30 (same NUMA node as NAPI)
    before : 2263538 pps
    after  : 2289144 pps
    delta  : +1.1%

  zero-copy (-z), application on cpu2 (remote NUMA node 0)
    before : 16.82 M pps
    after  : 17.50 M pps
    delta  : +4.0%

  zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
    before : 19.99 M pps
    after  : 20.38 M pps
    delta  : +2.0%

---
V3
Link: https://lore.kernel.org/all/20261210234743.71506-1-kerneljasonxing@gmail.com/
1. rebase onto recent net changes (cached_{rx,tx}_need_wakeup split
   and pool->sinfo addition)

V2
Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxing@gmail.com/
1. correct the minor description in patch 2
2. add acked-by tag from Magnus and reviewed-by tag from Björn

Jason Xing (8):
  xsk: drop unused control buffer fill helpers
  xsk: group control path only members of xsk_buff_pool together
  xsk: group the read-mostly members shared by Tx and Rx in
    xsk_buff_pool
  xsk: group the Tx read-mostly members of xsk_buff_pool
  xsk: group the Rx read-mostly members of xsk_buff_pool
  xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
    threads
  xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
  xsk: group the Rx read-write members of xsk_buff_pool

 include/net/xdp_sock_drv.h  | 17 ---------
 include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
 net/xdp/xsk.c               | 52 +++++++++++++++++++++++++++
 net/xdp/xsk_buff_pool.c     | 12 -------
 4 files changed, 96 insertions(+), 55 deletions(-)

-- 
2.43.7

