Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891958;
	b=Z5COF6K0ByMQxg+DTxdSQaNsoTi56zje9OK5L8PlGj0zotaKgFfIWhxtNXDQvyu7xCQ2
	 tNokx5FQHNarSLIB7zg1rYYM+M12i/w5cVLF6J5WW2wgryIbwGpZREylj6ZttVTlG5tc4
	 Tt6VMXH7xMvZk7BMqB8ltygVU/ywm7Tv8aYChZeO1aJmwguoAHnSP9QGsXxPdItE11pdM
	 JB5FIZZwAx2MmVETtHzGiE3l6o88KMISqiAlxDn1gJsLlWSjAlA5xMmSlZScEl3VOJ2tF
	 BNUBYBT/LLoTUu0fa63l0+OGMFmHtoVjl178jVbi3H8t4xdkgIb7By018oYPCoEmGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
	b=ydHVu8ZFXa8T9/EZJrQbu8Izu/zY/QmBFIL1/YW8jYyWmhvVN+rt7fuet3l2nh98mWWS
	 Ij/iMu0Z9R/PS57kiMrmc6OvmZRHHOtGrlXY4x7aXwXlGQo1DaQZOQc3jziqvRs3W9l9N
	 iwI3UAe70dNP1IcykTStV71ZcyvYX3tdG6fH2FmwlLxzes2jPbrIj4nHZniVL1YhEle4G
	 PPsWiEvTw5AEHoZMXhBJUbs0/L9LODuFkVdCQA6ZrFxIH7Um/S2K6TPmlbhIdFTEoKkLZ
	 ZbVlOzNd1mvysv+48vHFhUvwiQtM2YCnI9RS0JNtqv+ZjOHTiSBHdal7FpLHKQKLL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfC6ozJm;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43EF606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfC6ozJm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso359444eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891957; x=1798496757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
        b=jfC6ozJmM/yG9FqZdm6Xvw4GOdGRdJunFX5njtrxdGNNfpXObJlNlZ0JBNF0Tu2dWN
         CUDF1RnBa3+zNFvT20gykqcbjGMkKFGF06Ds6OKXcQkDG1vmd8Dg6u0g1wtYv1VUtyWJ
         A5J20CEN+ZKmo+cF3Z7bVB4PX+EAgBsiJ9usxF6h4CBCjQeyDpunm2MhSYtCLgGnvXxL
         7WATq9IcLrENhwqwUen2h0z03iUigoIBszwSfJrmJ6HutVgtg7S5yg2xxzVpM16OdbJr
         /XQTk49rJIfMeFThGZksrLX/unsLVxOyd2hakcRv3GvNyNioZLCgzKY3+GD1cHn2V/VQ
         ET6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891957; x=1798496757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
        b=dlIpuypnzwpssYa2eU80Z7fc7BFH0UIDWApG8khmZH8Gyr9JVmEZO4yP9Bt9k2ydND
         Ocr5ItZjEhQQiOkgdXdSbtYvz0Cpl6A/hFSU3fC22p+XT4IKtr0Q4LLPMH3uf2WcqBdR
         tt78WmEp856KI7c5hyf1CkefnUODaEXq6eQUqKA2iwMlyHTrMC/dCoi+N155QBztsvda
         Ys3eSfDhLQN6cswZHodsrNaM8b6y6XRUdWBTUo73wYa29B8LigUM9bXMYNm+rtq0DVvn
         4In+9pv7ZsyZH08DryUM8/DLJ7h/gZrRsG/82GJ3pDD6RNwlpgEW2WxnS6T9rfLiLOJj
         K4sg==
X-Gm-Message-State: AB4q+uEEZDi4nroWgS0s6eQvwsdvWCqkqgRuMsVQlbjNAl/sc95w6RWu
	FcPhw9JV/6RhhHTsW6vqfFOpTNcI1ih1GmLyqxX8GIGScxNan+U2V2UN5C6QOcat
X-Gm-Gg: AZFdTZflG+4uhAnhn/mLxWI8gV8dUnIo/liUeSfdT+8ymd/3js38FjZ2d9dlCiSAr0S
	AvOBuslEGq3fVRM6QW0IWpOshuqaNwxwFTDxmePRQoACFw6x6Re1GMflHQ/qQUWewEHJgglnI5F
	VSzVaTu/P115IVYf7Rc6uGZFjqwEZdTkuUCjI7q+HURWSkdn2RLFCGpcHdeTAOQ3waoOtAKdPy/
	WSDUbON8sfuM6ZN2/FXoXT2TbZs3Rwi72Ze6NnoTJdjjtvMN0YE4IAcPYLJGqA+Y711gnvXqqdo
	wxR/Ulm7C/Ngt8JkTenoKEeaOF7t29/SJj0WfBRGDnYQChNrq/H8PR4G/TXfvReDcMGlyE6DLrm
	LBhZ79aPBpVUh6mlfwDx3T1sY2vnfQqBfOBXg4JNE+c0XfJ2TlbRAxxvcyHHpSxanjCuDaaqrSF
	r0BP88RsB2FdbHbreKqjVZm/Jtz09zR/FDztWSjpE2dNypig2FJyTCMw9irPwSpseCslZT1WTCp
	TpjHQ9/BXOc7D0MgT0FhJZggITWesElZGxIsC0Lb6EqyCHIuJghlHWLaZvILkXxq2N5EsMV+SYD
	fwTP9y0mFfEPC6fPO19qpkG2VgoC2UqFZ4rJaLTGqaEa58UOp+GnkJXgFy5ABgnsONRPLHDguWf
	fH6JFWUqvO9SPAb3Sm3/IPPWcEGGI46QHPRInGxIEL4F6xiG7FBGpOlQy91TBysLGZQ==
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr13560791eec.9.1797891956567;
        Mon, 21 Dec 2026 14:25:56 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:56 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 0/2] vxlan: FDB entries with a different source VNI
