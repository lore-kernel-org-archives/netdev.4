Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060246;
	b=OPq4TvW0GzWMqziYuS6WrScrdODluQFmPCL0yeXVcIX2gQIZk/N5Z6dz6+zh+2u6Q+XV
	 L9wzCMXjDm1V6FWP34XCL8ZziPWviiVs0PF9SZqTIVKDVdHfwHbTSBhAhzRWgG/XO41tg
	 0+fELFu2eBku5T2nSqT+BRvic/9uWnMzuDJkoQQP0Zt6tCsf/ErEHH0HRSXpPpEWSn3js
	 +nF8m+5oTSvWIzSyxelEcDBG+A+bYJJ0/9YCMkIlaBBhTp9UFTZNg/6CeUFtevvifiOfS
	 04epUJDcjTCgT1ksPa9hLmsYv7H1AZrTJDjBtFCnCeW6KytTUy7pbX8SJKh7jzSzUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
	b=YSJPHpYgVYPoBzVuSODa5qlxLoqfXxGrTAv3UzSI05Cn5dujT1eAPvSTwCzZqDZRfPKB
	 JCvWHdvZVUpXR4Cq2RGfJ1LYwk6XvmTx9mOnVqL2+BSXtQj4YGZQzQv5IlpvW99VnUnke
	 NWCyxmoqKVjrhqUmtvAYXCKEt2s41+bfKUKy7HpS17FlWKpuGKUUp4y4PrZ1EcpocezrG
	 ZtnCeyC5UCeQ2FCdhlc5JFpp1rkrDJ69eteCtSeuFFc5M+Kyv5G1UV/kGGIguuIR7Nds6
	 rLGQ7I3qMgZyqDcIFTKl8wkyTnSqeU1IqRqOXotqElPP60BzjWnlsEIq8XpmGzq4seQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFk/9VN0";
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C1A606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C1A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFk/9VN0
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso4193240137.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060244; x=1796665044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
        b=PFk/9VN0MrFLFjneVRt6mDt3uGFwihJf6SeINI2c6QwIaKd69L6ZpmYzMssUMl8gBo
         dc+NfkBsiIf2aMUg2y3ZtXHqrwtvdQiXe4hhXKl+Cu13hHXrKzrxGeJzLlUXD0RDtawm
         Rj9aPL6DdjcdNSwGgLaqCAHMjHlHJYsWwg9UwLP8ELeSHwjDtl3hnh/oUGvIIEqQW1a4
         oI3G3htfW4MYEi2092iqiWDUi2E4NxhNkaEXal+w6+ou/aHDPcUpK2rumQ0GFGK211l2
         xHy/GB4bbxMRZxxQpjgolGDFVhtlpbKRQxx8jOabbzVrxVxDdejciIo9JDWRDNd2tJnY
         iaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060244; x=1796665044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
        b=LSljaSDHb5om03MYsRT0MzMoYrROBltI2OLRpiimryxOnJdTu1Xgw+2U1n0xPSyCsR
         XYpxeqgVodVUPGlHmFv7RjNPEP5iPcoKbywRT8VIxhXjMb8usYUyPtr2bpcs8xHJAIcm
         UFG0isG9RCD33qTHY6BK07XpDlo+iHdPLQs0HDK5f9jDYHigwo2qwRUSUgAs++iamMRA
         Du4OWxRl3Sa6AUFzn+PfbrHPuvBZeFV63MY+yiTKX3xBPMoVIjl8OUG5v3pileYoWC+C
         Ws0bJXAdpSJ1R+R51HKtNtCSHBDGyhBv2/IievUQ6UK8IbSmotZLhp11ysAKTTAGfkAz
         AFSA==
X-Forwarded-Encrypted: i=1; AL+hErE1V2B3d05nNiyvzqCrBe+hWVpvaevYlY6pOiP2WlnYYh4MK9ZaVhgnBWDGv729l0Cj67LI3Ao=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KxW6LboIwlHo11Jzh2eOklt2Gdr5sdRsaep1A5941A+AVyS2J
	ucF9ezwDFDT/h3HMKMCJpUWKMcZnYQFohTcDpjm0G03yO7ggQSymcM3tPZFOPYAF
X-Gm-Gg: AZFdTZeCApsgBg1+cbWHJ4khgSKsrOkZZpLLNse8XHY/rU5lyLf+kGRLiW6ikD6uoOO
	hMPIpgGoHJG8lA9dFGEfOozOhTen/SFtywM8Ak4sazy57NyhbFWWYqpXgccp53h4abE4UBp4KG5
	danpW2GVHk5+sSWcvUPmV8Qj+ksM5AKahKov/j9f9wHt1t7aVDJfUknTjL6ak2gHWQibhUSZS99
	/Qt0dSkPYMQLhDV6YJcEaz9KBQwBA7evy9R1wkQN7l7quYSoW1oSLeMtnsJHlfKijxSYYDLVCUN
	4887sh3dXb8EA32Lz6hbQuLFtiYsZCqiHovRH0KtMUrRc1L6UEsEPqRZUSzxPYR3XFSURB5S9zv
	EoqyKD8fbhtqZAjnT6OpT1eUACy0tingBEIgsSIQOFiq8HIE20koYeJritkk339BF3j6uRzxJ8F
	4dFtyNOPPui3V9lfT4SOti/ygSv/g7cDxBHEUAJIkOWUwnufX+5Q5bSdwsccSNmjROaPYePFpz2
	b/yOslsLNAd6Y/Gl//YUhIrqUGchBsf7jBHTqrN9P4QdXYht5w+BYY/2AXecPBWI4dA+T6WJBeP
	AFSB6D4RZRFKVx9Uc9C4x827MlmC+0zhRJwZtSiHbv/YrvhU8lWCyjL+iH7nBW/YnaZCX4F/P0b
	cNo0sv6utlXNUIwhJ3G0tnFLo+pRXSskOrCxHK8J6Khty0rS3876W8nB40jLwgDBLlO8m/x7lXG
	Odwb8=
X-Received: by 2002:a05:6102:292a:b0:7a6:d11b:16ea with SMTP id ada2fe7eead31-7d73935fb84mr20532929137.6.1796060244510;
        Mon, 30 Nov 2026 09:37:24 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm15226884137.5.2026.11.30.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:37:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth 2026-11-30
Date: Mon, 30 Nov 2026 12:37:22 -0500
Message-ID: <20261130173722.334272-1-luiz.dentz@gmail.com>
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

The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:

  Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git tags/for-net-2026-11-30

for you to fetch changes up to 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:

  Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)

----------------------------------------------------------------
bluetooth pull request for net:

Core:

 - hci_conn: Terminate a PA sync while other PA syncs are open
 - hci_conn: Fix BIG cleanup while BISes are still bound
 - hci_conn: Terminate a BIG before its periodic advertising
 - hci_event: Don't report a cancelled PA sync as failed
 - hci_event: Terminate PA sync transferred while not pending
 - hci_event: Don't keep the handle of a failed PA sync
 - hci_event: Terminate a PA sync nobody accepts
 - hci_sync: Don't make a periodic advertising set connectable
 - hci_sync: invoke destroy callbacks outside lock
 - hci_sync: Sync to an RPA broadcaster without its IRK
 - hci_sync: Write the default page timeout to the controller
 - hci_h4: Ignore the RFU bits of the ISO data load length
 - RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()
 - RFCOMM: hold port reference during TTY registration
 - RFCOMM: Hold the listener across child unlink
 - RFCOMM: Close the socket before transferring its DLC
 - RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference
 - SMP: Check the key size against le_min_key_size

Drivers:

 - hci_serdev: stop write_work before closing the port

----------------------------------------------------------------
Cen Zhang (2):
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Simon Mikuda (10):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_event: Terminate PA sync transferred while not pending
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Zhao Li (1):
      Bluetooth: hci_serdev: stop write_work before closing the port

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

 drivers/bluetooth/hci_serdev.c   | 26 ++++++++++++++++--
 include/net/bluetooth/hci.h      |  2 ++
 include/net/bluetooth/hci_sync.h |  1 +
 include/net/bluetooth/rfcomm.h   |  2 ++
 net/bluetooth/hci_conn.c         | 38 +++++++++++++++++++++-----
 net/bluetooth/hci_event.c        | 27 +++++++++++++++---
 net/bluetooth/hci_h4.c           |  5 ++++
 net/bluetooth/hci_sync.c         | 59 ++++++++++++++++++++++++++++++++++------
 net/bluetooth/mgmt_config.c      |  8 ++++++
 net/bluetooth/rfcomm/core.c      | 23 ++++++++++++++++
 net/bluetooth/rfcomm/sock.c      | 41 ++++++++++++++++------------
 net/bluetooth/rfcomm/tty.c       | 55 ++++++++++++++++++++++---------------
 net/bluetooth/smp.c              |  2 +-
 13 files changed, 226 insertions(+), 63 deletions(-)
