Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717287;
	b=DWa0D66iPw93KTqKTeFS5RSJnXXWLDZJJSSwlTkTyAG+4AmIj9POrBrow6n/VZ2rPFKi
	 c1FggqEIdgDH5wbPX/aVrnakXyA+LevkkN5y+tbkRa6LWjJELUA4bRr7By+Cq4JxR+nGU
	 yQtFrLecpeRmXBzNiUegbsBfKX3aOTcLT1hF4cWF7Ug/z9tFvH6dEmRPIn5ZvQImu2qOm
	 OavA77Jfb6IobFeIDuOjpd1U62OBgqPrQukXcQy/4sEMbkCbIhwxtvk+8ijpikIFSbZS4
	 e4QGhZ/Ksb//wp1sNV5cQmY9vVnaP5/Bcp4jbOXGqzHw0QvwEb/XzZF+tpAFywh5I2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
	b=WmY1NScH5C/6EQNptJpn9tD6Cdn1kMmjBjxWwKgjRPSegb9j9QDTZDuQDTiehTGXMcMA
	 1l4vdcPkO+d5vCl7D3hikKNiX8OclnpFukq31wF/FbMAkFx8yIjtRc+5kCeS8vteMYWZh
	 kCOg/VMmD3ICoD90Al82O+9PzUqwn6JF4MOQHkTshSgUIXlLyyg1y6/5v795drtmzfKTS
	 v5NaWc2oaT5hmMBuFgUhjDgZOwAR5vAH7q5lis35j4uycMfVnbknOLIoAFpXUuPNtOz9c
	 QTT6My5b1oPjFNtomQS1KQ6Y8ION5gU9hDtJZYoRF2CMhtdUBOtFG6cKGSfIqLiz94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtAoJe5I;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BB8606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtAoJe5I
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d6231bbce7so4611207c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717286; x=1799322086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
        b=UtAoJe5IRBiRFz9K822mA+93/BcdI1UNQNoizqPJm6e7Ou7OWOEubnJQ3hARXdCoTS
         NIQuYV8D41Ooie6+OPIyRaArbxR+lTd4Bk5Mb+lhKUimFa8jz+nnjSwqFGEdHcrMZaZ4
         QGUaR1AkWO17epK9I+uxrbhZjjrpl/0oyZXRS3iTLKDq6EfT+qd52ViuTKJ7jQj6Sse0
         P9wPwL5oOb26bVb7T+DhIUJsq8s4HDKPZDtnLDGSK/vQVE9pwuCiEpeOB5hUCZjzlwKZ
         fW/1I7tPe/nBvj8bSFywdk/awZSw5/ng3HqgoSoHW1jhASROwcVzDsTdWuMkcrW4Tx2u
         gy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717286; x=1799322086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
        b=Wg2hKrY1L2fRKilrO6/s9CZv5pPcL3uCkOZc1xzrscpbvhMWDcSwaKwV6YrGnvIvob
         shEKpUr1OarfIS/jsAhehXqGCqJXOrTrI/4OL+ZKKWxIEwj40wckv65NO+mwupjzZfrn
         3qCTc7pO8HUwle7JDSgqj1W5qD92Los7WgT/sPpOo0/T5d0X2+bvV/GAygu6cGV/7P2v
         vFMLqHj7LJA7b9t9Jo2hIBI9O2JL8HkKrgA/ps8lZQgN4vCPh17hsRfLeH75F2eOTaOP
         KDVVDkozT+f+TwWGb/htqG2pJgViYHgUBmEid41vEJYIg7H5D3hkQG68eWKe1/5diE/b
         4eOw==
X-Forwarded-Encrypted: i=1; AL+hErFTWdIB+2uNjjo54j0RVy6C+j/wxXEGshsdtMt2R1D7TD+LtO3LMUi2oqQbt1wz3Ip5ant+fTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNm3C8NjLAq9aIE8UxmYs5FFAw5C3Ulm3ZV05nHThQcxcHpQCp
	TyvMpx3tQiLU6VW3jV5F1fHuLfbY74tgGPswCZa5dNT6XMypiYZ+tppJ
X-Gm-Gg: AZFdTZdoZHOGrJAS28AiYWKXrPqcfrFn+j+CdyV4QxXgZ7SRjxlEFAka/wxdDx6AOJK
	xeR8ASrQNxhUZYjnYWm8erdbwPNvqJrwBI0xFannnGRz1hISH1v1i4gAF/NcQpjdpruaNxhb4V5
	K6ZQY2rLDGW9fSBrCYkLtpRY4rRoIiV39bzgWoCFFuLKU1Bfhyh/gJVj2x1UILKvl87cJYZIuD8
	uSvysRjWNHP2RfCosDFUM8qihyA8Bfet22rratRO8SgUpKqJQoq7b6j9e3Onnid5G5jGMTObAwT
	yNR49ZefEUEht+aJjOH6fbgPpnTcXfl+r2zDBcJOE/89YXPiyFMCMlTV8uwU6HbsiFfrwsPVbUY
	kzviuJMj1FyF5DxpWRrtMZZtphWVhqiIth8TXZfux1ZEgTlMJlt2dFgvZSCebAkopw/qeA+8Qd1
	6xRUTDQW/eO0l0pTLa2Pmz+LZns/aXiODvxAz+6yeOB/tDxuZ2YdASFNZG65Qrba/sRha801V6l
	SGIE860YpihJBrG965tA4jaG5CRx++/Yg2W3ajcCDmovMka81lSjxuXZUUPe+kKKQlD+1AK9cnk
	oWirv8gGK/pbZiGeFD034m+BJFLRk+sqvuOqJO6BQNyQ8PyQAz5AkwFlMgS26q9/
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27695124eec.29.1798717286068;
        Thu, 31 Dec 2026 03:41:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm103748318c88.12.2026.12.31.03.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:41:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Thu, 31 Dec 2026 11:41:18 +0000
Message-ID: <20261231114118.466712-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231105903.1151-3-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com> <20261231105903.1151-3-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Minjun,

I rechecked v2 2/2 with the reworked 1/2 and it behaves as v1 did. A
small point on the stable note, not a reason to respin by itself:

> With CONFIG_IPV6=m, 6.18 and older need commit f0de88303d5e ("net: make
> is_skb_wmem() available to modules") first.

I think it is needed with any config. There is_skb_wmem() lives in
net/core/sock_destructor.h, which ip_output.c and ip6_output.c do not
include, so on 6.18.71 the patch alone does not build:

  net/ipv4/ip_output.c:826:33: error: implicit declaration of function 'is_skb_wmem'
  net/ipv6/ip6_output.c:943:33: error: implicit declaration of function 'is_skb_wmem'

The stable tag already names the right commit. Note that f0de88303d5e did
not apply cleanly to 6.18.71 for me: the include/net/tcp.h and
net/core/skbuff.c hunks needed small fixups (skbuff.c needs the
net/tcp.h include). With those, ip_output.o and ip6_output.o build.

For 5.10, 5.15, 6.1, 6.6 and 6.12 I only read the source: is_skb_wmem()
is in the same private header there.

Thanks,
Vineet
