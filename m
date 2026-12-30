Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641700;
	b=MU4HSVgXkyJ6RSYCbGZx2fYgcnfXyi0Eiofs7Eo/AN9Ti3S5UVLRnpNbhX8N+PDltSpF
	 Gl7YBOBdKBkwEbJ+u35A6A03e14b+dXaO0+bS5vRN0l990Xuzjr7+SwrmxLW9ZEPJxDS7
	 DRqGw9V9Wn2MdRh/Wq+PYPo4QxORh0YGSriCnPIAqqCAydfoPpvluXi7aNJgFbdc6msfP
	 0rs2fAQYoXIOX+7uDVg7FC7r/HtzZ0qDFJa8MQ9DV3XiqE6IN+kvEauUSvmPiIqk6KceV
	 MUnYk+D91CGZwuT90IHyzzVnl9GCmMVprZJdYJ5bIBs+Fkt/BlWcp//YY//Z4FaFm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641700;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=QVGGrVi+zkWgrb9qmixQ5hH8Kfv0vgqyjA3qJP/vHgU2WzJP6F8yyuDra7THqy14Rkd4
	 RXnvcv5n9eNpNfO/qY6Ehc0wA0I7UonJjCdyctgdqFCVa/7bS2UKDFqpf4rRjHQ7QEpeN
	 7BCU3togZEc3a57P5FfL7DoB9DqXCDrwvqL8mQNLp2v8BE0WC7S4t/O2jRgc/uBFFc4Ys
	 fyYnfCz//c3GZitsXEsXSuHAK2vTjbWDsJSVMjJGOmXrUf6glo1F2mnyPVxr/t3Ax2rut
	 aOTAQJsSOsqbiaL94TssV+SGit2E8X7hUl6kD4me6G0h5kNm4fAW0dqgU3L/mYDUhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haBLff6O;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="nTTT+Wu/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED6C606A68B
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 14:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED6C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haBLff6O;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nTTT+Wu/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798641699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=haBLff6OJTET11bJt+vGbAnBNA6wwsf8LMqnDqWaBIwz0LtAEZAdTf2xAV4T6IA2NSj+kF
	Mfe+DCQJ6wq7vBEi2MuHZdAmOBswfafRH80qhsZ1lH+c3EqnZJECCIoD71awa/neXxdqlQ
	n5sAL7CfvrbH3Pd0Dyz7KcJg7C0dIsM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-152-olQPzRDtOMqEtJuy_gyKVQ-1; Wed, 30 Dec 2026 14:41:36 +0000
X-MC-Unique: olQPzRDtOMqEtJuy_gyKVQ-1
X-Mimecast-MFC-AGG-ID: olQPzRDtOMqEtJuy_gyKVQ_1798641695
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eff2e378c6so4542411f8f.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 06:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798641695; x=1799246495; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=nTTT+Wu/DkE/3XdPdI2JGa4na5n+o/l9f6jm5ZuNYOj3bN1J8xt5wyFhz4pguNYpYM
         Lx8R71Nj1NJNA4Je6pRlOmTwOomb1tL+G69uVP7ndSXRe3gSp5yvNAChUyZcIolFXgLJ
         t8atPKDxf5n32Oh0Be/0HdbvLatmKWgCtGrJhbIMk8hNtdBzobSSe4zL1TGk1HNjaCHb
         kVy8nonZi1nh/1zIDEppXluAlN0tMtir68HX7jf4trgiS+wVqtxspLWNtfqaDvnFd/cE
         6Npnqv9k9BLuhdwSD7Bt63RgMzsfgNFmHZnk4uDAvugXo7DHhIxAt1ir4Q4tWv8LWBzV
         5EZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641695; x=1799246495;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=nv9qKr4A+cB5O40bvXd/j4cmmovFZjGWIHZoJ75KR/s45fIR38b9OFugIniD6uR9vJ
         L+rsHmp2gAHzzfQFmau/0zYseyXmPYguJyDZjwrrMj9QQltK5Ou8TJISz2MdnbkdFAd3
         XiXQ0WGfTgiggs7VkiI3IiO5ebXz4w6rHtZI9FqGsGWNbIKx7xKhqjOyY3bvUGLqqM7z
         nlbtfgYV1myLJl4Hrsaj8I+SxB/uuPkK1KcDP/srJxmPKQ4l8AkRVOjw6kutVIJzt3mS
         dG0kNWFaxVEWEEJi6JNA4CvYDW2TX5vKpDhKox/gRuZMcy+3djzSGpsr1POcViV2xi21
         vEMg==
X-Forwarded-Encrypted: i=1; AL+hErFUOXqApnoe/Xa0OXBSd2ncT2exhoOCUiDaa67d9dthItODcOQTdqL3CV00wajv1pe/w0bIoGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJfJu4NHpASMlinjY6EqgG2Gt8/IeHNB87G57MshSP+7/vZIDK
	u5eZsq9LMJckrBClAkysnKVSrVQ5CMpNJNsOmf7H8BhBTpEil1RDaDZAbNghfYiQBRxu/S2nDqu
	R+umo+ZyS7ygcHNiKevu39CHsSUoDEAFHuzSc5BeHZtzl8OzZm1XEMy70mg==
X-Gm-Gg: AZFdTZdIFUALhCU7jvU0j42x9HenmocjRPqT8c3AgsXBNmuhMHaShxD/+tvZ0Jihorh
	Kt2MwyiyAFZoCmIvQKpjrURbgipw+PDr3IVKxjHCsjxNwyLbl35nwhNCoQtrGg+C58gmclfi8OT
	Sw/x+39CfFVH0i9+OgTLU/yX5cRepGsbDNQqepgsJ3aT2i/lGAtC5QU+1EQNjbyEaGbYjFRWisE
	pY9cMjl9cXN4izYzjiLjwOVA56px4BYnS5v7tejFcgbFZslNK81IXDLlXubJlUdohADj5SPNqlF
	ma5liHR9Pp2nwcrtEBdEtu0PVwxLnqbjjyhJkH8mc92sgpUwM2qb6ybE14fhA9eXwkX+hFjMdup
	7lTySZwvbeZqUHdDU7n1XhduLIGoywnsM5VHBne+DTy7unKqf0OiG
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723629f8f.17.1798641694844;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723585f8f.17.1798641694248;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm50185853f8f.32.2026.12.30.06.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:41:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230094131-mutt-send-email-mst@kernel.org>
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

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 0951f79f835e75d03762da1576904f139428b098:

  virtio_blk: validate zone append sector from device (2026-12-28 05:27:12 -0500)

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
 drivers/vhost/net.c           | 35 +++++++++++++++++------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/virtio/virtio.c       |  5 ++--
 7 files changed, 151 insertions(+), 63 deletions(-)
