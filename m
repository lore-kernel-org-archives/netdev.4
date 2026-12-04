Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389211;
	b=HySPQZ9hfH3x/AXoxuImPcToEQHlBm3aFgVdEr0thb0rkdDagp8cptBFDHaHzYFLYxFX
	 PcHqgGaG71jTGH01QHwTOX96QacOlDAtgRLnUeri8UwQbLF06scSrbMSWkMLRg8JdFrEn
	 9p5nXribfuSgr/B1WisSlmAd+Ot0Fja3R79/FVl5wCBE7h8GDz2uL1xfPI1+LW6N9iozk
	 sYFMtqZ1P8G4ziAaU8/2cKBmKxgWvXxXggpDOvsDGnAcaYWwyi21dev6Y5g9YZ2AkW8Pr
	 bwE8UtbpjVx4VCs7aXPttKao9+84QlMCjw1bwLuWhJDmHSArioeHr8slqfbD8ofCi0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
	b=4Bi8dqfCKSwRmQVZp4HVUpTu6/z8XGk51+ox84ClEIBxueA2mk9ZToKglt+1XdZXFWDv
	 DFYiS219sYqfms4o+O34iQ/i6P1LfChYw+m3mV1jTsdu8SFvEDlVmt1NdB4pxQMH0JLdb
	 T1gZ7cS/BKHVYX1Bi00dnwXdzcvRs1PiOuDXnhjEKxUs2q+bxkcyoE5okAXyB+xDZ+ccy
	 ESEiGLJCJ5SrpwX6zuFNFc0cmfUTWi+gZbqTy9XgKIGVTV0QzZu23XjLAM4cyfPj5A/T5
	 UI3jLXLrOsGjqMH3BPTKmWFm5CkzgnoTdGqvaxzLJwYuLNfRREGbSqG+HXlapFG1nbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CDD606A335
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so943091c88.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 05:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=DpVwrkaD1xrolk+S4OTQTOJSjpiLCpM5go/SEyzpYG+RKPWGEaZOa5EUtKHEkhfQTD
         z7XMju1sV6ibjdaX4uhJhJq1OUJek9RN7g52h0BPjy3MvoiwiTdhZrfFV3i4XDArAX7T
         6MYfRLaaucuBpHwVsVOEnkotO5OKb4kEgvh3musAey/vh5GeEq1hDRZy1zMG4imRozPi
         A7bfmTXAFTS0xtnEcZBwHwNdbHamef9dqncv6yCkB9UGRMV6W/y0zTZj3uXOzxR3nBUy
         8wn0z49oEJm9+/4i79i/4GChj3szTAGKSd6AnW4N/O4jM7Xh479vzMQHMm7IhKqba8kJ
         AMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389210; x=1796994010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=JhkTjUSD4rw246w35zow+gxy9jHrP2IhaogBpNjBRDJ6VdGMGk4VRkhwP0cS0S15el
         kJK0WyAT7xqRHa6bTBBVr3N5oPz7varDKX0eFIKvcRhFrJdKWTN9wMa52kPt/uIhNV+W
         bS2yvdqDPu+EkqAZ4zSc8odEnrPo/uV2htXY1F/6aZ1yHl5VKw/RvXiIqbw8Qaf5FffC
         tDFJtMzJJ3rmNIwuZa7tQoLRJjVyAdsgMyDCXS41/jkk8uA+tA4PQnZhKzh9OK/cQxaC
         4eX9qKQABYdS+Og+BaYmgN1UXuqkv3mjGTJGSne7IgO9Da8k58oSpGZG4B3YNNWFsBj7
         8Gdg==
X-Forwarded-Encrypted: i=1; AL+hErEZHZ28IUWKvWQRNfZSfcPg5rPRtmu4XM2vypUaSQvfhLbyV8EaM5UGVrFmeodoNSmHGEIijxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fYwGuY5U/+/BfWzUgAAZXpRO7CplHtvuBP8TJQtJqIVnd5XPW
	4hNcCH3pGM3vDETFh4EETgu0pdTtwMpLBTs33idnPnGA4IreRO5NIb/3Rru+HvIDKbw=
X-Gm-Gg: AZFdTZdX4xQRS6FRJVDENUkpkCqMqTOdv5w1s+CsfIHhd9wF49cGR5Tst9eGIFTe8vx
	a2E4j5ozR7mkZpza6VZgVNMZKLx+9Fncs5hpDnCF2An94mBGtSkQy3PXnKnBVWr0QEGvxxqefMy
	DAr6i4QXoGihnKcGDK9XMB737574yITlqCIp/cHdDs1jHXmpHeot16z/h3aaJE/pDjKSA4R73ZL
	D+EFxQ7e5cfqVzy74wFyZibNKYxEz9jEp6cZ6XWa8yeJKuNYRcv8IGF5wPWGNR1fAUIuMOidSNE
	Hy+cXoyUsWupPkD3GOssRZ+iEem5gq2oySsd/Mg+lzQaZ6bunzGHw5LiA+ydYGsAsu61VbdV2f8
	xAztPN+CEZa2/V9aDm0UOzkO0FpTIMkiWONT9fJK9wdDJP9OXx/jb/aDNMQRBfiYi3GcdolIKai
	sDUuJMC0kJjtG6rRQgTPxAB6TsBLeNCPtaYvTq+XuwpF4Tqe9sW3M2ZAjnPspLH5GwESmxSeP+e
	sim4INCaB9ToV2znEhngAz63G2a4qBpEICCof5STDdpfajhsPXiiXjq2JHFXBn/phWU9v7tzZWZ
	b5U=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725;
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZStU-00000009FGT-0Sit;
	Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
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
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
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
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason
