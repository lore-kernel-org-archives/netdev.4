Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673236;
	b=HYBIGrIqnINlnnlCQ0iRVtCIHPOozSDZCyac0D2tFFraPWkJodagYey7/k5LhDHS1j7e
	 j9j14wlteRmGXqrxZwNruvEagj40a6/zxQiFk1gwdD/A2FY0Lc6A++XdnSdDFNdvvcocp
	 XVBCST8He7KMB0n7rKU3V7R0KkaLCJcEUpMvT/+ED4DDfueCQS8R2SVXj73OYzztAcB+j
	 XXkA4ac+Sj5/BvRQoMCDa0HMDmCII2tJ69Hi17nkYYfkxvqzYRxC5WpscDcmkNDTvC2nj
	 kQSM2V4RRJQopDrbIRbfAa40QTfapS4mKXA+1h2DwmXgFfXJZX62aSiPlWA2bUrIe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KFSnlsvFqAyYxptSe97ZqTCVwrL5mWFab12XQhswHjA=;
	b=1vulYnPc8iiN7i7kJCLd8XXbN9vq3FcnCXb1kBKLG+APcaqCMPFtNbCEWYGOJYi+Z2hX
	 w0CfJMfnIC1Vbz65uPw4lnF1V6T3wkl8itplT6NfrEzhSxk07mppetFZIO9YMub2BMSAd
	 /HVEgBi02hp22tkXKXCxOlG9UImma2/3ySJZT5GB14Sm8PnXlUSAz2jcIKC2ktggHVkD6
	 vjwEQiXZuPGhkgFADytuhJLnns0RbLxTpq/IlEQx+Afp6HquJWbmbusYlItLM8LveMh9F
	 gKMqCK+VABP0RifiuUUv5JJR/Gd+6/PyZsH6axUaxzDNhgQGU6pQYhRhP2uMZt2iIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QZ7h/zj9";
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4249606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4249606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZ7h/zj9
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso500226e0c.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673234; x=1797278034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFSnlsvFqAyYxptSe97ZqTCVwrL5mWFab12XQhswHjA=;
        b=QZ7h/zj9pY6EyZptF0NMMWWyPz3gW9nl8Gdole68QNmakwk0mEQj8Ncn5FLfinC1Lb
         x+qdy9lLZGQqJg1XJoA5aaVt/HtoBg+hix81+GZbpJRaeT5BVuqBMkvxtM916R+O8CNa
         teXASz4sCFVfMNERsrAyTTRln73F64TfF9sqbbsxyBuP77OoQRXjaDe0u5/CNZLBndBd
         qmQuOrAsnhN0uYpmzRYAOLhuprXLGLvhFQsV98j6wDIEqwW4h8BPoS+6HEbvkSmtSu4c
         IXuLLPeO0ZHrUR0zt4uPV66c5dPAcjEUcqLuIkKFzqegW/1X/FCLfS7/zU819F5aNepd
         eZ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673234; x=1797278034;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KFSnlsvFqAyYxptSe97ZqTCVwrL5mWFab12XQhswHjA=;
        b=k8A1zdaLAADoPOfZbsJG0F9InmNWMoJnFUnnAgrEHc1ybFUEm5Wl3vrJuUDqcgobR7
         YdJblPgAGWj1GWxuBUqNIVVS/5o8xZ9Gx1/A5eAFDt9vMJ7d8p8bHnpIpvrF74hMi3dZ
         EH6+Yn+SXhCe85EnC11joq2zIlXD1SzH+O2BytYEIG8xc2LNfSRqekYU2D101IMFORO5
         uuOOHlsxw+MwMvuESYWWX6T4M7jEPU46Wxul0h9p5R8BjBiuV6GcmxB2uQD04rjIvRpA
         BqYnqsZF0M0ueMM4+aDE5pZni1ebcnA9EfaaCmeSBodKgNbdYNTvn+x6UsrkoGldGpLr
         Qk6g==
X-Forwarded-Encrypted: i=1; AL+hErFezhdjN9t/NPwxGIErEOF7xLyvAwilICayLPbZ4FIENBAFnHfoUD60fQsUNeNqqaFhSVGYRrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqfEFrXOCe7B/71LCSrFeRi697iT2fDfcGhiy8Zp1vYOoKMk14
	L8vj+VHUDPXcajn116/yl1pJWS65bm+pPFSzcgsQFki1/yp3JFej1NMyav1uLi6m72k=
X-Gm-Gg: AZFdTZdt4UgyNFRF511OmuMR+Shmiiw0czgNfYXe83f+t7+NXVgG8ZDlzxM4DvOURtN
	uARTJqubwVHamsEPIicXO1DwL4nQp151bAokd1kw7a2i3Gfj7g4ZgVzm03YOo8Csnh64Xn4TOH8
	gEnYWpH5NR6rWfJnthiXaD3p26nM+Xt2XxR8LvJp/l/02wM7GJm8msGDgm9Ma++M6eJQvP5uwAT
	VVDx9hT9f9B1hgVOE6hgvnj/MQ41MphFYE15HwX9vKV+7A9Sw8btDgtB0TGMH/fNma3IVQa+PZS
	IOKCWvlB4cS1yzDZkrOW84nUqHRd/QIcZUeg9Y4xmIjGaL5dIH/s0K60WqryHbfjTfukIlMjMCn
	ohchCOhQpMVqHb08FeWPJXTtKLyFCUqzQiW03XXbN74sIdWqvG6I5k11IoxUbczpDMQqxFqkll3
	ZzyGftykxgb3k7/4RXFfBAADIHDDy+MDA3gKsekLnOWYTl8fMPxS4i/XwwzcsJ9gUvUTX0dJ5g4
	aE2eUPn4qvFzEHzaEIVDv+k0rHz3mDxiM7Z8F9FaJsPuKn4YEYT4vhoRz5NT5hwJEAkweVxKJmj
	/z6Hr4/uI+wyWqOPFeAWya8UVQcmQtCyDQo/0Y7eTinxuYuf3osbuuzD6uDziqVCIDUhCu0zU1z
	CfpkkGcYRf3FvjlScQdNyRr9FC2AhdwejrAjSW9y75NpnSXBqNguHe+I=
