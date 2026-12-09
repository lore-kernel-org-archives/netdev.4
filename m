Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834802;
	b=e+s5zjPu3dbuYXR/5CVgeyVP8toi0PZ44XL2fKllNK333TpQ3mZ9IlmGevR7I5e9aLyC
	 LNvMduKfeBDfW3oYKondM3b9e32UNzoT1+GzeykGetGGv90B2P3sXjSQPtR5VNXEys86G
	 oubVE7ZyNEXIWU7zfpI0y448NmtxVS1mZhvf28kidhqlTTU7F9YMIoevUkxxzc04Ai128
	 1ZCftO8wdJpjCjYoqWXu51b8hJCvgNSG9FJ/xhWwuOKn4OLUiyNUJXPtdtRsHHJxq2HwO
	 tuoO1+WVw28CYNG6LHIaYn4jUS2wgITYjW0JGcmg2VUbcCi3/EuCLc3q/t7Ec/fPOwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834802;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=plLWYJOk54UWqbO97CMzFd/xlBAFeztPVSzQpYPQuRiKN/RjtUYXVb3KTiVueox4GiQw
	 xSHctC1iyKSOHP9zxscfQpqQx4IRAnHDHILsC1Gmij/JaCuDH529YDQ/UEDin719csk0I
	 bDCxT8hKU7XCfhVNGHxhTKMBdPUkXN4z5hZQLjt1XA1JRYvJK8o0fVePs1p+7tKKM6iqd
	 Tnc6OBMK8KlNl9yAV1+MKxGKrfPLFp8PpVv9Hlu+X3zzF++i5msANgniGDNgc4uVTsH1M
	 YsjOkG8/zRoMF/4BYMtIyyXsJtt9AQy61x+9j85XAMM2O8nR1sCYTy2QmDIYXg33Iiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctvHNuwc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ISqM7B4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036AC606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctvHNuwc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ISqM7B4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=ctvHNuwcEfVZ4qPwy7k+Od0Nre86NtMjXEBWi0mR21NY8cnX8tG13oO/W5OnOPRu/kIzMa
	Nylv2JTQUPXee1MV7rlfHX5f1jpRYza2MKqFozvl5RbBsCFKDarE+Tnmo+Lrg1it/EOWnY
	N+xKUtv/hvmM1KM31lVdDneL/kxYv+8=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-206-hg8-czWHO7GRzN94jWeCew-1; Wed, 9 Dec 2026 16:46:38 +0000
