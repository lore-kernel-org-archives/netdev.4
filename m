Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841352;
	b=2GR/HN+gped2VA7p1/TI07pc1LonAY7ZJR3DEwKcIjReOzFM2q8ipTL+h8N1Whhep10H
	 TpASq7u318pOIs6M57fB3GRy9D2QZs3mnx+MTtf9YJMkHzaxdtVhw8U7IR9bIlBft/98D
	 nnsWs0RdGLcom4M+RXbx6DP0eLV1WxOo+x8iWFgMR486n97qz0q3/ln+ascLq4LPVMN5c
	 d+GHq+lWNSDm0uzBccq+a/jtIDBQYTcZeEmFmcg4nLme4gQzbQjWe8I2k9wdg5BD8orIU
	 7QAf5tdaiMVH9gCsBBwUbX+iUxGgQLNfbLFCEzwniXh+nWLkAn/fl8ZtNzN1Cmu7FEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
	b=DGrK0iIJ5K0LIwtCfPAhztDhmC697/cEbaK6Jr7mZ6d2v+AOIYxGmKV7q8SAg2TMqSzf
	 9ijQjvrUyq1Pik7GOlj/2kIsHSNuR6aAyhPlHqPuKLebFHRAc1Z+5kOlw6BocTtIZa+SH
	 GWDu/Z51nNz4zSr4WbCr6eMud0F1m9P15ORYmF5SpZnyBCn3bPn+RQO5G3LFzlpMhAJ4n
	 3ZHirwi6XAFA0DynsXwOGxUvEnPgV2n+bvneFWengsnw9yPHn++U1j1unIyTVumezuSun
	 HKhqAupVqwA+Jno3mktOj8a8BcSzQ19H2j1f4wK1u+0emNorXXS5fIjepFHu7Jr2jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EYiwD6NK;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AFD606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EYiwD6NK
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad2c6491fso94117eaf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841351; x=1797446151; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=EYiwD6NKDYh2u5s7Y/flbh2Ews8cMQXwsmhRZihYYm6AvFtFzptMe+z0vBb/eGv0bw
         dxCSHMDgtRgjKneJIEDXswpqK0wxL9CJxo6tuo0O7AcfGN2Tp5BqLQrn4ZYKceEj1mX2
         SiGASoRo/7UMjC6QNxU1jXSe7UfwFg1BGx6Dxu58xII5kYOGgMF8GEyG2Pl/MU4Hmna+
         DC3JzTRKFm/LvDhUQrScy0UT83HTwbip6nvTSdMia4l0lE68MYsBmKB4A+gJMpL2DVoQ
         U05H+AklrKPq1EZix9R8TfYEMcXG8tIjbgA4/6Jqjfhlf8+jB2+0zaNGFG/IE/Jx3tVy
         PIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841351; x=1797446151;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=i/N8htzjV0M9m64uaJ8VkVkhXW+4KzCTUpUhWK5ultqVQz+P543yrfRVViwboS7na/
         w7JrLAuFzW20CLDB5EJoVhwH4y+J4w0aT/gfglarogUUMZ0h2nBlVDzTVDtex3HdFUmD
         tluufI2QzMxFon91S7qps9yO05gWLwfa+uP3TjrgXYoGE7Ft45qXCxhj6Moee05GlwA/
         CAcXUJgLlsY0srD/wJykCkoXtfk46867BxIVKC80Es+h7AYg1fdBL2iSoAOGSl76ai0g
         Lw114NnE7kptAmbcYco/IfAxW4k4luafy6KzFnbktILzN2DHQY1fiFzK1zJTiPUDu0lJ
         RG3Q==
X-Forwarded-Encrypted: i=1; AL+hErEvEYi7RJOGtB9b+JT7Mltj4Gv86iF8oFb44ajbJg/eHgfJwrt6kR3Awp/ctDPAoUgKiXzI4VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZP7mOC8YX6D/yzoLWe8tBvb8VyK1iZNjw/nWoXc3eaHNfoWwb
	o1qSFyYnmaSDG5rwQt0SBjBnNJs/rZidkBaV1ynEX/oNlQY2WwPyjZDcx0FFHQwGPRvvV/07J93
	NHhqwyZM=
