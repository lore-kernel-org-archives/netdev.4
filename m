Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389277;
	b=5aWugLZJhKcUhO49JRxfdfV1GWP4Jb2vSzKAu2QHNu/cXa+S0ufHnc6mEqWhWo9rtURw
	 V3KQzb0xpYcru/jTyPWVAspaahMivnV6wVp/pIeaN43v0S+MSU9BsvKIFi4v1sckUCc7y
	 Qj1fEGGLAocXbcwS/L+YmCqLCxIEOZHASS1DnVwbkUPLJ8xB/JZAay292V32mq8bkWq1S
	 Edr2NvfsyZISmu84JTLyLfWdNZAwRpqM+wGZPrHS9dnSehRe1qgSYVRQ/rWoZm3iNTzPb
	 nFQw7KimaTAQuonmg9U3QGEYsbVlijZu8t/eKKxgbjL7DLYE6NfmBjEIUYCBAMi5FHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
	b=iGRRls2tlEFgIV9yFnGRcTR1+NyBcqmhJd8/NlJoOoOhrtBqIayBLcnxZe8Atr3nGsa6
	 glYjls+K0+daCw0NhP8+60fLNDJ3c/5yNpA4CJOqY+c6fX4G4jfdtVUd65m49wIMMcoHp
	 uRXdqICDwYG/06CLAf8goHV+9nvG9xo9UCNcB90K3zmOiop7ocZPbpDT2SOPoFt9p5ZmM
	 vKc/4Rh6XwMlwYWdd6JI4k/PoWcpVOfJYSy2HpZBT74bK5J5eMvpQbiJ99R+DS4aXjEn7
	 4QaAUj4DTQh7DoCzhLDny+10EJ4oq1cOWZWruJ4N9shGeAiPCwPSVwgwM4K9Gb5fZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E1E606A338
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E1E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso1113699eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=Ir3UlkEfUld+ZY8zxlPG2rBAI/GHT57IHc2ZDTzlM+QfSG9vnqaSIU2UxVrG9IijJE
         mgc1iqjH5gMjXMD2jAbEZtdaiFzfUPJDX25DFE9x//63FcI3qSvySpkXz0qlNiUIQF0v
         ttIV0q/UJDvr7hWhrfby+WBbkf6zhR+QzdguyeJ8kDuUbNfAjG+iV5PxVYf9k5ziZxyh
         ccyFc2K8vh6YXj7HJHysuLDe+Hk0jb6r39QYfme9udFAFh0xy8FLhJh9GYQfKkONhPKb
         F7vdOVCv99OLEjJ1iu6mswe8JWjs1ZdIo4rQprALQxh+LlwmLHf5Fp6RVCK9lUXUKtjC
         BHmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=XZGrvbp5VKofpvRi38cPdX/ln5D9JqiihP+y2cPSBwQCjJAc0PAf6vYAGcWz2z8E46
         RaNZtHhOtsSQuldxKVojfn323h9ZGYizZifROEFXJXiXBj4Iunj/X3w33pO4+d0ou1Yl
         k+YoxhOwiPx9vN3M2cps5Z+vfRS+nHQ9n/CuWqGbd4nZDq75baIXjH20w6nY3JfzHSTq
         NHHRS0CWF7lizKX9E1eYmHxdC9HX61JSLyS+t78nSv/TWHiePuyYsL5mF4WMGrtK9LjB
         tkGgBdo6+MA6qzZiAR7OJ/M4wM5c0Qh8TNgN/Mo5nhnE5+wTlnQhuxa8Hvmq1JbQ8xf3
         /pWQ==
X-Forwarded-Encrypted: i=1; AL+hErFHndAkW37eZl8Xanu1eA7yo8doCdNxffF19s6MbQl4Y2na+BtPHSzH3hNT3NHDhZYkDZRZ4aQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yxJRqU1jlW7o5IXKd2th3FGjloRFlqn9Yd0Do7znTtLFvpojQ
	2gD9dheVYoK+yD85vk/cB+QQrMYiARm7bxkpQGmoQXFg1DfE234Nm99JBL61jlRp8pM=
X-Gm-Gg: AZFdTZfkGCvZ6YmJcLkVsVt5/WnZ1Srm7lHdrtAC2uWTpk3L01egCZEVtPXq5xvSd9M
	yQpdstvkaeROG1gVar+li5RfDTeaY70flC4PTFtAsfALo/OWsASyV6Tc6pIpT4Hkr6PYrN6yKDs
	XfNTfDYEWi50CGhp8Ek+Esq4lWX8H2TSgT6Pb1dfrEh6ka+QJ+er8reRWbdkmRygWUmtOyC4I1X
	XyTyYJMKFqD7z59ZllzPhCiCG8mldLAtPheODqONQSFPwkuXnsJyoMHAdR184hxON1ZAstJ/UB8
	06miV1/yebWxnezfTFPsXaW39knoQHJrvE6hccw8E00VN1KPFWRxGjoeo8/V4RFbriEtDnEUXBm
	34mpu6Pxuw/lOq7FnVEqf2YYItdTH9d5ixr1Lrh8/jwVwP+nwFpqDLmL5JZGEA5eglZjHlTcVaZ
	Kr6Fcvu37d+mv4ufwfnAGFKU2IBdTU5iaA+RcuQkNvzAtXhIHnzniAQphoxqsxa719XsN3xiFuI
	vU8NbJRcwvNhPDfq5F3tPpsJR2vdVzjlg+4GGKQE7vLvaUWnrmIiknKftAAjA5IaUxF6kwdz/YC
	oCE=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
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
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
