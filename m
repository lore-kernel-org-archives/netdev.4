Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611102;
	b=c0eOlT7jign9hqyakrhzHSNU2lnzLpVoOrU7gqztYtlsnLB9OZSI8JRojhrHC+6KR5jC
	 eL52uEQCGww21ec6ame6YVFMylVzc48YkUeCCrIzcsfXWlX7oBx9jDy0CjXtHmTWxxWI1
	 au6V9q6rQA6jM/ADoU1j2Mv0MoGwgLRxXzK9BvaJfW2DjoTuTU3odYZBiGS/VgEGyTDlC
	 eY6acX2Iai1c7NAUpTTv9XinOjg41ZfOuFd2POEziZgk+PuJgRgtJvmzWiR7WOB76EfLE
	 FKIudtujfVcvtyu6KfhKgRDZUkUqNI/H2Bu7RkFC1kjOaZwA37oNW/HpfDJ0672/vXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
	b=cBWoMLnYMLdbvH5r50a2BS7W2T6xa/czpFGs9XkauftZGrDjP1L/spdC7wAIDNTnIqVx
	 Nh1dokJGTNdeZnRg89iPC/OMsnkeoIpaSNurbHm/p7MPWLuxvNE8FI+Gx2jF5q3sio+An
	 DVNjThphIpa6OqvJ/kBIp2nYY+Z53DE0Cu27tYumo0CAT558srDfAYceh2xsuvhrzxbL3
	 aPicDkwDftnBYz+EPvxa6/KDOx8MaY9DVbGUylUMs4x/C9jrOCZPX4ljsWQkiRPFlhNFZ
	 ZFRoEGq1F3YRz5hNhI5shDyFSNSEhYF4C5a7O05lnN8FWko/W1dCdTut4SbrDhGCnew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrXrEraT;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B82606A689
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B82606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrXrEraT
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so566587241.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611096; x=1798215896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
        b=CrXrEraT9NFdLcknKHBl+wx0X8Gr06OPPjOKkWy6M149DeEJIuqlsb9ab9PHibo+bx
         2A4FdAPlTlpIge45O6HW1BXkhbrMl2vkFxTnAk6mhOh6azP44zKM1RTtwUTRpRUjEgS1
         huEQNuFETYKkm7LBnQsUXGofwhoP2HzyjaYFRPWo03lCY8LKyHwvPFGFDZXhfvR3FR0V
         A/mjQpjq+8unPtoYCxHbLkeXWs2gNjP/XEy/xaQCwNaU8+MUO6jOaCzOPigV6K7RrmEq
         IxBXWT9HFtdIW8bPWKi/Q6fbFPR3r2nJfxHwxik8qZ+kFPR9fOpewif0HYDH95ILAe0X
         +X1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611096; x=1798215896;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
        b=uSSqNOQK/ntseK9B8sQHjQlEoleGde+eZCFoa15rh52bbsqiDIpyQ9tgTN4jRQazQd
         SVVoTFkJUje3YRGHj4yxyiQkcTPFzUsn+Ue6TY2WBYU5BEoxXo52acK9yxLjVKFm4Tg9
         SPrcSolZYIEp9C3u4mkh6SYOfVjbvAuB8GyCwk47v3ZMCB7ZccBEAlpVtY/V6oSCEymb
         MCXw/4yQHapDJO55kR0PuL+a1gAGbMrSGex4F6aatqXgZZK3SxMLThQdKm2SumbLc3Z5
         PqqqQ2HmmElXd+Qy18E29QO2qhQ00ODO2gWM6tD3qDiWOFSQL3wP7O1PcHp8YAGj4c7i
         3KNA==
X-Forwarded-Encrypted: i=1; AL+hErGYO44HX3QrA3UmuzMYkI0e1XGMI4HwtxKfJ9Lj8YJVdLhlWuOZ5+E9BD77fJKiT3AHjT16PHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFkBbF+pkoyQlG/JOXoE2GqcOLg2lDpmXqbl41rAFN860zEVtM
	jnALtDzWp8srEr5snlc3aUjR2FP8AOahaipl+UEKTXpMuCGEjWTzN+Crjk3/SA+Ck84=
