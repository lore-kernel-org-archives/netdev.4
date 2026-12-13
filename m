Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175676;
	b=ZnwxAdEdHTvClpD7NUe1FHYxOZSqg+HvcTbgbYngqYhZzTtHku3IzSNd7leNOzZScQIs
	 rIEwm4qiFMIcWd7Mhiiw0tg2tBIHSGgErjlWPsLzfD8RpDNDex31xP217XZLLyVQrA9Ej
	 kinH125pP1vO1TMRmwLTSnaxf02iYp6ntEAQQ1lic/W+2Md5qXYgB/ide+u7ZaloZsUsG
	 9R1c+RSeLdcD1DoxuCumFlFwAIB0icqPRqSLO5L72vsRg9xLPqJlmHKCYSSeNkOApjr9I
	 CKV4bcoQLOuy/WAZKWKr2gCOKwWszSVxrHDbg1FtXr7f21U2WWRjGaMGT6xrz0kphdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4Jfela+fmsmQTV/HRSUOyR9pKvjFSVlhdqZ6CPnpj7c=;
	b=cSkkfDZ2haWHrGtPQRjsWJx7YiDFOYJWBktuRxirQ+SJThjdrJTDaDDteYZbBDNe4V92
	 11d1aS/mVu8vLdX6jpmAXMXtIz9RJdzQxlqC4iHrfsQFCOfynZ01h70yQV3978mAmW7GU
	 wAxZWOB195TX0uisuoiK35cSnMAqja8nzj3gz6WUKJGUNRjkLVWPbZlbfny0j/Nn5aBzt
	 pXfvIPrSi8VfLeOBmw2oKOAcdLEvFdBk0L7lB3RUJLN4gsj8gLoqhWe3wrKYEwRDKxXNO
	 NwffvTLEo9RQ7SlvJyePAFARiekBrqNHBizWuv63vtUHxgK6PvjMstJd8JH0/b4w7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2BLALq;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431A2606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2BLALq
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1144181a91.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175675; x=1797780475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Jfela+fmsmQTV/HRSUOyR9pKvjFSVlhdqZ6CPnpj7c=;
        b=hz2BLALqmXKPk+CNXzx1kaHShIQtq+wSRPMHbzTDmh9eBEjLWuuRWuCesH8MNU/AxX
         PrEPW6PXWDQpEUFdHIXfzEZ3ujFspawrRPzDwp7ee9vZzPWEwFN3h6J6LYuhjriiJKQX
         zkRB1/xQwqcpm4GkdwTWgr4mhIV4WwVI93Xm6ky5z+J9GcQjewQsMUHG9Gkm04Um2u0A
         yUZWRqUQkH0bKVqrNH0bWXunrGPEysOM31bN9hAyl75OOuK7RdkiTGgcuXdtmKzCBaCS
         9nmHA9Md4r41KBgPKPIsJM3/l7iiKP0z4jf9+fZBVdoDgU3ANIPxO6J4sbpZNxqD2JTn
         1kUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175675; x=1797780475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Jfela+fmsmQTV/HRSUOyR9pKvjFSVlhdqZ6CPnpj7c=;
        b=Q5z4vB3XqqzGJg2AnO+GuJel7qzKcKpH6Fg3RmnJoeHUsdNr8KF+yAvBNaLYIS8qdy
         bevubu/HjYovInOklsxuMwPcbECEJUvK3oXeNeLzwbLKJsfCfgFMk/y409SgLLUcZf6S
         +pi9Ctg83MEKHWvZa1gm87H/gvDydnnsjAKn97zFkMTMaR9jB52Ri/xV9vbmjNbQnDQw
         KUSkNjehAROv6OCBkXhFGTJqn6jcMUkcOhjF+OYNjnyHlkrLK4+wPCFa9cfXIxD7MtwI
         0vNODx87VBGkJhIhiJYrNUY2oeLisCHDpI4KiL/ZW2rStTWQkJgGSJHwVu31waCI1JZp
         39Pg==
X-Gm-Message-State: AB4q+uG3UZmKHMJBiis5m8v9xO5GLDHTjECvbk0ILrEofeGeXvLRjegX
	qz0ScoXnNoPUnangqxsekZgPVAvZ53Lc8LEehpUPbZiKIJDi4pUzEb3D4WNblNtR
