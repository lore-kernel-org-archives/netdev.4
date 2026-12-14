Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246753;
	b=mplV4DabBORCRKTV8dZZgH4XjvQypPkfNBZjzVVTuU+W8Lmdm81t/QcOnwgcOQ8Rl/zD
	 G1SP7pSjq8Zn62qCJlihTJVzNwHJYp0n7gQgnm8YS32/0VlJAmJ/D28dBFPcgCDNxNHmi
	 nqCOUbC/r6pnAAEPM7LF8oHzKc0uomru2JWfas6QE2ldM8TpiFbQ3sNHiRO+WZthDzYbX
	 SbvN305+HgKbY95QTObOhVElhmTiuGoPXyhLF17gGjR7ozlXSO2q0T04FxlzQ1BP5Ar0m
	 qiEnCaME2+/H4cuGBH9hFqyBpQkscTzlh+YaL+7zNR2wsXNc1SkymzsVBdF5ubKVxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246753;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=p/2kSFs/NRe8VdcQ6oS1EcE/sLzZZAgEWbtO6NIvIH0G/lJXjAWRqTQEL/W7R4qgs41S
	 Ak2IrJZKMaeV7wX0+cNh5pRxBDJ86mU5byqxeL9jGudbj34ivl6tS6OFlUgbJDDsAdenE
	 ZS3ePjyGaj16vcSleIruJXLvftRIpI0qcyuClpBiQCT3QbCEtGBBCbuQMdQYfEq6pu0Gx
	 X8oWQEX5WppO3pIHzNp9iliBwShIXWJARwmj5zOSjw54fuy9ZuKbq+fj9wA64sWTBUQRP
	 VquxJuD6wLHXqlVXN+x6juxqvyh1/yNW7skpFnEC2f+jraWkL0p9mdMARWtuIkWa17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13F6606A336
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=VZaysQHjzDkrXMi3F3wPN6VPEQv4vvuDckYPWi4S5yhKyG4mdBIm5/61v3sORIeacMgIHZ
	NcjTbvN6X7W+jw9RC4YpF39zM89tibDxr5f73yT/XiqgTmAnNEeJFy2cZd/rVlsJjaY6rE
	T4jSI97LEW7oQhWSG/2asXVGir7nMjI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-231-yiz4_nrUMh2f14pMreOo3Q-1; Mon, 14 Dec 2026 11:12:28 +0000
X-MC-Unique: yiz4_nrUMh2f14pMreOo3Q-1
X-Mimecast-MFC-AGG-ID: yiz4_nrUMh2f14pMreOo3Q_1797246747
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso22428555e9.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246747; x=1797851547; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=WFWSasFtdYN04E9bHZVlqYYZgfhwkFjhXmI4PiE0+GLzg5D9nbT4zPWD+xYF8FR729
         Kotoh8uvFGGwhCIexE8/+FamI/dOzM7gsVcUaNNaBIv6L7zzR4LD/yif9XP6YNtrL81D
         2PEO0rAKfmCg9lbFY3HxW7V56F7DE7QEPBUxIWsdDQ1FJ/FK3mT3KozPV0QSs2Pxp2pb
         HGCQRV9JxVw8haklhEC4Z87OSZHcPnE0gCRqE5ZKDI++JouoOK+2FxB7ggvDm6ntXElJ
         oLgARMshIHA9XPSwlNyjgG6wexRNwaWMkCmzCKRP5xI/a0B9lw0Q9A8yFkCFOJ8yj+sf
         2mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246747; x=1797851547;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=Q4GtgB6+R7Esb4NR6mM0vxJZDIJDwyZxpNG6hDId+SzpYgQGtLN+VjKYI+iu+438A9
         nTCGx+7uWgZCdy54xeTHPCqsRLIWrTB/YBpXcJLmIRtHR2ZlB67iqB44+pnnLv+vHmen
         OJMVjELsPQWSF6ATQcYuuPYMcO84mrvfbMSjnvkPGpa5102uKToU8xWcLc92lcXs7JTK
         BlQub9brlQIO3DgeysJq2opNArlQ6CMbBtk0B/Q2QaNFFP7qhvLacASUM1/lHDJTWmKk
         pNE+jSLgq3uoFSIEJqROmFASw+L4Fsk7qF5U7xh0AWQIrYxzwMkIxUprVZ4QpjJ3Jnl3
         Ekbw==