X-Gm-Gg: AZFdTZewuWqtUfo2qrrCRdIIjC/P020tJMzFdV7FOKj3Cugh7e9D0qMr1r4WApoQf3+
	Qh5sWlLN71LmZ9YyvZwuDLh14trDRuxAcgQaXAX9sGOMiuyikmlgDqL47Ponza3yvVyti2bYSnH
	7mFNk8t+BOPn/y07GMWjRSGMUAEEpTzYZEMBfO44AVRlfG3X6PEaNSkTRL6CWF7yJvEknSDBVLB
	RFbXAK8cr3M4NC1oAKerg3GBg+xfOntyMET4NrhtEOSwsQCrQY7/AjmOQMDI6Xc31iThB7X1b07
	Q3++mYgyyMjFexwmW8fHGMGt46b1uNqCnxudQiJJhcsoNDTz/kYIE0tTnhmQVa9sycnbv0k7Fwt
	af2onbU06CRAMGmLDBkCt/mevkr7hrPB7omT1zywL/6yMawNvDZHFw7ii0fInHOkvhCHKskrgAk
	zWRE52zJzzrDX3RbBYq3+HGLLsG6ozNPQy3JD9dRwluYMGluVQHeP/O71XwlbwRZ/gB2BZ0MCd9
	VBUCdFNEu8/pT0inyft6m22ctqWeDtnIVOb7RQinIQZoBmgzqGUhKGIW275JOJBSsXqG3US89C8
	JVly0VfRjlFtH4JufxUYsbP+c+vRXYnKgMzjS21OW6sfCLZzda79tkRjNji1x2lxqXB91/cKxho
	jXhdTvCyNo9wIiLwp1aNCp29GB0coUwslKiL/uKzTuSXoc+Q4KbxxwxNsun6HGjR9ZsUi
X-Received: by 2002:a05:6808:3190:b0:55b:f88d:6e8e with SMTP id 5614622812f47-57faac536cbmr295277b6e.11.1796841350788;
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Date: Wed, 09 Dec 2026 11:35:48 -0700
Message-Id: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2ZkAKuvIdhUdtRRkxr2lo1h
 LtbcO3yJe+/P0OkwBThUM0QKHNk7wrgrgIzanclwbYwoERVo2yF8y/NSeTRxyQao1rqtKauQSi
 TR6ALv7fcafhxfJ5vZNLaWI2RY/Lhs/3levX+pHMtpEDsbdNrRaqVx4mCo/veTjAsy/IFnPG9U
 LoAAAA=
X-Change-ID: 20261207-nowait-vhost-4c67e8aae842
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

vhost-net and vhost-vsock IOTLB message reads and vduse request reads
only look at O_NONBLOCK when deciding whether to wait. Treat
IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
RWF_NOWAIT works and io_uring can attempt these reads inline rather
than handing each one to io-wq.

FMODE_NOWAIT covers writes as well. Patch 1 fixes poll never reporting
the vhost IOTLB file as writable, which on its own keeps an io_uring
write to it from ever completing. Patch 2 lets an IOTLB message write
be done without waiting for the device and vq locks, and patches 3 and
4 then honor IOCB_NOWAIT for both directions. A vduse write doesn't
wait for anything as it is.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- New patch 1: report EPOLLOUT for the vhost IOTLB file
- New patch 2: IOTLB message writes can be done with trylocks
- vhost-net, vhost-vsock: honor IOCB_NOWAIT for writes too, rather than
  have an IOCB_NOWAIT write wait for the device and vq locks (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk

---
Jens Axboe (5):
      vhost: report the IOTLB file as writable in poll
      vhost: let an IOTLB message write be done without waiting
      vhost-net: honor IOCB_NOWAIT for IOTLB messages
      vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c |  4 +++-
 drivers/vhost/net.c                |  6 ++++--
 drivers/vhost/vdpa.c               |  2 +-
 drivers/vhost/vhost.c              | 42 +++++++++++++++++++++++++++++++-------
 drivers/vhost/vhost.h              |  2 +-
 drivers/vhost/vsock.c              |  6 ++++--
 6 files changed, 48 insertions(+), 14 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

