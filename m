Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315596;
	b=biCMDmfnKtd8AC4H/tAAwEBP7wGd0p8MoIZC1L4qmzd+Gledz9WssRZYcBG8v5bqQ29K
	 hyh5TjavqWTruAkwa7zKjW8xPr9aALKRLdkcrxLkgSNt0EdV3yxXGOxd6/5trFnLBDU2S
	 AT+0Hmi2Jd/g6qWQdZhapuQSvQWxBbyYmCDd9dqoDxfE2d5UdrFI+FZjF16PIPpJ/7wXQ
	 szKzjJHGaHXqTIVe4bgDpbIGtXpfV9tKLtQRMQxGkTE7qUPbHBDwuK0JDukIE4qAkdc9v
	 hWsSyKTyFyP3z0JyvZ/eJ1QIKqBzzv8kR8/0H0rhthdblgJmnFV7GxaFhkAY82h76eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=o1+uvADwOJYPvJf0h74q6/kSK0kg0dmdrTu02IKfuOQ=;
	b=GLKnahIoLoQ61tCvFAQsYfkH2RiveTqQMtUQS/sB84TnbAxMWICsMPSIPEfhB0AS+3rE
	 Hn1gsPgT1Aonoopi0/jK7ldKeC7ChlXCA/XdPRF+SuWrOrmSFQSxyoifpdbJgVfhJ/OCG
	 6XVMKjeXTLdNcIQ4ynCEEJq5IxwXR3OpRvFDZHEyB8uY14poXVeqw40UV2jycaHmt9iVq
	 EKPcW0uRXp2quTsOgbsY0GhPiBf0fmulrZNE1sjmgY4HXde9l70rzPop823sJzXNoD/UM
	 ZTr3Gmz+uuelO1brd4fGvjub4SBOYFjlSvAI0kdmj8qgcsyxyr4wLsjxhqPc1ibifqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HLMKzbQx;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8372A60A2605
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8372A60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HLMKzbQx
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k2-00180u-TR; Thu, 03 Dec 2026 17:33:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From; bh=o1+uvADwOJYPvJf0h74q6/kSK0kg0dmdrTu02IKfuOQ=
	; b=HLMKzbQx80oaVskSyL+OsoxQzChvnGCe1XLZxmnOuuG+vp0K4N1f7sQB81rF/5YdP/kRHNQty
	byu2yOPedJ72UUtOdAlSxS0hStIaB2Z/YW6rpQRBU1vJT+p+IlweoXMzAR6/5ExS0IosxSLkwDqRy
	2nVA87+Zf+vp2bFD1A7SEOTLgXXpfc1fO5wvxDRpySqoabCYV2pqH6xQW29155WkAj7LruXDcLmww
	YUW08NEHlm25Nf3WT5PjoLq7wcRR6eipSQWrJQKz1f2Y19EoedESdBg1FDkjsHBEQWB1TJNK0FgGm
	svUpYy96StNdeHuY1Lg7qoHVhS4SsLw+/SAL7g==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jx-0005S6-8N; Thu, 03 Dec 2026 17:33:01 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jc-000rIn-3Y;
	Thu, 03 Dec 2026 17:32:40 +0100
From: Michal Luczaj <mhal@rbox.co>
Subject: [PATCH net-next RFC 0/5] vsock: constify transports
Date: Thu, 03 Dec 2026 17:32:16 +0100
Message-Id: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQrCMBAAv1L27EITaRCvgg/wKh7SuNFF2JTdU
 Cqlf2/0OAwzKxgpk8G5W0FpZuMiDdyhg/SO8iLkZ2PwvQ+9cwFnK+mDqYhVzl+sGsWmotXQhXz
 MA/nTGEdo/aSUefm/7yBUUWipP3G7XuCxbTuykVGDfAAAAA==
X-Change-ID: 20260116-vsock-constify-transports-16f3f5e28bab
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
vsock_transport structure"), which constified the only vsock transport of
its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
add multi-transports support").

virtio_transport structs are immutable, move them to RO memory. No
functional change. Value added: less .data, fewer options to take over
function pointers [1].

File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
Sizes of .text and .bss are unchanged, only movement being few hundred
bytes of the transport structs relocating from .data to .rodata:

                                      .rodata  .data
vsock.ko                              0        0
vsock_loopback.ko                     +384     -384
vmw_vsock_virtio_transport.ko         +384     -384
vmw_vsock_virtio_transport_common.ko  0        0
vmw_vsock_vmci_transport.ko           +352     -352
hv_sock.ko                            +352     -352
vhost_vsock.ko                        +384     -384

[1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable

---
Michal Luczaj (5):
      vsock/virtio: constify loopback_transport
      vsock/virtio: constify virtio_transport
      vsock/virtio: constify vhost_transport
      vsock/vmci: constify vmci_transport
      vsock/hyperv: constify hvs_transport

 drivers/vhost/vsock.c                   | 2 +-
 include/linux/virtio_vsock.h            | 2 +-
 include/net/af_vsock.h                  | 2 +-
 net/vmw_vsock/af_vsock.c                | 2 +-
 net/vmw_vsock/hyperv_transport.c        | 2 +-
 net/vmw_vsock/virtio_transport.c        | 4 ++--
 net/vmw_vsock/virtio_transport_common.c | 4 ++--
 net/vmw_vsock/vmci_transport.c          | 4 ++--
 net/vmw_vsock/vsock_loopback.c          | 2 +-
 9 files changed, 12 insertions(+), 12 deletions(-)
---
base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
change-id: 20260116-vsock-constify-transports-16f3f5e28bab

Best regards,
--  
Michal Luczaj <mhal@rbox.co>

