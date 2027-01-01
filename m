Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832804;
	b=AS2Mn0Ekfmb8RBb0S03nmfZSqb+hT5akmSscF1AOZqnIF9wHYOb0gXdXBYCmIFfmJ9yR
	 6IY3eh1et7wD4D8ZgXeJe88NcI20BXbPlT/VQ9Qr7qMDLIK1cB9sJwdYYATaeaHKuvjgn
	 5hzsf9If8kMeeoqJSsCIF+KxUn+YskYHq8dX+ijTWBPw4hs/JdV/fBwtPp3ZVfN/3c2B4
	 Y92F0qcu1YdaLKofN7VeF4pMzE2Ww8KOMAWsRjoyQYwlq8Yc2l+2dgYQeJgDk2hV4VF+B
	 8NPkRs2LH0mqMg7s/qaGAJfCT+er8ju0gcMqf3KkF0ZBfh7RAHnKdTw26sKwyKaMEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
	b=lyJBiYwqWyk6gDolngqReKKQuETWUmi7NXZTRSQ6kl5BYXi+sGePPt/aE2AREicdJIeF
	 LPoHY049DezaIDWCFh3oj1ryDMZAZ39mPy07sY4UiLdIoqeLBKUKBi1ezfqRYFKhn4GYE
	 Wk7WK90X69gHLp3ATaH+3MEsznhkE/eC3U0s01jcvZpPUGXS11LdPY0YEP93j5qwzs0n+
	 NP4WRT9l/f5nabw9FzgCyqIWdcSAUrlBtnPuR6lX+MKdbsFDKU2gF+A5dHqLAnfchVvbD
	 TGrjwPuSrOe0bk5QUuNCLavLu5kgLCUjPc1oLo56HQ6eMAqLUeJ0Ged8axa5quXiCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25D0606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25D0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c773bbcfa3so956467e87.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832802; x=1799437602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=rdklXVUoc0XRY7Lbi7TxbS8fRHm7Nuh3BXg1tLEHNciI4+esOxi9mvFprxgEZdE9hA
         NT4M7l+hwEsUUspOlf+PaJDWKyhSJUuXfph9pakFdNzxI/YOCCuBr5U1ssJIZnMv+4/Q
         k4X32SK+6XMQC6mvXsu/uyoxFNPIZR7JaMMk2Fl5U4LqL6jL/VO4KYuxV/Avi5pa/3T6
         xtmR/niNTSJarZfUagFSZEd4NJMh7l6X+zRWum1U+jeQH0HPI369sJ6L8D4h2fC+YF1C
         uoejfrAc+tE8vGQRpAVdHMGsd3lsq87/gRjtvU0ag0jsa5IpO4ZWo+SHVfL9GvKECtCh
         /YZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832802; x=1799437602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=wSTqKtO6GoXL7SMhsT3+574kBp2iRiLGgEgrBDFpc1xHdaw02tfeiXXqDYM7w9TNYJ
         q+6GqLKQe/h+/7yNXLGDsvG1ab1bEaw8DtuItmLlCRiNuEiqqthay3Vy82OciZGPgyeF
         dz7ij3NfGSV1u1Fu1aQyRWcNsMfnu1Q901/8BxHqj8hJzRI6aseBrLqE3v3TeyhU6fLK
         w0LDl5SJuaqF5fJdCBLtUeJnz07fHriZxJkYtkSEhEyMz+s07NY3rGIiYc70uv0ZU+4i
         c1R5xguz1BtEXfKlu1dIajs1v6E4g9YWP/dTbvn/pt3fVdYFtZ3mefE/FG4oD7rK5NF+
         4WcQ==
X-Gm-Message-State: AB4q+uGu1jzE5C6nCirrdVh0VxAhlNcz4MIkjwhvHbf8Ae9AEiXDJGlz
	Zk3m8jPyzEB2yfKPxZwSFBJCJTiKTCcWBmNafRkaA2aGrZeDgHExtWChtG+FR6Tu
