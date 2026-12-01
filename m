Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796097955;
	b=vtC7zvc8E41sWf3wGxW8deWuK7huCaia6du3GdeP7Q7nFsDEMIc+fgWPGESNtWrhhIou
	 MGFtbkZRozSGAPmQs1vetX3AdVDfIJ2+OkON9DqR8qDDjbMKxU5pCWs9VfMVlhZnjUxJe
	 piOV/voLNmvtnMucvrIf15nX6NOqCsBbbTgPqHeRy7QSWOT8qcN6X02x3YCaQwET0029z
	 HQTyVhubWswCdACke/xzEjVeRFXwr2T5PUJsevdHA59ntLLDht2vGOI5PZlJJr2q9yvpH
	 nRKLPOI9wm1Rj4qWYUJIDOlqcSGqqsNXzkXmVme51uRY+Gz5x4IBeSfax2psqPd70ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
	b=sfveH3OmrGMJuQcgZ4vCsttuBwcZ0oasE01GJl823Ain8+42uWe0NjE/0R8Oh75wlGPh
	 CaU1JYXAEHoV2UY8VLWfnDbbTCEFu/6TQMrn61rOOsBXBGVJB9ZScCFMhehSNBIAElSk3
	 SmUF23q+yZECn9opMksNdsozWdnRodGUfZm5G/6JQgEFxhH+7c3aB5vIlWX+qFWfvNUaD
	 +TYEBvyVmKK5jb+CBiBgw2I90rHPdqGwy024ExD2ZPSVRnXa3OkKYKI2yXURY7WsU5fLr
	 qVnAix7KeiGlxoQa40v/tX3N0gkGz6btLm8nqnhGMCm6HclGUVtvA/U1goxeFWlwx9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFA9606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d30c054dfso109437701cf.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=k8c88J/bxyOAxS5pv7q6xioV4uBpEUramjv/Pyno7S8pGPueFFruc4audi8Jk5HsNR
         AfxMFSXVV74mdoW0HZTVFe32RKCHd2YDzV9JS9ydmfkcAMc0RfYDBDLdhmhziEOxS1R8
         jNwGkUFBKi4+mjQy7G9CT+/mEgR/hy2DXgO6UCt5k1v30skq4JzGZwOMZo8/gzU9ceLf
         Wn8oKFVX8vprziCanrOudoF6x7gQF6XtctQ1wmxbYFb/WkKWDn5J1h0uqXiS+RrReU4q
         vl9pWfPbjh1Oq6l7pQsB4X/sOoC4tKNnrTFD27b7sA85h4s8skGJR1OfE6LLzZb4O4TO
         WZTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=YsNyIymopxjC1ReGgh0u+x5X8zpkuxoEoGjv1/Hye00=;
        b=Yh7fbzAEB1ZYYdNkh2VFL3oKufwb5oEhUT5A3QUobffs/Gj60Jq7BCDQJMJL/80TIw
         DDP4lgWO0IFaGaguzvfGzRSHnCkCJqyV8FOH9LmybLi18BKO+hcqpF9Oh2lcU0/id1D1
         acUFHSkTWqXrRxXwlG1hrNhJkTYYgh6T/QzxUjUYJy00ZCyLRCsS9rewF8VBjtpX/tD4
         2iJzVvVVSG+HjYpd4huGzMr09q5UqoEW/l5tWulgmLG84p1EFHiSGRcgsrsehKhPi3FX
         Im850i+R2nOUMbKwUUJuQ9rAcz90bsHZA7PdE2w+9+Jbqd76iaKGpVJpq2tRDjWklKKz
         kA5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=moIeUUMi8J1+INo1ci0FZG8LJhDS70mxviSvprxOEhV5uZF0FkzlSgKSewICzQGCRd
         VVj+oBVO11eFFtW+GubJcrpjPXUir7JAyK6EWU07amfuG/MSvuOCJBmzuoDTKErfcz//
         Ox6v0gSJ+pVesUaS6nFt5o06+EXYu8y1DB0CncyEcTCs00wBN0nZ9lEo17x3OepHqteB
         gJtVNiLojUHDiWdVVFLkT+Lfm8yWavNvPwSTZeehSmzzmITrhdm94D0DAGQrM6kQ4LxF
         r9B4zYoSyeDJSpjKXfwSCXmSeXdv5z1mhwMrCGBUCj2oufZGXe/q5fcfQiQGz1jlo/Do
         FqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=I78CF0rSbKGao6zcSk0prMU3KbfeM0ibRQPcWA3qG0kPTq/R/vYOy12RdpChLzheds
         Ik0p6IJdz8ge2PWPYhB9RALEwrakEy527duvluL1dV2kvjLJ/zUnBI1nCNQLgVNicVac
         fnl+eXIJPUc2bUau7m/JO/XKvbbduxIFf5KPEW4kbg4HSqUBF3DRRQkOV527lezp89Aq
         xMZAMnLMEjPzfhqMrdR1G93QfnR7XMUXkgTnl+h6T9u8RIUulmRw0o1hSX8rf+4mxswO
         n2xbHp40fAUIVhG2sRgGIKSeOBt2nzlgtcwd0zHFIuMHxO32pkg0vARtCoRZ1YpV2bAR
         2T4A==
X-Forwarded-Encrypted: i=1; AL+hErFCu5zL92eU3ph+hFqViEfJNgiweHkI/CXOo03lUqZeZXIZ4nipFs6N8JauThtN7Och+RP4i4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z906/pPAkisvEXjdImf3n5lZZ/Nn3y1OA2CwcD62ru+S90HF+ox
	AQ1tYg7QH+SWeuBtt1A1SNHmTIjlvdduaU4QLCbJCg5goS2fE8NuKwnoynJsUqIQh2UnaczouD5
	IIMGQOnhMZecdIUL8xpgTRE5++439pr8=
X-Gm-Gg: AZFdTZd1fShg4cLXbt1skbbrAkfN8HJI6Y7lt+p3nwcl8mTbA9mU/V3A0Xy1t+dBD2i
	1QmHaF3/bfyz0xjwLsbYcPqsPamlkJWNEMWLnOdoThhJD5Ypixu/2FkVQl7M/cTT/ZGOO2cDMPd
	KXpquGffEJnuzvArepA9TufEIwYBZKFRLDSAApwKRezlGDyFVvGqYZlVGUBWt0+mOHohX2lW0YD
	nW/z/YPWAehwDwtaB3ZTJ+A50BdWaaaYW3UeradurCSPAS7LVWKrunffUudoqQu7swrIK1i7lRy
	gVy7bIaHsktetfxoVwaj37sxSGPF8A5QPEZmlU/8XK084kqgKzPJZwzD7sqJzgkvSMx/u9Tbnc2
	MYPv7X9uMIaP7casMx9te0X9FQcyeHMSZeTYe/kwGUuPjEcX6DZjscPVmsOLE8IgEK8+7XH7Paq
	J557jK9kowmaTcTt+GYNGsFTswFEidLQKV8B+13bOIfXs=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