X-Gm-Gg: AZFdTZdVC33yE5BGdTSOnc7oah+tO9EFfaMeIBb8lKGHzAGnMSxWEoPFY192AlGxksB
	lkAh/86g1foboEGmh+XKHGK4N92tamnJPq9zC5kQ6BiSXpzE80fO+bc3yhwJlguSmgDA44Xt4Mp
	IyLECp/lGn4EzziSacdDYY7iBIC67LbB/AE+mBx5GFVh6mhkQ9TF63w70SdXbNYK1WdA0za8uKA
	g0njug3rfKcX/uZ9L/iSATtux3+RbY9dVo5lC4Ul0m1eLxRgfNrMAkMpDqUpl8gBcnL8hqFi3PE
	mwp1G+snIWQGoVyTcx3NAMXDIw3+5L1nHWnQlUQF7JHmmiTBIu0oLXuSt4RUzCO9Ee0YCVEkZuf
	BSHd9DM0jG+xrbR5MzWJKCeW3+GJqYDsFn7TaAraV+Z1uIM5EAV+MiFXhsiwA0yt6bq7bQGjrr7
	oIhRtVrzZ5aBzz0430NfAXFIdvEACqcLRFUHUjGaanNA2/hDhRe0kA/2UNLfeEJRv6n9+VY99UN
	C6cQL3JOPX5x5Tykluthc+D2+8thCVh6BQBkWyuAto/b77Rz0SbrYaFuoVQLLAsGHGbRe1Liaz8
	2rMu6TE2DuVbZJ28RTNWCtvRrTNYvh+8cr1ipL1G1WaiRlb9rITcMQ4UmMBGbuZ+SmzmYtQmSME
	cyh4bNKiR5NgKkh3NNvQrSt+AeB+bAePoJnEusgTSPvAhKDZfHFFgv5fYB26+k2qUHLGZEU4jx+
	Fd
X-Received: by 2002:a05:6102:374e:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd6c338ac4mr2471010137.31.1797611095744;
        Fri, 18 Dec 2026 08:24:55 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3796261137.7.2026.12.18.08.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:24:55 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth-next 2026-12-18
Date: Fri, 18 Dec 2026 11:24:47 -0500
Message-ID: <20261218162448.1993124-1-luiz.dentz@gmail.com>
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

The following changes since commit 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:

  Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-18

for you to fetch changes up to 0c7c851510a20a7151e0df64861ed380f17e07dc:

  Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851 (2026-12-18 11:06:49 -0500)

----------------------------------------------------------------
bluetooth-next pull request for net-next:

core:

 - ISO: Report the QoS of a broadcast from its BIGInfo
 - lib: Map Connection Failed to be Established to ETIMEDOUT

drivers:

 - btintel_pcie: Add TOP silent reset support
 - btusb: Add board IDs 0x0310 and 0x0312 for QCA2066

----------------------------------------------------------------
Ajay KV (1):
      Bluetooth: btintel_pcie: Retry dbgc buffer allocation at minimum size

Chandrashekar Devegowda (2):
      Bluetooth: btintel: Add TOP silent reset hooks
      Bluetooth: btintel_pcie: Add TOP silent reset support

Diego Francio (2):
      Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
      Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)

Guilherme ´Elsa´ Coelho (1):
      Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010

Luiz Augusto von Dentz (7):
      Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
      Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
      Bluetooth: btintel_pcie: Restore the controller after failed PCI resets
      Bluetooth: hci_sync: Preserve errors enabling legacy advertising
      Bluetooth: hci_sync: Cache legacy advertising data after success
      Bluetooth: MGMT: Update the controller on discoverable timeout
      Bluetooth: btintel_pcie: Decide SETUP_DONE under reset_gate_lock

Pavel Shpakovskiy (1):
      Bluetooth: hci_event: keep unrelated replies from waking event waiters

Shawn Shao (1):
      Bluetooth: l2cap: drop empty ECRED continuations

Simon Mikuda (1):
      Bluetooth: lib: Map Connection Failed to be Established to ETIMEDOUT

Timo Könnecke (1):
      Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event

Venkat Yadlapati (1):
      Bluetooth: hci_sync: Check the command support of Read Sync Train Params

Vincent Larkin (1):
      Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851

Yaohan Li (2):
      Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
      Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness

Yuanfu Xie (1):
      Bluetooth: hci_aml: initialize aml_dev_data earlier in probe

Zheng Shuhao (1):
      Bluetooth: RFCOMM: do not match listener sessions

Zijun Hu (4):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a
      Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for QCA2066

 drivers/bluetooth/btintel.c            |   29 +
 drivers/bluetooth/btintel.h            |    2 +
 drivers/bluetooth/btintel_pcie.c       | 1093 ++++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h       |   43 +-
 drivers/bluetooth/btintel_pcie_debug.c |    8 +-
 drivers/bluetooth/btusb_main.c         |   25 +-
 drivers/bluetooth/hci_aml.c            |    4 +-
 drivers/bluetooth/hci_qca.c            |    2 +
 drivers/bluetooth/hci_serdev.c         |   52 +-
 include/net/bluetooth/hci.h            |   20 +
 include/net/bluetooth/hci_core.h       |    4 +-
 net/bluetooth/hci_conn.c               |   10 +-
 net/bluetooth/hci_event.c              |   65 +-
 net/bluetooth/hci_sync.c               |   22 +-
 net/bluetooth/iso.c                    |  122 +++-
 net/bluetooth/l2cap_core.c             |   12 +
 net/bluetooth/lib.c                    |    1 +
 net/bluetooth/mgmt.c                   |    7 +-
 net/bluetooth/rfcomm/core.c            |    3 +
 19 files changed, 1322 insertions(+), 202 deletions(-)
