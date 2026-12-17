Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546220;
	b=KPuoYN+PVAHBxQjWJWRc7Xa2EDtzRGavTjCKyLHkQfv7es2wvTo8dZzR54kh+J00n7cG
	 e+tqhDqKxfI9ZhyIZwGUmBvb1BRecTAnTCgtwlE/OdWkOPwoqQUZxU47keh8cJ4uYJevI
	 dW8ywxs8ooXbEP/fRkQdLFXKDOa4ou53XCHLLhmW2x4MwAGr+uY/n7mIyb0YMVJtCHxXz
	 lUC3uC8hxexZzi4QQHVQ9lFlij0DLK8vGGfEMoDmqqJc6GvrUybWetEnHjR/EJKajT4No
	 AEEn3FRUmrieyrtKuK5ojU+dKw+gTrLQfAUDWczfE6/T5Gep9DqqOUimCbsvcYA3czg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
	b=lDWEpQjJgd5D4q0bGcQARuPoeRivNMk380/uygnxqhltVZkc3i+V6XWr8vtYAXIcQAUD
	 MhIdja/luq1bGiDBouIyaVNKRmqdyqfnDbKcBe26pYkdK3fPX2mBZm51rX3PykOM5/q+r
	 CGlmHY5Rbr95h6F/ONUOP/xsKS7P5rdvfbB1Ve2410ct1/ZHuL8TCY258kQK1Ic/ukzeq
	 7UJJHL0wJqIg7Owt77K0VDY8ug1Wx88VjI6SWlwyrIvYI5dkPx6mCK3VxzYIWbpSvEW3Q
	 t/Qm4CHwWkx4tlD4Ve6z5VpyYk1/gKfmztB4cRw+fC+dMoaWnTp5bNLddS6cqOkHMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PKAVWyWM;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1021E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1021E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PKAVWyWM
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c22aea877so212036eaf.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546219; x=1798151019; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
        b=PKAVWyWMzKmx4pieSHWpGBLIYgfLYX23uI5Ns8/2LOR7TyIvIk+GxVQpAMymRw4JCu
         vdGzAM1Fh3Auso/9/YlBpnhcOb30tFsbz//K9XfNQM6HH4Ye9jRKfWIH4M/4SlWiNOpo
         cnhyfi+WKE/SRzjB0OiyOoxcVdLgr0BmXEGhL8BF2C+l6grn5opF//9g+zMIttKow9yr
         PJnDnl9gxWGJX6KnMxiRbugo5ML1WjuV/m+AJsKDF8Ur5hCnuUa02vwmvKJmDRohNN/m
         cPspM28Ee6zR4nKS+nQ/geFSlMru/kwFTcSrAO0HJ9G1wOTtCGv/iZ7wnFfzPAHUS64a
         fOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546219; x=1798151019;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
        b=jq8mtyLVXwG431X8sMVMLuzaw0/vN6iFhIeF12fRnOOHvKDcmpiHIuVZQBBeAc4Dzb
         b3nNz8TgXg+2M8i93ztFqBM/cIzyDqHgkVWqFRNZDi/91Z/L6lePmADGSjd2D0J+ntU9
         BxtHuiXrsxOs/RF++i1FCE8tLHa1wX+tgcG8jmU9eed2bfGmih/JoRO9Jeq+NyYVT2VS
         GxjtgP0TF7qiL0hte8g9IxXoTeiVZMdy2/qT8o2S0LtbShlAk2ijaKJ9ZU/Wnq+DmOrs
         pJGaV7w1lZwfPktH0VC2dIac9fsPnf3I+TTpZTnnu0pfADQaLxRtz01YsiBr6+hxD3O3
         jxFg==
X-Gm-Message-State: AB4q+uGVHjkDgGLNlvwR2rjVkopUhjO2/KjN+HK89dZlyLiACyXToD8H
	kaSe/ABZONrRkHJCu7SJl0VR6qcC+mLgpiCnN/eLZxFS+3CDJJR9vHPprZSH2hxai4ghADA/wij
	7ZnXIUEUvL/kxU4uNKWZqyEQ6foU5ys2PwyY/L1qFICATMFtkrlzTDz6qu/yw9K87arWg2ibWas
	CY2OT6QZFg60eRETXF333DOO6zx0co4oaE0wSnK40f5b3WffxgZKSclEHtP/va+z0=
X-Received: from iobk10.prod.google.com ([2002:a5d:97aa:0:b0:9eb:3cb3:3fa2])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dc6:b0:71c:6777:fab5 with SMTP id 006d021491bc7-723ab064aeemr3112837eaf.5.1797546218710;
 Thu, 17 Dec 2026 14:23:38 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:30 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-1-hramamurthy@google.com>
Subject: [PATCH net-next 0/6] gve: add infrastructure for mailbox control plane
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Following up on the previous series[1], this series adds
the infrastructure for a new control plane to the driver
using the mailbox queue. The mailbox queue is a new type
of control queue that newer versions of the device will
support.

The driver checks if the device is in mailbox queue mode through
a new device ID and sets the driver in 'mailbox_mode':
PCI_DEV_ID_GVNIC_MBX   0x0043

This device ID will be added to the driver as the last patch of
multiple series that add mailbox control plane support to
the driver. This series only focuses on adding the mailbox queue
infrastructure - which will be used by the following patchset to
communicate with the device. The patches have been broken up this
way to keep the series at a size that can be reviewed.

[1] https://lore.kernel.org/netdev/179124361227.1939764.8129284780606998603.git-patchwork-notify@kernel.org/

Harshitha Ramamurthy (6):
  gve: add mailbox mode helper and prep the reset path for mailbox mode
  gve: create and initialize mailbox queues
  gve: allocate mailbox receive buffers and post them
  gve: add logic to receive mbx messages
  gve: add the send routines for mailbox messages
  gve: set up a mailbox task to clean messages from the mbx queue

 drivers/net/ethernet/google/gve/Makefile      |   2 +-
 drivers/net/ethernet/google/gve/gve.h         |  15 +
 drivers/net/ethernet/google/gve/gve_adminq.c  |  18 +
 drivers/net/ethernet/google/gve/gve_adminq.h  |   1 +
 drivers/net/ethernet/google/gve/gve_mailbox.c | 684 ++++++++++++++++++
 drivers/net/ethernet/google/gve/gve_mailbox.h | 186 +++++
 drivers/net/ethernet/google/gve/gve_main.c    | 126 +++-
 7 files changed, 991 insertions(+), 41 deletions(-)
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.c
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.h

-- 
2.56.1.987.g2ec0ab4260-goog