X-MC-Unique: hg8-czWHO7GRzN94jWeCew-1
X-Mimecast-MFC-AGG-ID: hg8-czWHO7GRzN94jWeCew_1796834798
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso795537b3.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796834798; cv=none;
        d=google.com; s=arc-20260327;
        b=TuTTSszsgeoDLy32X1GdSk45mK1fbU4UPUMtJcfY6JMTTv1bx0tj23q54L4mNzSPMV
         I6q/uIXOvXoYTcl63ZPYWxY2yJzVhrcVOwfTqm8qYMhJ/mrjh9kljQmROlhdEtEFsm08
         +8b73wacvlcQvR6juS5mANsNeDVbpTDxYV2NM3c+KCAfH3Vk7X2p3VHLnXjI4zui722c
         OePMsycaDZazrlM4mauRv8yb/KOTA3eqKxfeptjGBJ80ueXHGHalGAb3zekUQ2/OWpTE
         aPYhHgYoD5IYoCQTHXmIKWePuxrfUc7achadvdMaQQ7VHw0YG3gutKKV2W25tmsRLIhf
         YdxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        fh=NzDmpUtZrQ4EMQBcyTII4D9v36HOWZUc4IRZMyawzo0=;
        b=KHb4/JyMpp0H9akIy7B/PNNHDHOyFq9XoYgIS8+xCwxaUvxUNQUpCR8HYWZnBrt4re
         v7zphdeQRoPolpzgvGZSaOTXU4NQHNhaNVN9VjxoJFpcd4tMPtHRtOp781xdrqGMoxd2
         HR1OPlnngmrX3/ssGpIejUAAw6HAVzPtbdRjDCEnd3umK5DldmT7MfAbGLUvWvmWykkT
         Q3kjdLwnik9KNa21euenhnYh0/qgv1vdAW3LC2iij6XbDgxwJoo/ZjlLKnAudCHm3pfm
         9ciCKyjBZiHvzEtlEWOQzykCckuACnddpk3hZAlVkmafRwv4sWMYkeb+y3xPNiLngQHo
         butw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796834798; x=1797439598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        b=ISqM7B4AmvRIBGTlJ2mrSCw0pORoYdSt3VKo5MXjokCuHoz10DXM3nFCDnJAZ6+/yv
         RLCupvBksqSiCMVKOi4cToBwHa9e10f3Kbv4+Y8E0IHqmvGEcuyrE6jrHzlEtaRYTccD
         c4qKOVzaX8ymmYBj5OnM9p7iaKTVbubC3C8iCZFakjvpc2dQzaOWMzCtC1H4YVUFwETf
         vSA2VXBSCPOdXXbbcAI4imgc3sotFVU3LPgL+M/uEMhAx6JBkmaza10ftB7pDDTfixJf
         8fK0+2s7HjNJqxd5qd00V83UsQ15RIfXPHzrLkaO3HFSQxWMcZ9pUUSdpfRV+ZQgaPA+
         C1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834798; x=1797439598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        b=JkJkT+EauTuNPQqhY269ehpA9WDWO1zGGQaDr0s3OfmHPQkgJA/IqzE4QofLBolqot
         GX4AARZ/m5iYw9aQ1ehu5VwY1PXtMNdQij1bNjb+FbDDskkRvZ0uuFLBrh7e3QmR1BGz
         rLwnD1SKDZmRCC7hQv8HPC/rA5Usl7S2gdaFC4I9HOLUVcuxaY1gPqstthoOfAdVoNTH
         N3Gy+ufbvnzo7N8K5E0jxi0+2tLVnStF1qqxnWd53vJny0k/S4sqlmoacI8Ef59eWjpi
         MZSfR+Xhkr+wTMdZVuvteBDWRgofy2Tno9HCzPjmPP+S92jJO+ZoZty1CMC09FHzbmGh
         ntww==
X-Forwarded-Encrypted: i=1; AL+hErHEmWfF6vtoIHM2W0hMTLjfocI1txInkKY8pKCoq50f93iTMtRbbUMKaYA7CgWfVVpmoxsiOrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DAFa8jWrzd4gKWbX9an0MnQTV6r7B9NqJNaaBdG2Hry2YOwce
	i03Vc9YafnuT8Fn51OSTJc2hl8SBQUIXVngKwambweVvJUXvcgEBWH1Y1Gk3bwdBXtBC9vm0IqN
	bI84HA5rDJsKr5uAyfR/BygvnzQqJEyqqiMG0u2OP6OuAwNG2w07xDTCPsP3Ghdc5MWQ3Mmxjji
	iORtWjj4X7vAoslzVGSPd0O+TxYyfjdOaK
X-Gm-Gg: AZFdTZesoordTglvqRrOnidQv83qrg01g1js+LPq2ryNR4TIfaLlWBw/qRES7T6JJnn
	/kQz+mFG90/fvAh1NgyMAnH9zUI8m05/FXK3Kg30HjQGnPOTbwuFYFZAlvPlTlv1bOYWaJi2Dwz
	PAS0zrqLeWHP05agJIa80j2iO4K0ygMVB+8l6uNa0sUVEsQNEBWkEwo/HP++zUMyKDxb/+9laeo
	5CzUBFTFM3uLjXwjw7uiWxSzmMt+daJfnyRNkAdpZM/IalVFImO05fOqe0=
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b7487335b8mr109457b3.29.1796834797639;
        Wed, 09 Dec 2026 08:46:37 -0800 (PST)
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7487335b8mr109257b3.29.1796834797158; Wed, 09 Dec 2026
 08:46:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209164104.205631-1-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 9 Dec 2026 17:46:00 +0100
X-Gm-Features: Aa3M54r0fK5Ajn-V3-0c06m983p1VSzAIJZ_jFwEQsPP61PiA4FM6_e31q5YQdg
Message-ID: <CAJaqyWc6deOt08sxCcXOmvXO-Xht8OxLLrkYbyZbu_cqxJZVKA@mail.gmail.com>
Subject: Re: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl
 and allow them in VDUSE
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>, linux-kernel@vger.kernel.org, 
	Paolo Abeni <pabeni@redhat.com>, Yongji Xie <xieyongji@bytedance.com>, 
	netdev <netdev@vger.kernel.org>, virtualization@lists.linux.dev, 
	Jason Wang <jasowangio@gmail.com>, Maxime Coquelin <mcoqueli@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:41=E2=80=AFPM Eugenio P=C3=A9rez <eperezma@redhat.=
