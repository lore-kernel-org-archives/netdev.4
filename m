Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142161;
	b=ULo1eaVQu2K/8IwcSLK0YLEJ/xrPy9AiAV/LZc4rFC1m1mTmPtFl/14+q6gt0JNt6xIW
	 ncyeVyiAg/LKgVklhz2HvssAcThZl8HGHphG0xYkzIDk/XZk5wPLIzkWsJC/wGCmInHPQ
	 Uej9wFCMo9i0Q8cEkQIqbAA8SIbjJq/rFNTSWvXAyZg78H+TN7JlOWFB8FiPSXaGnNCkk
	 sllkf36VF1iP7meJEd8uBPUrLOlwn541O3em3mKNKLD7udqVsuSmbOf1iN9tMiwx3NcED
	 cDcJKS1RqyE9AHLcwdlipXu8R+EtP8YEklUOeBYe/TvhIsmFpe4ndAhS7Gdp7HEpY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
	b=g3cQrx+6KFodyxoMfvPr+TOi1wC3sZIj60nt87fQWcSJNcfdfupv4o2yjHfNg/iSZSgp
	 vx2ZI02BD/vpsnwbEbnXnfo0VNJPiKGxcWg0L7zBvh4/evqPdlViS9Q62t8sw3MFkuyF9
	 BxeqN5otLirMbQ+ikeWb/GBCtJJDYDE3ed+V19YOHY3n60aX1JtmwIpXkoyjhC1X6cIu2
	 ntuNH8KtHSMdmLQcF2vLLMs6fH+LnjzFjGUUU8VrJ8cUIHWnA/6HU2v47T0wSyx+ojMAm
	 v/wsWmDxe4gaXqkuvr/gA0k41LG1xatwVKVRFXpDXqmJCvIq+K1RniYZJjcePL0KF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C834E606A691
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C834E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-536717a4d83so99835041cf.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=BPvyJ6TgS0isuxdgR8xQSSW3wZgCDA+5Khoe6am8U6M/GEfVHJpNWOBEum3t3gMdLK
         sLQJUeRfbR362UIez0eMNZ0OuPepLyQmsGRbG7MmTa8cL6qoIBk5I7T09tr4ywP376Su
         Bwn/Y+AyZh1DEmEKQtm6+Z1xIBeYEHdhs2BURNfwKmzjkynrBK8Dc0qMV2mVfrp1K2hK
         KtCt2DENipg5VdBlib30boxSswYCH7jJYwtXTbv7MZkX8Rf+nQZEtHhy2lx8nXi0xGKL
         GbvS5AUGs3if7jEv01z/IkirQQuXXrFZf1XFpWjJKdrsHAy/eldRz7gIktZE/QB168UI
         Pa2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142160; x=1796746960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=Zema0vk7pfqsOqifdtkluntAnOWvfDACxj0bmIeVT6F/ANdvkjBuIuoFR/LPL9Gkfs
         KmOdSA31F9ZMagL2s26MPYInzQogg+CZM06SlgSW/Zu8lWsieMUW+7UX5zA3WfEsPhX1
         QnuP9qZTViXscwPjcdMmtNK3zqGgeK7HxjHKIa5jiKZrBMOi5Q80DmkQcRMq+N6WRhX1
         /o1SlPzLdhjHLZVdsLbRNy7l+FA45643P2ftqZ37XSEYzRjQP6MCAbXZA/6mEym7e23a
         kmlV7j//Q7Nms8KD5pYFTx4m//Eq0ntAQAh7gQFujkbYfIVJAc5Rs4MGcNenkVqMv4pU
         HnXg==
X-Forwarded-Encrypted: i=1; AL+hErFYt6D96Vmhzzki43lJM2yjb/JtwGWTbwRFHYrqeWiFBgy0A7L2PFtd8Mlisn5G01qaUaczSc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9kJUIzgoZyt4dC3c4Br4Z/vnEZOBI2j/QgPyI0Ha3UCzUZmvw
	BqYGEJv6N6Ocaijlt4m/vvql5x+qcAhjI5WbjnLOTqj2SEkL6WYrmWiQMGlce8InhKQ=
X-Gm-Gg: AZFdTZcevWAp3zvD7U/21Nn3K4LJX0fb5a5qEHg8bOBdxxlydRkserpodasbRdf17OF
	FXn6NgYfy1XLLda5Tx6M/xdPETHYj6qhphBw7xUhMvuK7+jM6EZJ6Rlb2Os0jSHbIuTj6xeZWsu
	ihfb/iE79TZ2q44c7fFAyFMHiz5Jxa4rWaWl7/sMRLihUyxvSWi01ttA/Hny7ITyRqQ8FGVRTL2
	ZqzVyHOahM/fFUSwIfzBoTQII/h1n5zBZEXBRM+54A3tT1tcQPwi93K2M8hPpUm0VZysEFJLLYf
	wWBB9RUBnUA8jZ5EbFAKxMSWaup1b5Oyy7FmUQiJGQRhAxNTmRUni18kWj6gXPoPkqHzUWMrUKF
	zRbGqFPlhI/Nt85BZ5iltlIfw9Y6RLwuKxhjO6vwtNnjb59HtEo4Eja0WEPksWey8bLYBbh5XlS
	nZSwQLVokLMcpV+AtIjG3IZMlLrVJwqe2IhbH+qiwQptYLW9HJZFdNj9q4vAYDvTo40vln45sgO
	YiPbZ/hGW9QxQ0SrHD84iqRZsZ7cdF471aU3Abvs6/LUnMeu3WiCtKlLT1Bro15LDotRngZ4YNz
	n9+h9ppyn5YZ6RxR65Zfqsc3JA==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801;
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYQco-000000019hR-2jDf;
	Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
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
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
