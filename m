Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=WvPyjaWWQouK+uXgS5mBw3ni/CsT/so5Gn8md7IDcx6I7wiCYBfgDgI/LYQb6bVNAwAs
	 dK2EwFy4KJvISU2I2wpY+Rra1JWffr0kMOfAS3MpYEjoTvGL3PXkVrk7H19oMqftx9PAi
	 AlI5MoHgirzrHWo8VCUpuyu8xiSQNvcx/MaRE455fQehdFoUz9AwB/2QPA18fyTjbA/A1
	 n4flLlkHVUmXZawUVK084Fe+UKfFfnImyt3ni2dv0i57SJi4EG1Qth3ubVSrsVvYc8K6e
	 uSmuxde2PFy3JxZN467lu7DiFC6eeyKreOXtqdno8Pdh3oOSZTGQkI9MeJGCD1FlhFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=z8/eY/5EJbgis0gTjpwKhwuG4NSYrcBHnfl4uZIx09KnPoyg8elj4btiyx4qzK3H99iV
	 aWBA+5n2NsLbkKQpyJRoaTRcxLRj54gAkTTcVgeGDuYMW+tLMgjELPrTgbk0jRAcIq3ZV
	 LXNCtZSrDvhfCyIWAvZxaNHznZ2vZXCrfvGz7E9cYLKnhBDuJPy6teLTUIs1SPtZfOJVR
	 1jr/aO8oPd4rD9Uyr8YIVbzhGV+cfTuemW0sHdEtzTbD0byUTmIbSewad8JnVd2QHGB0K
	 QTPHVi7MZ+hbzX/GrxYVck2D5dLUReUmhNjdJ2mH7IDtu+TMSf3Zx7JQwubJ/1wg0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0CC606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so342852f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=meBggQOZCoMV59dnx95Vc0p48Vu00aRipE/njdiGte6TiVSWnPodQZN8m0LY+nscAi
         7FmauOqIpJ5S+zla0FNb327LNPe6v+FDuvlVCINwSCqSqdCYAtQRRcHDjrPDH6PdRmgX
         iQtrZfU8YwVzQfP0MSQjJbIXtRqCivFs/jqCJOgECc8j+jt843ST72njNY8LiwsuIDYM
         dZJ7QpPBu/7dkAbCTHsbjCJnmHUfKm97mMA+o8Bt1Kd569tcDY6rgLa++NByEDqEWRme
         8pnjY/QnxFr3JUD65l3SOKRTfwaad5XR0n5rdkn06Udmryd4JUk06+fW33v7LOvQtEAN
         CpPg==
X-Forwarded-Encrypted: i=1; AL+hErGNwGCtr8G2ciBcLE+qI7iKT6FiEFYKjZYfVu2iD5DMBQOhma4Bqz/OO+Pm5CbSQmz8if7bu7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnKuQbMyE67lcTZIiA/nAWnH7D9AIz73KBOJBTC8TVnPv3rLM7
	+uG0i7EfcLn+oU26TPJu5bjyUg9rWq9KlaZtcH4bjIjpxW6EGF34ZkXK
X-Gm-Gg: AZFdTZf7FHlol9nE+itFmKIysZ1uaDJ+/lK64K53+JChz1w4hqgC2ac/sRlOeYHTIpI
	AJo2Z5n2GHN7GflTfrlUni5ZVU4eKah0nFXkDqgXxbPrkmYE9o1ZHbNl8x1DGeQgeXSPWcRLsS3
	9ozqkpyLBjcp1AhTWFvZu9qwcrGbDdJCkhNHJbL/LUodNfsBIvaIgvKisVAn/SadkHXzsL0Nkn5
	yuwhRwgjnfZycl6VJKq1/IN+GBWelph1zxPo4cWnAN9XczQN7bn2FScdu0aimvUX18lZW5U/1wW
	LQUvyDISPd1y6+s/TTLx9p71Kj7ewWjKMV7DM+CaTFN604se3TKuARHhyCYoc8TJGTAfYchvaXA
	xe3//KuAvLDqpqU7M+ERU29s91AZEXOjOIf4qgdYR4vfCglM9ysBydDDJ2QyGV6zGONFglxM2h4
	aSeN3szBlHWn8yzG8XOrHS/lrKCUHIWtKxVVI0bxz7UjNU4Y4Z2FnvLEKkQ9q0HZrEBhefS/wjz
	BBaxmSTdHVZkrjZoeqpSzW+OvZM/Ubff51jTwLeyJ6FEHJng6WmstqZDYlZQZ9sPH0Q9275ojv2
	ER+vLqSNpFEemYccEXFrdmIfYo7aFONO2cnUV3zCKWad65cCUKaPPZ0Pg+r0s5Ep80Lwmk3MDJT
	bmWFtagec4LIdv9aNcbwXW33jq8G8+ObDJHBoZmcUWk6PeJMwUMfes0NUYQLjS3NGkye7gRuIQI
	SwhxZGL4ZqRR0d0Q==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