X-Received: by 2002:a05:6122:6c15:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f039946638mr3721826e0c.15.1796673234520;
        Mon, 07 Dec 2026 11:53:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f035a0bdb9sm2759766e0c.3.2026.12.07.11.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:53:54 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth 2026-12-07
Date: Mon,  7 Dec 2026 14:53:45 -0500
Message-ID: <20261207195347.2245531-1-luiz.dentz@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:

  Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git tags/for-net-2026-12-07

for you to fetch changes up to b8897792d795f804fd2ae4ebda050aa26ea99485:

  Bluetooth: 6lowpan: unlink closing device and protect RCU lookups (2026-12-04 11:05:55 -0500)

----------------------------------------------------------------
bluetooth pull request for net:

Core:

 - hci_conn: Don't leak hci_conn when dequeuing its create command
 - hci_event: Requeue failed name resolutions
 - hci_event: Use the fallback address when no Local RPA
 - hci_event: Disconnect if the encryption key size is not valid
 - L2CAP: Don't lower the MPS of a credit based channel
 - L2CAP: Fix deferred LE channels being disconnected once accepted
 - L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
 - L2CAP: Fix leaking sockets released before their channel is deleted
 - L2CAP: Don't offer deferred channels before security is met
 - MGMT: Fix Read Advertising Features hiding instances
 - RFCOMM: Reject listen after socket shutdown
 - RFCOMM: Close DLC on TTY registration failure
 - 6lowpan: publish netdev after registration in setup_netdev()
 - 6lowpan: unlink closing device and protect RCU lookups

Drivers:

 - btintel_pcie: Clear bus master before freeing DMA buffers
 - btmrvl_sdio: Bound fw dump count by memory table size
 - btusb: free skb and setup packet of deferred TX URBs
 - btusb: Add QCA Rome support for Surface Laptop 3 AMD (0cf3:e303)
 - hci_serdev: Unregister HCI before freeing the TX buffer
 - virtio_bt: fix skb double-free when send fails

----------------------------------------------------------------
Bilal Yazıcıoğlu (1):
      Bluetooth: btusb: free skb and setup packet of deferred TX URBs

Cen Zhang (4):
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC
      Bluetooth: RFCOMM: Reject listen after socket shutdown
      Bluetooth: RFCOMM: Close DLC on TTY registration failure

Daan Bouwman (1):
      Bluetooth: btusb: Add QCA Rome support for Surface Laptop 3 AMD (0cf3:e303)

Dickson Wu (1):
      Bluetooth: hci_event: Requeue failed name resolutions

Enjan Chou (1):
      Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Iaroslav Voitovych (1):
      Bluetooth: MGMT: Fix Read Advertising Features hiding instances

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Luiz Augusto von Dentz (5):
      Bluetooth: hci_event: Disconnect if the encryption key size is not valid
      Bluetooth: L2CAP: Fix deferred LE channels being disconnected once accepted
      Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
      Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
      Bluetooth: L2CAP: Don't offer deferred channels before security is met

Maoyi Xie (1):
      Bluetooth: btmrvl_sdio: Bound fw dump count by memory table size

Michael McAllister (1):
      Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Mingshu Liu (1):
      Bluetooth: virtio_bt: fix skb double-free when send fails

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Simon Mikuda (11):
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
      Bluetooth: L2CAP: Don't lower the MPS of a credit based channel

Weihong Guan (1):
      Bluetooth: hci_event: Use the fallback address when no Local RPA

Yuho Choi (1):
      Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers

Zhao Li (1):
      Bluetooth: hci_serdev: stop write_work before closing the port

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

luob87709@gmail.com (2):
      Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
      Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

 drivers/bluetooth/btintel_pcie.c |   4 +-
 drivers/bluetooth/btmrvl_sdio.c  |   4 ++
 drivers/bluetooth/btusb_main.c   |  24 +++++--
 drivers/bluetooth/hci_serdev.c   |  44 ++++++++++--
 drivers/bluetooth/virtio_bt.c    |   2 +-
 include/net/bluetooth/hci.h      |   2 +
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/l2cap.h    |   3 +-
 include/net/bluetooth/rfcomm.h   |   2 +
 net/bluetooth/6lowpan.c          | 142 ++++++++++++++++++++++++++-------------
 net/bluetooth/af_bluetooth.c     |   6 +-
 net/bluetooth/hci_conn.c         |  47 ++++++++++---
 net/bluetooth/hci_event.c        |  56 +++++++++++++--
 net/bluetooth/hci_h4.c           |   5 ++
 net/bluetooth/hci_sync.c         |  69 ++++++++++++++++---
 net/bluetooth/l2cap_core.c       | 122 +++++++++++++++++++++++++++------
 net/bluetooth/l2cap_sock.c       |  49 ++++++++++++--
 net/bluetooth/mgmt.c             |   2 +-
 net/bluetooth/mgmt_config.c      |   8 +++
 net/bluetooth/rfcomm/core.c      |  23 +++++++
 net/bluetooth/rfcomm/sock.c      |  43 +++++++-----
 net/bluetooth/rfcomm/tty.c       |  54 +++++++++------
 net/bluetooth/smp.c              |   2 +-
 23 files changed, 552 insertions(+), 162 deletions(-)