com> wrote:
>
> VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
> ("vduse: Temporarily fail if control queue feature requested").
> virtio-net waits forever for the device to answer a control virtqueue
> command, often while holding rtnl_lock, so a userspace device that never
> answers could block rtnl_lock forever.
>
> This series stops holding rtnl_lock while virtio-net sends the
> notification coalescing commands, by moving virtio-net to the netdev
> instance lock, and allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ when
> they only use control virtqueue features whose commands are never sent
> with rtnl_lock held.
>
> - Patch 1 converts virtio-net to ndo_set_rx_mode_async, which the core
>   requires before a driver can use the instance lock. It follows the
>   IPoIB conversion: the callback only schedules the existing rx mode
>   work.
>
> - Patch 2 protects the DIM profiles that ethtool updates with the
>   instance lock instead of rtnl_lock for drivers that use it, so
>   coalescing can run without rtnl_lock.
>
> - Patch 3 moves virtio-net to the instance lock. Interrupt coalescing,
>   ring resizing, RSS and link settings, and the ethtool GET operations,
>   no longer hold rtnl_lock. set_channels keeps it, and so do XDP,
>   features and MAC address changes, as the core still calls them with
>   rtnl_lock held.
>
> - Patch 4 allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ together with
>   VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
>   VIRTIO_NET_F_GUEST_ANNOUNCE, using an allowlist so new features are
>   not allowed by mistake.
>
> The check uses an allowlist: when a device asks for
> VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
> Unknown features, including future ones, are rejected, so a new
> feature that sends commands with rtnl_lock held is not allowed by
> mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
> virtio-net sends them no control virtqueue command. The check can
> become a denylist once virtio-net keeps a reliable list of the
> features that need rtnl_lock.
>
> The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
> VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.
>

Previous discussions about this proposal, it diverted so much that I
changed the title:
https://lore.kernel.org/lkml/20251007130622.144762-1-eperezma@redhat.com/

> RFC:
> =3D=3D=3D
> A VDUSE device offering VIRTIO_NET_F_CTRL_VQ, VIRTIO_NET_F_NOTF_COAL,
> VIRTIO_NET_F_GUEST_ANNOUNCE and VIRTIO_NET_F_STATUS can still make
> virtio-net hold rtnl_lock forever, blocking the network configuration of
> the whole system. The net core takes rtnl lock or vdpa lock and wait for
> the workqueue to finish:
>
> - ethtool -C keeps the netdev instance lock while its command is stuck.
>   Closing the device, and unregistering it when the device is removed,
>   take rtnl_lock and then the instance lock, so they wait for it with
>   rtnl_lock held.
>
> - The link announce acknowledgment is sent from the config work, and
>   the DIM work sends per queue coalescing commands. virtnet_close() waits
>   for both works with cancel_work_sync() while holding rtnl_lock, and
>   virtnet_remove() waits for the config work with flush_work() while
>   holding the global vdpa_dev_lock.
>
> These steps reproduce the issue with a VDUSE device that does not reply
> to those commands:
> - ethtool -C eth1 rx-usecs 50 & # VDUSE never replies
> - ip link set eth1 down &       # waits for the instance lock, rtnl held
> - ip link show                  # hangs
>
> Maybe we can break the device after a timeout only in these teardown
> paths?
>
> Eugenio P=C3=A9rez (4):
>   virtio_net: convert to ndo_set_rx_mode_async
>   net: protect DIM profiles with the netdev ops lock
>   virtio_net: request ops lock
>   vduse: allow the virtio-net control virtqueue for coalescing
>
>  drivers/net/virtio_net.c           | 37 ++++++++++++++++++++-------
>  drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
>  lib/dim/net_dim.c                  |  8 +++---
>  net/ethtool/coalesce.c             |  3 ++-
>  4 files changed, 74 insertions(+), 15 deletions(-)
>
> --
> 2.56.1
>
>
