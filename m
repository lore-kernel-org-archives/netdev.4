Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813805;
	b=nZjMs10TxH6I1FyZEGIWuIe1aXBUHIsQ+JxlejZnnezVuayPWFo7MchIq5LwElM6utta
	 fSHGBiA6hkvQM+Ivw5+DkRqzeLDQnos9YFWPUaT6MGWtj3ke9d1pIhW5OKg3Z9VidRhBL
	 FQHH68rlmTsjoBeFISY5DRwyBvM0bKVZv80vBF4CY2vF+bpl12j8gHZxCzgQFib09AX5T
	 sszkklVVJNCd50aCaHhMHgo6RuurDClDwCJ7IggD6RZVDcInkmm+f5uf7WmM/gKXhWGQi
	 fvve2Aidt5d7I3yzLc+FX0kbSrpgFDt/NTFFCNuYntlFI5k7yYEOUnCeOBoIs8UUO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
	b=T5ABE4HLxnEjUxdglLSApZoNm5utvWnPaRrCOSe5zZW8+j/h214VDNMrMjP7sCEUAE6u
	 fK+p72HF5/j+jBA4re2QaSQtiHfFMpQgNWNINUvelP1pkZ0seJe6QfQ/UTRBxvzDLJzhc
	 vebCii2hH7kdmvVEkLbvbpHAaZGVr8VnUqTLfiPQlpeCIQ7JLO7e6/g6TGPwjr+oejdMZ
	 EmH2JNmuOuwA3wXQ+AM6umPeTxa0QDRXrkLk1G/16ezxHLJjvnj50DkploDzTg/YTrt6h
	 UCYZOtY+4VHBL4DpeQ8fdFjwcut4tL/mH38URat6z3KZygZFb4V/VS6JKVw9XoDKa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1q2NewD;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94EC606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94EC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1q2NewD
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f776e574d7so86566815ad.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813804; x=1799418604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
        b=t1q2NewDFQgetIW7rrDLFDRAf0GD5Cq6otNUiV/zmeuW3upvQtu7dmu4YurzemKjaG
         kBY55sheKXI0ojUafvqKcJnWlmBz4XCcVg7v9JPODYto0K7YOej285SkefgIS17rIh4m
         C3JnCtqVlwCvZ5gH1Fy5n1/zISbcKq+q8TpNPJrYRbUxLF+z/H9b9hfEWzPLubVQUD1i
         eq8/LfeR87B12DMfels0qPib/QHqs+b1oJOA4zBlI8FqpvqQj6QHjy+OH8ax42o/Jk4F
         9wiTdpibygHms+gL4Emr9/+YoBl/CnV7jHV6Oj4rHZ2BeQWXNqD2n1W2sKXHQ8O22d7s
         +bwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813804; x=1799418604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
        b=r3BTb8ueNgjvXNcZ8ZufjxtC8OGgA9YYvsYxr8Ad0JcMjVg6hh1ytfT7AEsMspFOkF
         tLiQnQSZqEtnOzpm7iQ8TJxE/Gpweu6G4lEYy0oHGqTnYaWFSrHaf5eXo1jKAklweWBj
         Dbu8TQLbTXp9Pthio6fAfk6Yzh/Tv/nJeZdr27nfWBCXQF8ebS/MX5JGmpYRCLQA+c9d
         WYvIXjHiOQdh2enDI9uspK01OW67B5xIUzpnxEdHS9EQnT0CwoA8vrlQM644f7V9UqKR
         IrLiqP5RnHHcsZ8AYOd4OU/LLDbISt9rOyjNBFojRgwZTpTiDI8Qy+5VJO4fil+V2L/V
         QorA==
X-Forwarded-Encrypted: i=1; AL+hErH2C6EUdgMSzAQNNjYcGD+Kjl2Jo3/RdzyLyAQ6cBVd33Nj5pqYnvokjfZf5ZMveNqMDmvO3/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7D0xsVs+3Qomj0+7fJunJoKi7M5EtjYGKSEaBO3l746OtMKrx
	zQhtGfbkqEYhwxxsGNrPiNkpd0Mvh3mIBp3B3fZijgbkY92tpKnlf+/Q
X-Gm-Gg: AZFdTZft8Mg0pbn40O3dKKjxCfCtdL67EorMeN6PdEmiB+145IMJ/l68jM99ct5EgFu
	sZGRZqEMdZjJLbI0T83ArzkIyOWjhsbod5oKBZ+rXV8RrPrA5OZP78zrHOsUMdN1IB9zFlpXsJV
	Ob/x10NYufjLhbrSD+t0I0Uf6iXEcrJJBDOXMHqQjhEapgW3klYkS9vIII7c4ZtKO+O58plg5+l
	Q+DwC+GCy3U4500tSi/yN9pgRRFLFhhxIw2lkE8qZ+qBKcyRXDUr/PAXAXFZcWBt6kqs8pM3l8Q
	3UjVJMV80sGV28mYw7e34X1OLeNdDm/DdvPSwH7ZEanndYWQcOEXmEbThRQopwNuJUrTWqbPr68
	imoU8nvO/ZUTUhXTrBrgMKCCgNxlUCJyZebkKsCvt4u2IvRNEj114tt94sUP1/sU1qb7jcFRLCP
	q+NA59pee2c87VhQqfSDWTZPdblhiRO+dzrCRf44cZbSwa9gCktER6YVmstrwtzIqhRQ61t20Ft
	3vIbXzufVS56wHwWrF9Jz+K8FedQiu3vw5dBQU5noLdnGdr78uUu02s/cB+vjajIxH2byRzsdiL
	VejktiWWT1CrRbRKeXekbUQ7KC+Yn457j+xPb4WqDp0r3koUINKSN/OuYxi0
