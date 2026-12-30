Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667509;
	b=OH9GtQyBjeV2wWniQ0tXa8RgAaVcVMTcOBus/1KsQvR9JUMtz8bLCsV2Apfh0S4RnSP6
	 l0DnbHNaSGvIy3XKfBELozsHMnjPP28CLHHS0Os983RaPvqR6Mw47I1XNI5gMh72V3S/e
	 PLTV0IpczU4iov9CQPff2YMsdLjttrsssLU9lJFi/V7XMZgtXaJA6oCOmM1boZ+uCWUYo
	 ZHWYCtvDbRkeEPuS0eSgpYtDs3SgRyDhGiDMod7GnYrmdpeSiZZ4dIkulqx4DNORJjJ2R
	 5twrA2Zjam9ZMfObQ2fyRMXFuI1DEOVG6s7QLzqqAnxfihq3gV4J4XiEEOPzHuPw2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667509;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=ztjT9KE1XCC7/L55UrfewOvWUTJzWoLXH0g6kLkNptho7VQJRscy2kf5L+aBF7x1guxT
	 IJ7GlFM7OcgwAfW79IM7scRvt/csA4D3VaXJa3i0pxa2LR51Yfy3qKEsp0XJQuJPHLmpw
	 N3gBsEHALbjwLrjl498PbqeDmUbI71FLqZ1oYx2Osnd8Xw4hVNY6HQqQv6OPdqFhPHFCX
	 QNoPpinE7SWYH4EJPuHCWT9/okPQoh1fTAhkDUjPSwTql5RRqZzaXaKB/JWL7fSHvYOdE
	 QuA9zNPEWI++1DvRqqbG/18yUN5bwYP0/F9wZ/NNIiiGouLkuTLIluWUrK7hYFqckZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DEA606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DEA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798667507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=YxE4c7qQs+DunKO8pwbjW7duF/XpO3Hg52uyOwS0Efhzf737xmTim8Y3NLQjho1Z2qF7Sk
	cP9ucnygXQAHYw2GtgtTh0La2kqT7Zrc/BYD92+RENmeCmBWp0+Opg9nk7RSaoLPVEmgNr
	B7QWGDh0a/vtRhol/5ppZkwgL87TEbU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-t9UT4PWLMhKgvIsQZ5wedA-1; Wed, 30 Dec 2026 21:51:44 +0000
X-MC-Unique: t9UT4PWLMhKgvIsQZ5wedA-1
X-Mimecast-MFC-AGG-ID: t9UT4PWLMhKgvIsQZ5wedA_1798667503
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efeee02543so4923061f8f.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798667503; x=1799272303; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=EWx1gqZPIywe35RtPeqiUIFe1StyMO7eEA5lea7NBmDwo5Os9iBQfYT5ANZELZPcFk
         YtgmsefjyV5eBFebO9n2nrwJujmbNReAKpx6bBfvOyeKbFEkIVxcHKXU9ApTW9nUZTIQ
         Qc6uOSqHsHTusIZ92UXpqYjGFkDE1T8A0uYWsM49xBLKkZkl+nmnlzCWHWeUVO36lVH0
         qlwz+2hODY5Ta0suigSDrNsVHPDOBhjDIbRwErwSGLFkmm3gwSDZBNnMnLvlbjPuygFN
         QPIyIKg+mDhpshIpvur6uUTU/9/kkee1tkLt9CyNAJi2yxO9wVl6O2QUtLTsmU5kADaG
         4Qsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667503; x=1799272303;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=WUeXksgA22v2lTXP4KBhPD6dsojNdDXeKNQQ7KevkyMqKQHKWUOUBcjISFNx3gNBnV
         Cz2eJCqLm7ufKZ2sagwouidqosY/ksN0BUrrjwybM/l7lsPpDgmeTFuU9t5LdaIwO6Mq
         /zZI57dNhmd59VZwB/NaCH6EkjaVtXOCh/zstwynCH+JLcqAGVTYyHVzNKlf3axRGtuU
         nY/h+R6Bqz3eoagJQ9InEqgxNUH5cbZxP4XEf+lUSbRQhkY5D6G/OHXLomPsC50cVpji
         GqwHy3RYQzBUT8DuH07r/dB1mLrH9IY4EHeUZ9gfSXmr+JbmjrQnMhl6cniTuHNJDHEX
         y2PQ==
X-Forwarded-Encrypted: i=1; AL+hErFznUzKYMblEvffKu8V7Uqjo7H4WhT8LT5soI3AS0c2wZMs7cNJT3i+VbwyZeKzsG6p6DEYCkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNeqMqF/CGdxWDucTxxKRqPZRaBrZaAT/bAy1dOYIc5BeqlOrQ
	f7XhJ8AeSk2TbowuDxLDQ9kpT5b2723/vSpQWErdkHHEu/sDYs3D3Lh5/dFhxXKKcMbDAuFFZp4
	37QUbgargCYr0O8nkIkDWLRw7NQzCs2CINv/PEkBNKtVqoJtf0oh+JOnbfg==
X-Gm-Gg: AZFdTZckmmxPtS+GfPCvfSOSG78LbpqLvPRF3J8qkYL4jGCJllfQr0YRT9A3HTtJVRp
	gs+BqaLfTYf0mt2v/V6RKwmZnzP8AiNIguc3BPJE+0upf1/XjYaqk9EGz+Fi1fRptKKCZQ6nzMo
	fdOcx14Ksxkw0jmprbUiQqR8JMEoNNCJ5Jyb/V1xpr88FLfasnLwW3YkosBRXUPmNmoR0vl2C3L
	7ToUlGGGDUwbwyjsYDdnfDalG4KW13Y4HUuL44at0YDJrB86EJAJt0v1mp54/hfiUK6wzx5QJrO
	DL4MdrA+jNYR59EplQ1dkXvdKK1NlkYFBkozftFtxarDFNKyW14Jag7P+aywsG3AU3aLuT984J8
	50g/bItpCtrevNslnWn/2PVNeSC2Ays4tzK+jh48M3o82ka2lYkwf
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304696f8f.57.1798667503401;
        Wed, 30 Dec 2026 13:51:43 -0800 (PST)
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304681f8f.57.1798667502902;
        Wed, 30 Dec 2026 13:51:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm66941988f8f.27.2026.12.30.13.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:51:41 -0800 (PST)
Date: Wed, 30 Dec 2026 16:51:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230165138-mutt-send-email-mst@kernel.org>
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

Fixed up the missing chunks in 
      vhost: account the per-device kernel allocations to memcg
as pointed out by Linus.

Otherwise the same as v1.


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2:

  virtio_blk: validate zone append sector from device (2026-12-30 16:33:21 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 49 ++++++++++++++++++++++----------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/vhost/vhost.c         | 17 +++++++----
 drivers/vhost/vsock.c         |  5 ++--
 drivers/virtio/virtio.c       |  5 ++--
 9 files changed, 173 insertions(+), 77 deletions(-)
