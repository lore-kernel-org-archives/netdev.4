Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218093;
	b=g98IzZ8XIIUkZMsbTWULW4F3T00Cwh1q+V1zUEB/94AY4DG4U1gN+Hy9cORHRXBS4N8d
	 1IzBfyekhMLwehR6eMmC9JoaS5HdnHUwlqnQFOgtr5pQe70NHzURGgGBZOB6JqbGpXwFg
	 R7QesY+1QiUNKM8CZEvYYQ9wjQH1Hg+K1nZEB2cxEImHydeZh09HTNMr+mdzhKr9NTwRc
	 dTVDuuKZAEM0Z1eA40jU/H9JGrEsGkQVxUS8U9OSHE9ARIaFrTLYoEjlF38ysNSpNwwQG
	 84v7LitPGun95lc5BcbxpV/WvL3WM4W51rWTaX5L5bGf2zdAcJK2vEhAXatWMskfAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
	b=pvwPIUXl9ROBSo3bkdmTnkOHTchQkR8gFyI9gg8HrxkVX4K+DOJwhQtcZ8ofYCaWLskZ
	 4wXW4y7oPnJMRdtnkl6DMB+Xo+tI+fUcnE++dZ7vuiTFb18UBizGYPqwSS/It3W7+VV9M
	 B8K/V5JRRdwkqnk+mOR25QStWVUXhIxv1JsxN92ia+4rJ2oQDTM2Z0zC73HRUepAsrQbQ
	 dkEDHRUH5aM+6RLNYkU/IXTG6Oypl/rmxMPyvDkQ2SRa6UTnrsuFvf7jFl579Nue7U0Cm
	 m0BHGj6aAYj+Mg3+Kk+mNhRYcmm9hzZkioxkBK71agx/nvXGOVjoLi/n0RpoWJSAFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="GaZuUW/V";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E411606A329
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E411606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GaZuUW/V
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so177135031cf.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 05:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796218091; x=1796822891; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=GaZuUW/VbpsuXrAp4O8vjKaj2ZaxZU6vKh+j6lmjp23QMUBkkU2Ss44xibknd/Nv01
         uHgmN8/RPIqEpAK+9fQFlI5uwK+QzML09R7fIVe4tqIlFuddmXa/aO2fhjQUtuOv8afS
         DVUvPRXIN0rh/Qc5zX3kKwbpKtsCZi6BX0/kMHVXC8s8OfL3vbTPXh2lFDpQUN0J90u7
         CsqnlgxpU0cnY5QFKricMP899RuSdSO4C+WlPRq5EJ3QBPdMdIXegK70MPNLtTVLDfkP
         D/lIUGCeZpA91dR7jgbpQtrvVd9AnaXw6uIbFLKcZ/oZMM8xs/xVl3+JqzKLFgYxFjgD
         Wsqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218091; x=1796822891;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=jw7MCM1M5szsfdDWutdV1k7nHVmmMs///QxF0frpQPICq3WGhqQioDGHe7E+Mg54LV
         /Znv4ZQqu54oApQK28krOPTlDM8cbthlcdozbrG1T6kwuVL6P0uAI2lLW/jfZjIwKuBe
         RuRDSt61nuWccHmOjpPbmz0N2H8kf2X8bFAUx8onQ7O6dt98CapXqYgG4Ibu4tvVdzqG
         XRDhFCuYEtjuWSuv395vPWN4ixUlXpkHPyqfSdRIkDDGnw0alKKRSK0poFO3cJv9jRPT
         ovyX5J71T4LKl7SeUyt7pdhGrNTCONTf/7IRsGF+AtfIYpzP6XjF3hB/M1CRptIt6ZWz
         iX+g==
X-Forwarded-Encrypted: i=1; AL+hErHAiHMNx5T9B0GuhuvBOArdBAvU7lPgbow5t2a3IC6Y1krtbBbWAIE3RLKHfwYZVxueRv+j/To=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BCZ7pPkQXZKpDfHpE5Gh0N0Y2L3NNoF4n0qzLioc0x+ywYRDA
	JTanvL7HdzJ2uST4Qc8XKhy0bH0BZ9nGZY3zAb/BOB/FE7ZowHQ/FXljQPo2u2ulkgc=
X-Gm-Gg: AZFdTZdh6IhgW6AaoNNhmAk7+/3G9daa7Mu65q2RAAGsjUA7wOggYGw+TLuRzXbth2U
	teFSRcAA/i+eQlCnFnvi4SjlW3SlR/6D69HHpsD/Pkf5gL5U/+/vpy5Yb2JmIy0VhlxUaax027S
	IhM20pmhqfur9LlLyjqe7FZITkg4vlJHa5TDBQzWDGs4Nv6UAek4gtYZsTfsnUF/FL/FfSHCcJD
	IY176otXjSNc5JZo1zJdeLM/khPLWzX7EnKuTTLK1OWdOfgURxdvKsr+PY9TOmOd4Zlria6IwFv
	MV0Ta4JwmjykZoyODveowOmnZsKmb++honltTbL1I9waPWTl8Kro9lm7ms3NfYciB8eFTjjqzOO
	aBB/mr9cFTN9Xg28TiPM1tLe9xxjP0HuFOUpk1ivQLDKZvZkbjr8/syJ08OuSbwGGm7wvzRJDdb
	73aAEqquLxXUT+n9LiWmMbGxiJa2nJtKRwawzwBwj7K7VsSpXjMhrqA+Q1kGSljFZws8ByrgqhL
	pU0CE8shDyeoRp5vn6XJDdtOo+ufE/C0+4IMuJoFqqsDlXTtJM1GCnc0YeHYnLqRxrM2ZpJcMvI
	V9Zt
X-Received: by 2002:a05:622a:8413:20b0:55d:8490:b561 with SMTP id d75a77b69052e-55d8490bbb8mr532300271cf.62.1796218091635;
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm237111041cf.1.2026.12.02.05.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYkNW-00000003bp0-0chd;
	Wed, 02 Dec 2026 09:28:10 -0400
Date: Wed, 2 Dec 2026 09:28:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261202132810.GE351887@ziepe.ca>
References: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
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
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>

On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:

> So what I'm hearing is that the exporter should be unmapping as a defense
> against bad importers. I can definitely understand why that might be useful,
> especially as some kind of debug thing, but I don't think we should be basing
> the whole API design around the concept we can't trust importer to implement the
> contract correctly. Especially as that defense might not actually exist in a lot
> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> trust the importer got things right.

+1

> I also sense there might be a deeper belief that the mapping of a resource
> (ie. the IOVA) is something owned by the resource rather than the user of that
> resource. 

Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
API is owned by its bound driver. In the kernel it is *never* owned by
the memory object being mapped by it.

Jason