X-Received: by 2002:a17:902:ec83:b0:2f7:337e:cfa6 with SMTP id d9443c01a7336-2f772128b9fmr319586415ad.26.1798813804162;
        Fri, 01 Jan 2027 06:30:04 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm27214013b3a.57.2027.01.01.06.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:30:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: kuba@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH net] net: check for queue ops before using them in netdev_rx_queue_restart()
Date: Fri,  1 Jan 2027 14:29:58 +0000
Message-ID: <20270101142958.895497-1-vineet789thakran@gmail.com>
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

netdev_rx_queue_restart() calls netdev_queue_config(), which dereferences
dev->queue_mgmt_ops, before netdev_rx_queue_reconfig() checks that the
pointer is set. Before the blamed commit, restarting a queue of a device
without queue ops returned -EOPNOTSUPP.

netdevsim VF ports have no queue ops but do have the queue_reset debugfs
file, so writing to it crashes:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  pc : __netdev_queue_config+0xa8/0x338
  Call trace:
   netdev_queue_config+0x1c/0x30
   netdev_rx_queue_restart+0x70/0xa0
   nsim_qreset_write+0x230/0x2f8

Return -EOPNOTSUPP before reading the queue configuration.

Reproducer, where 128 is the devlink port index of the VF:

  echo "1 1" > /sys/bus/netdevsim/new_device
  echo 1 > /sys/bus/netdevsim/devices/netdevsim1/sriov_numvfs
  devlink dev eswitch set netdevsim/netdevsim1 mode switchdev
  ip link set <VF netdev> up
  echo "0 0" > /sys/kernel/debug/netdevsim/netdevsim1/ports/128/queue_reset

Found by reading the code. Reproduced on an arm64 KASAN kernel under
QEMU without kernel modifications or error injection. With this change,
the write on the VF fails with -EOPNOTSUPP and the write on the PF still
succeeds. Selftests were not run.

Fixes: fc1a78a25c5e ("net: use netdev_queue_config() for mp restart")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Setup: net a3aa9c4fb370, arm64 QEMU, KASAN, NETDEVSIM built in, VF
    created and both links up with the commit message steps. Port 0 is the
    PF, port 128 the VF.
    
    1) Bug exists (unpatched):
        # echo "0 0" > .../ports/0/queue_reset ; echo $?
        0
        # echo "0 0" > .../ports/128/queue_reset
        KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
        Internal error: Oops: 0000000096000004 [#1]  SMP
        pc : __netdev_queue_config+0xa8/0x338
        Call trace:
         __netdev_queue_config+0xa8/0x338 (P)
         netdev_queue_config+0x1c/0x30
         netdev_rx_queue_restart+0x70/0xa0
         nsim_qreset_write+0x230/0x2f8
         full_proxy_write+0xf0/0x158
         vfs_write+0x190/0xa58
    
    2) Root cause: netdev_rx_queue_restart() calls netdev_queue_config(),
    which reads dev->queue_mgmt_ops->ndo_default_qcfg, before
    netdev_rx_queue_reconfig() tests !qops. VF ports have no queue_mgmt_ops.
    
    3) Bug fixed (same steps, this patch applied):
        # echo "0 0" > .../ports/0/queue_reset ; echo $?
        0
        # echo "0 0" > .../ports/128/queue_reset ; echo $?
        sh: write error: Operation not supported
        1
        (no KASAN report or oops)
    
    Not covered: hardware drivers (they all set queue_mgmt_ops, so their path
    is unchanged), selftests.

 net/core/netdev_rx_queue.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/netdev_rx_queue.c b/net/core/netdev_rx_queue.c
index a7261fedd5e7..3ab06c4cc940 100644
--- a/net/core/netdev_rx_queue.c
+++ b/net/core/netdev_rx_queue.c
@@ -179,6 +179,9 @@ int netdev_rx_queue_restart(struct net_device *dev, unsigned int rxq_idx)
 {
 	struct netdev_queue_config qcfg;
 
+	if (!dev->queue_mgmt_ops)
+		return -EOPNOTSUPP;
+
 	netdev_queue_config(dev, rxq_idx, &qcfg);
 	return netdev_rx_queue_reconfig(dev, rxq_idx, &qcfg, &qcfg);
 }
-- 
2.43.0