X-Gm-Gg: AZFdTZfeNmu74AONGkF8ep1qxWGikqwmLV9G83pb3fK9huhn0djnGpb48wGViksSuVt
	JcTvWbVFs9CPemXLjCjkoziTELweBh8ifjH9rcOM/keiWdAf49a+qxDlwMCnipT6KTTLBq6xNLD
	3e9G6EF4AgJbk0BTpO+bSz2fvgeF/vKWgLfUVqqnbTp5Zd4yCt5bvRJIlW9Oh0Iv6a8hZdUbucI
	U/RQNs2+VHfYcS6Q3+e36gljYoJw3dgv98y15FilRRuvICNMJD4OUTZngomYsMav1ykGagBPHl9
	2vyGeXM0rdZZARkCoVvnTN3dgAV0CnYnLcInsM6xrCuc7HeagQOi/gqKWgZNZ5UvT78pcqrvNHx
	wXnJbBZJi4//oSXoGndaFHT7jSMGpHg9iVzS4b4em8ywEKH087PUCHudKVGDhRdaaDWEQKSG0V9
	/BZF2+pueDSAiFFwO2Tpm5pBe0ColyrXlhU1u214t8rAtgxV7B07spLpUxMe9AWV7pCFOkeBZU2
	xQSCSvJGZ3q3TIWd/7rt+2YECYvyCoqtNFESYfAmXc6pm1MB8K8wWzrRppRA8k/ifZ9DB1YBa6W
	UVBZ4MuYLeVNecKXn37HPMNlOhi70Zf6D7mMxwfl/b5jj7F3G66RDxW7NBLqMi6VTC8aQjM/hMj
	aEC2lD13KcIQtiQ==
X-Received: by 2002:a17:90b:2e0c:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b8e9fd88eemr2673523a91.17.1797175675551;
        Sun, 13 Dec 2026 07:27:55 -0800 (PST)
Received: from localhost.localdomain ([2402:9d80:24b:4aee:ec33:9507:378b:2303])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c8d99sm12383859a91.17.2026.12.13.07.27.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:27:55 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v7 RESEND 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Sun, 13 Dec 2026 22:27:44 +0700
Message-ID: <20261213152746.1354-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When a learning VXLAN device snoops a known MAC from another VTEP, it
rewrites the remote's IP address in place but keeps the remote's
dst_cache and remote_ifindex. Traffic to the moved MAC can then use the
route cached for the previous remote and be blackholed. Patch 1 updates
the remote the way vxlan_fdb_replace() does, under vxlan->hash_lock,
and compares remote_ifindex in the early return only for link-local
sources, so a "via" device set on a dynamic entry is kept. Patch 2 adds
a selftest.

Results on net with 1, 2 and 4 CPUs, per selftest case (move behind a
router, move to link-local, via kept):
- without patch 1: 0/7, 0/7, 7/7
- with this version: 14/14, 14/14, 14/14
- with this version and CONFIG_PROVE_LOCKING: 7/7 for each case, no
  lockdep splats

RESEND: no changes. v7 was archived in patchwork without a verdict. It
still applies to net, where vxlan_core.c has not changed since. The one
AI review comment on v7 is answered here:
https://lore.kernel.org/netdev/20261127184010.74433-1-ilskdw@gmail.com/

v7: https://lore.kernel.org/netdev/20261126182329.91058-1-ilskdw@gmail.com/
- share all checks between the lockless path and the locked recheck in
  one helper, which also makes their order the same, and drop the
  redundant lockdep assertion (Paolo Abeni)

v6: https://lore.kernel.org/netdev/20261119095256.42005-1-ilskdw@gmail.com/
- update the remote under vxlan->hash_lock and check the entry again
  once the lock is held, so concurrent snoops cannot mix remote_ip and
  remote_ifindex (Sashiko)
- selftest: pin pings to an allowed CPU instead of CPU 0, skip when
  setup_ns fails, and drop the CPU pinning from the IPv6 case, which
  does not test the route cache (Sashiko)

v5: https://lore.kernel.org/netdev/20261115040609.61134-1-ilskdw@gmail.com/
- compare remote_ifindex in the early return only for link-local
  sources, so traffic from the same remote no longer resets a "via"
  device to 0 (Sashiko)
- selftest: add a case for the above and keep lines within 80 columns

v4: https://lore.kernel.org/netdev/20261113155133.75090-1-ilskdw@gmail.com/
- add the selftest (Nicolas Dichtel)

v3: https://lore.kernel.org/netdev/20261111180001.2475-1-ilskdw@gmail.com/
- use my real name in From: and Signed-off-by:

v2: https://lore.kernel.org/netdev/20261110153020.9635-1-ilskdw@gmail.com/
- also update remote_ifindex and clear offloaded, as vxlan_fdb_replace() does
- add the IPv6 link-local case to the changelog and a second Fixes tag

v1: https://lore.kernel.org/netdev/20261106144406.66035-1-ilskdw@gmail.com/

Zhefu Peng (2):
  vxlan: reset the remote's dst cache when snooping moves a MAC
  selftests: net: add a test for vxlan snooping moving a MAC

 drivers/net/vxlan/vxlan_core.c                |  87 +++++--
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 222 ++++++++++++++++++
 3 files changed, 292 insertions(+), 18 deletions(-)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

-- 
2.54.0