X-Gm-Gg: AZFdTZfjyjibRbQnqNwE5HwcKRCPFqoZiD0aE6LY45viXw8u9jz2pOsiR65OiIi1UvL
	foG0gEyiTqvea3odGNrlegC3O51I6GY6ASkCsKAennV6eD+gIqcW8yFtsXSoHUFdgOA21rZTP+u
	IvJeGnFRsL5oGsNyCn0XbonCAxWvdfV+juzmAokCZBX0RQWq7VHvTY0y7q/Q6+4ZzVMkvJYXmRk
	AiAMKDrXyx/6rg7uFUsQjLIkjE33ieeOhwIbDb9nvHOs9jjIC0xzMSBxfP2yR0K+4+nII5SJmKG
	Yo9NQt0DOPLlMH02kL8OW9eoLq6yKesy0ZDB3fAJrw6WfMacLCDPfMKZZJ7T0pCHC3HEPSXtWCp
	UerQKcbq1U989m+cTh+imkvW4DQknE59pNLzWzGEb5ROdd4UsrR4gmNHpLF4ES+MLUzp/RlaO6S
	u8dmL6ACRC4XgnM18LRz/YP13H7KgVSLayBzWyORnrTt2Q7tspkKSwYMwRlmsyZaZwYQbBHKBnU
	F8frPVexekfoPP9zDoKVecHahpLLa6Rvfs8k4OTX37a240ZulxdikNaksJuKZvmieUE7JrrbUjc
	IdYsM3PNpqlzGCJMbPRf1mO3I1JXIUWBmgcDt6qSMdrefaW+hiNAbhI1dz0yeyMtj4NsHq81KVT
	uJXaplJlBvhR2ffH++bMOmOIqztrK5QJs/ReftQO0+azmt9fd1ndt1k0nf7AgIqL4j4M=
X-Received: by 2002:a05:6512:110f:b0:5c5:51ef:285b with SMTP id 2adb3069b0e04-5c5a3ae519cmr7253480e87.4.1798832801597;
        Fri, 01 Jan 2027 11:46:41 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:39 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 0/8] tun: add AF_XDP TX zerocopy support for tap
Date: Fri,  1 Jan 2027 21:45:30 +0200
Message-ID: <20270101194538.934666-1-janislacis06@gmail.com>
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

This series implements AF_XDP zerocopy support for the tap driver. Some
inspiration was taken from an old patch (and comments on it) by
Yunjian Wang <wangyunjian@huawei.com>.
Link to the patch:
    https://lore.kernel.org/netdev/1709118356-133960-1-git-send-email-wangyunjian@huawei.com/

Performance testing was done on an AMD Ryzen 5 5600X host running
Linux 7.4.0-rc7+ and QEMU 8.2.2. The guest ran Linux 6.8.0-155-generic
with two vCPUs and a single virtio_net queue pair.

The host ran xdpsock with the following flags:

    `xdpsock --txonly -i <IFACE> -s {64|512|1024} -b <BATCH_SIZE>
                -N {-z|-c} -d 13`

The guest ran `xdp-bench <IFACE> drop` to measure pure
throughput.

For single-packet batches, zerocopy improves throughput by up to 278%.
For batch sizes of 32 and above, the improvement ranges from 28% to 44%.

Zerocopy throughput remains relatively insensitive to batch size
across all tested packet sizes.

Full benchmark result table in Mpps:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 3.02 | +266% | 0.79 | 2.97 | +278% | 0.76 | 2.86 | +277% |
|     8 | 2.03 | 3.00 |  +48% | 1.88 | 2.96 |  +57% | 1.70 | 2.85 |  +67% |
|    16 | 2.09 | 2.97 |  +42% | 2.06 | 2.96 |  +44% | 1.93 | 2.85 |  +48% |
|    32 | 2.20 | 2.96 |  +35% | 2.13 | 2.95 |  +39% | 2.00 | 2.86 |  +43% |
|    64 | 2.22 | 2.88 |  +30% | 2.12 | 2.96 |  +39% | 2.00 | 2.85 |  +43% |
|   128 | 2.17 | 2.77 |  +28% | 2.13 | 2.96 |  +39% | 1.99 | 2.86 |  +44% |
|   256 | 2.16 | 2.95 |  +36% | 2.13 | 2.97 |  +39% | 2.00 | 2.86 |  +43% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Janis Edvarts Lacis (8):
  xsk: remove DMA requirement on xsk_pool
  net: add NETDEV_XSK_POOL_DISABLE notification
  tun: prepare for xdp descriptors in the ring
  tun: add XSK descriptor consumption and completion
  tun: add XSK pool management
  tun: retry XSK TX when ring space becomes available
  vhost_net: drop xdp descriptors on pool disable
  tun: advertise XSK zerocopy

 drivers/net/tun.c         | 434 +++++++++++++++++++++++++++++++++++++-
 drivers/vhost/net.c       |  81 ++++++-
 include/linux/if_tun.h    |  50 ++++-
 include/linux/netdevice.h |   1 +
 net/core/dev.c            |   2 +-
 net/core/lock_debug.c     |   1 +
 net/xdp/xsk_buff_pool.c   |   7 -
 7 files changed, 559 insertions(+), 17 deletions(-)

-- 
2.43.0