X-Forwarded-Encrypted: i=1; AL+hErF3mSq7e6iMVl/0t+53Zhkdbun3thN/Jn7G0UrPyhxIIS+6GIIKJcAWWOBqG6m2e5X8XJjSCHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8DsWoGf2lFfNqNzDpTuyLnxjnnyI3VwB9J/wcD2kYte9Gf667
	ETQA60JuE1p0S8vsTWIP0Wv2lwpIjirtjmHkDheVM4zgfqRYpP7MR4Yb95pdMgTWGi3PpQN0Mbv
	5M1fMUC1LVzM8ERrKyS5qpYEpyfy+w5VW0mCmvtuCHzC8l3meuV/XuwkBcA==
X-Gm-Gg: AZFdTZcnMmSMqkAmqyue1RoOOK4LL4ML9sBFYt22uRSabSTuOamcUI0r/yykvYuINEV
	2ZXh/b09IbodTC0Ns+WrYHLuE2uYuMgloW9E0CdI02xKaa9cmK+iPxMQOjqbVAS40wPPbXte0Bu
	3mh6hx78GtFWwgtNQfxw7KT7rqvii9KishXZjFfnTFsUTv77N2yja4VpQ7EJQ0KY1q6fN5kU6vF
	UGMJQjswn/SMd6hL2ZRiGCU/23jmCTPjhRMxj+XN2irkJOzWdivODhhGODlq43I/PrHs3aXj991
	ZcLFn+3dNXwk7u8XCHYTiPEulAcVobqOmtUYcIIq5TWKN1z0QYN/NS6XI7zSxxI1ZUDqEQ3V1rM
	RnfMK33zb8fH8ImVaRtfaMR/236EPjxo2S8n4J1JL+A==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112516625e9.34.1797246746818;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112515995e9.34.1797246746239;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm250420455e9.6.2026.12.14.03.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 06:12:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com,
	eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com,
	ljs@kernel.org, longpareto@gmail.com, mst@redhat.com,
	ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com,
	raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh,
	xiongweimin@kylinos.cn
Subject: [GIT PULL] vhost,vdpa,virtio: fixes
Message-ID: <20261214061223-mutt-send-email-mst@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mutt-Fcc: =sent

The following changes since commit 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 4d74498026f88e542cee8d8f95d6dacd8815e03c:

  nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails (2026-12-04 10:41:36 -0500)

----------------------------------------------------------------
vhost,vdpa,virtio: fixes

A bunch of vdpa fixes, in particular for a regression that made it in
-rc. Pls a couple of fixes for very old vhost/virtio bugs, but
the fixes themselves seem rather obvious.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Nikolai Dokutovich (1):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Yuho Choi (1):
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

 drivers/nvdimm/virtio_pmem.c         |   1 +
 drivers/vdpa/mlx5/core/mlx5_vdpa.h   |   2 +-
 drivers/vdpa/mlx5/core/mr.c          |  23 ++++++-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    |  18 +++--
 drivers/vdpa/vdpa_user/iova_domain.c |   4 +-
 drivers/vhost/net.c                  |   2 +-
 drivers/vhost/vdpa.c                 |   5 +-
 drivers/virtio/virtio_balloon.c      |  59 ++++++++++++----
 drivers/virtio/virtio_ring.c         | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h               |   2 +
 include/uapi/linux/vduse.h           |   6 +-
 11 files changed, 222 insertions(+), 27 deletions(-)