Date: Mon, 21 Dec 2026 14:25:52 -0800
Message-ID: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Hi,

I added an FDB entry with src_vni 300 on a VXLAN device with VNI 100
and no "external" flag. "bridge fdb show" listed the entry, but
"bridge fdb get" could not find it and frames to that MAC did not use
it. Adding the same MAC without src_vni created a second entry.

Commit 3ad7a4b141eb [1] added src_vni so that one FDB could hold the
same MAC on several VNIs. For FDB adds, bridge(8) says src_vni is used
only in external mode [2].

On devices without "external", lookup used to match the MAC alone.
Since the switch to rhashtable in 1f763fa808e9 [3], lookup also uses
the device VNI. In this example the kernel stores 300 but looks for 100.

I see two ways to make the two agree:

 a) store the device VNI in this case, or
 b) reject a source VNI that differs from the device VNI.

Which would you prefer?

Patch 1 does (a), because the request worked before that commit. It
has a cost. Even before the lookup change, "bridge fdb flush" with
src_vni 300 [4] removed this entry. With patch 1, src_vni 100 removes it
instead. Link down also changes: a dynamic entry with an all-zero MAC
and the same mismatch now stays in the FDB.

What I may have wrong:

- I have no report of this from a real deployment. I found it while
  testing bridge commands with nlcapgen. Perhaps nothing sends such a
  request.
- I ran FRR 10.7.1 with one L2 VNI on a device without "external".
  As I read its source [5], and in that run, it sends the device VNI
  as the source VNI. It behaved the same on net-next and with
  patch 1. On net it also behaved the same with a test change that
  does (b). I did not test L3 VNIs, multihoming or other senders. I
  looked because an earlier rejection in this code refused entries
  that FRR installs [6] and was removed [7].
- I based this on net-next because (a) changes behaviour and there
  is no Fixes tag. The lookup changed in v6.16. Should it go to net
  instead?

Three pings to the MAC over the VXLAN device, with the entry above:

  parent of 1f763fa808e9    3 replies
  1f763fa808e9              0 replies, 3 dropped on transmit
  net-next at 73726e7bf8e6  0 replies, 3 dropped on transmit
  net-next with patch 1     3 replies

These ran in QEMU over veth. Earlier, on net at 3a45af2378af, I ran
the same test with two cabled ConnectX-4 Lx ports (mlx5) carrying the
VXLAN packets: 0 replies without patch 1 and 3 with it. A distribution
7.3.5 kernel behaved like unpatched net there. I did not test the
mlxsw offload path.

In QEMU with KASAN and lockdep, the test in patch 2 failed on net-next
and passed with patch 1. fdb_flush.sh, test_vxlan_vnifiltering.sh,
test_vxlan_mdb.sh, test_vxlan_under_vrf.sh, test_vxlan_nolocalbypass.sh,
the FDB nexthop group tests in fib_nexthops.sh, and vxlan_bridge_1d.sh
and vxlan_bridge_1q.sh passed on both kernels.

References:

[1] vxlan: support fdb and learning in COLLECT_METADATA mode (2017)
    https://lore.kernel.org/netdev/1485932395-58422-3-git-send-email-roopa@cumulusnetworks.com/
[2] bridge: fdb: add support for src_vni option (iproute2
    c5b176e5ba1f, 2019)
    https://lore.kernel.org/netdev/1551677192-6244-1-git-send-email-roopa@cumulusnetworks.com/
[3] vxlan: Convert FDB table to rhashtable (2025)
    https://lore.kernel.org/netdev/20250415121143.345227-16-idosch@nvidia.com/
[4] vxlan: vxlan_core: Support FDB flushing by source VNI
    (a0f89d5e68b6, 2023)
    https://lore.kernel.org/netdev/20231009100618.2911374-6-amcohen@nvidia.com/
[5] https://github.com/FRRouting/frr/blob/frr-10.7.1/zebra/rt_netlink.c#L4009-L4035
[6] [REGRESSION] vxlan: duplicate ICMP replies with nexthop FDB
    entries after 3fa64d86fc64 (2026)
    https://lore.kernel.org/netdev/20261028142928.GA8406@techfak.de/
[7] vxlan: Stop rejecting dynamic FDB entries with a nexthop ID
    (7308ef8b4a67, 2026)
    https://lore.kernel.org/netdev/20261030133750.28668-1-idosch@nvidia.com/

AI coding assistants (Claude and Codex) helped to find the cause, to
write and review the patches and this email, and to rerun the tests.

Thanks,
Dave

Dave Seddon (2):
  vxlan: use the device VNI for an FDB entry added with a source VNI
  selftests: net: vxlan: test src_vni without external mode

 drivers/net/vxlan/vxlan_core.c                |  7 ++-
 .../net/test_vxlan_fdb_changelink.sh          | 47 +++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.56.0

