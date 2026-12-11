Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959683;
	b=qFQtXqFzDYMkAoUH8BsPL7Hpth0IgeBIMuEk8RICKlx0giOzFCCRdgSvwJtxLNSId7IB
	 VHFz0sGe9MjZZo0acST4TU7yYIPO1W4HnV7WIguUWGir4H5R5ig4OXDCpbExMbgp426Wm
	 zy0oBZl4oFIcrA2swFsh22pcOI8I/X++gpSaJfwdfqyEKRBnJn00b3hf9IXTk2C8oqXNP
	 83baswJSYPICCbpadNJaZlC3pu/f9z7eGr7sTsdNq0HcwqSmOPBsQPiqd967DAjAIq+Xe
	 zV4JgHryANmXxfXZPnD/xtO8eFaJWe4EYfZnnnOBUTVGdfGeIwabSTQyc+2leQR7IRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IZx7sLXu/aiMRLScs1xHcQhZYNpJaFsRIDEbTrrz4mY=;
	b=1WA1a9pW54mvnmRyaxm3lpd8ysMb4MJrAAxIAWiCbe0KAPW5BnmO7OTR723R7eZvXl7g
	 lRYnzlVoKx5KDYI2sjHnV7jPGnT5yTqfwCi43cC058+ARRtIEUTpC4f4UeVsX7+soA9SH
	 cuHMFVpuxSnqhSo15r+7RY2gEpstHB74+3Dm7LRY2X/ic21TODytEdI2wBDUZ9xX4Kcqn
	 fA9INNoRz4a256h6Hh08EeeXdLThJM+pIPLKpD9BAVYbdXBtUVGz0L7Yida9ZOqQwSYKx
	 2wB15xAQbymZ656BLC3YMvx5DDuIAIHwjQUoeKGpDiKRefr6UIYdmn1nz0K24TC/HEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iEkkOrRF;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27162606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27162606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iEkkOrRF
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3e7ba879so3654951cf.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796959682; x=1797564482; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZx7sLXu/aiMRLScs1xHcQhZYNpJaFsRIDEbTrrz4mY=;
        b=iEkkOrRFDpvjANuIbaVb6lwQMIUuKSwyIclMn9SS66Ae5clOeodIWpS6dg7yRC/jDz
         IOkd/F9setedowkqZHSvi8LkTDfb/kR/uLrkhtf9vcFfmBwp0yk6AKe6+SXevHRqPTOc
         GCmG2zYgx+K6fZ+JxcEaW3Ixsu3UQuB5uVCC03Mi/MuN815ni9h/1hn9EL5MT1+YpxoU
         HCBUr5xON4TqBD3i3558zOdHZkC7yrPjZy0DmuX6Dm4ahi5rw7kaU5VFbFDIY9RJ1PQJ
         CBeDhoIhNdXbNBVJplPLxIgW1nyLR+OVwPIXDtUv4Je+vyQS0A+nwF14pq/xfvMUZvG5
         t5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959682; x=1797564482;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZx7sLXu/aiMRLScs1xHcQhZYNpJaFsRIDEbTrrz4mY=;
        b=uwMPYeJQj3Ub7/+osjLzU1TsusUxvP/2RE3ve0R/V3DMSYC28Gra5tEkTNwAFvX/VA
         GAKM4sOo/UU18FPpTS+mB3pFkk+gPtxW0bEqXV+qUsqB6oPRA2kLcdRdxjNVeWg+oXW4
         8CbhLN3i4rU0Exg9//dHziCcQbjhNN4ckREJDFLlDJn94mOnKESXVK3rxVZGVPZGi2OQ
         tqY4Msho9vdKceRCweYF5r6fA3T/bTnSv8rMNAcR5gfno+KIPihTvhLvjPf32wwVMvf4
         O3dwnLJBhcFYWhJMJYmOMlaEeKc8Q88R/put4kndy8TwIfmBNddCQXjhb7VHmWbhg5pb
         6aFg==
X-Forwarded-Encrypted: i=1; AL+hErFy+oSUpzA60net5udk1qxujZXTsthn2XUEI14rfAcCabtik4wqYp9Rwnmbq5/UUfLOmszshxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pvq1071ZuoA8N1IWytJl4rj85qhgkFV5VAQ3NILG4qNrPMvMT
	aImEHiD4xKteEaa2y+r4QLVL3ahvrcKvXI+59FyC55dXXKciyQguELm9JpKlrpNqVy3RSQGs8Wg
	4/nO4po7tHw==
X-Received: from qvbdd10.prod.google.com ([2002:ad4:580a:0:b0:921:dd9c:4308])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1910:b0:55d:3201:3084
 with SMTP id d75a77b69052e-55e990eebd2mr28853091cf.14.1796959681979; Thu, 10
 Dec 2026 19:28:01 -0800 (PST)
Date: Thu, 10 Dec 2026 22:28:01 -0500
In-Reply-To: <179678389718.9478.18224210546643885860.b4-reply@b4>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204061548.59242-1-mdshahid03@gmail.com> <179645158599.3146.11396515266545524981@kernel.org>
 <179678389718.9478.18224210546643885860.b4-reply@b4>
Message-ID: <willemb.111c0051d7f2@google.com>
Subject: Re: [PATCH] net: cxgb: fix uninitialized variable in mi1_wait_until_ready()
From: Willem de Bruijn <willemb@google.com>
To: mdshahid03@gmail.com, netdev-bot+sashiko@kernel.org
Cc: mdshahid03@gmail.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="utf-8"

mdshahid03@ wrote:
> Hello,
> 
> Issue reported by Sashiko is indeed a bug.
> My question is whether mdio write hadling issue should be addressed in 
> different patch ?

Thanks for confirming the Sashiko finding. Please fix the sibling
uninitialized val reads in mi1_mdio_read() and mi1_mdio_ext_read()
together in v2 (along with the _ti_tpi_read typo in the commit message)
and specify a target tree in the subject: [PATCH net-next v2] (keep the
Fixes tag, add Cc: stable+noautosel@kernel.org # untested fix to
unlikely driver error path) and include the discovery/testing details
requested by sinfo.

pw-bot: cr
