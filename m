Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=yaaUI0UtjKZPq2uAhV8V7hZPRxO2mtA8OjF1LSdRHjWGXNt/8GUAgfvojHfdWCLOHA8A
	 Z53mGNdBZpphM9C18KEL8vWgATr+edkx4Z7svp+rCMxyyIK27AI7Z5RjFIAxzLreKYDqX
	 qAtj7GvR0hEaY7xGdlp+7+YUz+TlSSdIXeF6ml1fQJBzgmGFZZOmkoYx60oDPG5UY/BH+
	 Yk0+PZd1C6Tl3p4nIlFm8mzoh3EAVTPA1RAbdcXDVFYP5FxKk3CGgjlAMdA9LgvP0n1fJ
	 rv7ATCvZInmFo+20xyPFzIU5OkqVnyoVMJH7hC1WMDa77iygYSrT6UQvkPBqLuRFjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=pUa7xYCBgml4AOBRdhNQoDJZHLGIuS1zXTz+Ugu68eAw4f4gk64BaTIOV+nFVJO9A9vE
	 FVfstnKJhvwpTM3k/lYZbOtSdp/rZYtFdeEJnHzm5ooRvvTl3fRMakcUYHATQdaXjDOEz
	 wQ/KElJwzxpeCfNk01NkJbaoqowgN2nx5qpUWqUwxtShKXff3zUsyek3YVTijFFYvh5E3
	 gb60N0/qI+sn2/lac1RXrmbHFJ3LuvHc7BvgQBc9Wz4U/2GkrZWPn+cRiSD+sRFeF+5OK
	 +wpyVcKjKE1IDInKvNjQxoX10+IPhv2Cs33pc3p7lD9iajK9zSCXDCiq69vsPSZAXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70595606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70595606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso3604078c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=i+4IBebNuF9mC9pylOxst42YWG/ohYjcTIaTsKL4zdLVIvJSyOw/TZ2kpgyJ/HjJqe
         8QcbFMkOIfcglIKM7fz3eeDLBVc5eWan3JJYhuT7XFIGvxxxM0s/BHqJIz/2ux2y4EU4
         sxTi/3fpq4sZBxBguUKdr/QqyqUscaKdi5UxCFhPsSSxmc732mrC4fHUmQHAzEcApp2q
         EbaNZ8EB9nuVs1kt5BfHN2dwO5SIk+mYkvkfqfcjIVMOPgmkySnhoIAFJ4ZmhsYkHvNE
         SQQUw3U587dmW7A9WCH5fKLyD9N/AqzDPWA3t9WHXBAOcl0R/3H3v7e3phVhI2ak7z92
         3KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=L49tUmZ6YluANMTFGc8wGh3PIGrLYe0JxxAgaxvXBLxUIvcfoOvgErKNfyKXjcV57+
         ytNzyKiDqj2ONHdWoBJUFCEkGQjtGrjKd7dqigDPK9UxKvEUhR/ope8UJtnY8PCDjttv
         sHZkRPhjwokrVWB1ol+1zyG2yfW4JztFb2F9QCpIXupBJsaIoyhIJmnYN2POqPmYagj0
         EKQ9C+N0HNsJgxxhOrD5ivWuXXUun1cg2O7xfFN+CN7kXXXP2XlMUF1FDG8sMxe0LM8j
         xWTyBwXK1G7a7f9jWOZj+MDI9/7ucBTVj9FFyd5KzjVZZZn3elnhDCs8Ql8zKgbm0hFn
         M3Zg==
X-Forwarded-Encrypted: i=1; AL+hErEzQDKFicrUcb0rE6a5uWt9OgEwu800h68m0xv7zJNsQ1QLRPuljWN+Rhh7VE2NFP8kIQzqB8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOXBAoiA47Jhl3s8N2H5yw+fEETBvLfYMfBixaTm7A8b9XWg4p
	L3JoW5gzLfh287kVyznQVYZ8IAjVCowTRo8Ae6mH0CrVYpt/5JwEJwSk4Jat7sRxTH8=
X-Gm-Gg: AZFdTZfyXquKI1YniayQUQ9GNVrGJ57HwSwuSopPGhoQJum6cPpbghdGNDd3YxmBuk0
	TGn/jB8vvApl9KMYCthZ8tmSTMAbhBJWfDniBcgJQsHQh1wpKh3Sx03as6HRa1A7txx+6aS28A9
	e3UxVatsCjyD70FQ+8sNoyWUqywTysJI/X2ZYh8Gn0f17434U9edibgFIdzZGWcTqOAHMCZPFjB
	IgF3/BMuhq8yDQKGysykSWuBaez/4huaoY9hKc2jhYemn4EnBZjKOl7AEMVWeQtOZ45ZzlI/KFD
	JE1BSTSPm8GhOHBV+MLgXIe2td+wTMh7W1LV95Y/O5cna5wqF0liNJ8Q9Td9OlfY7hKLU+tnpzT
	xkvTGaf/0q1djRxWzovlTspKGHeRkJwlZUYo5s7z7tMODO9hw0GqPIzm6X946ZYBCFBNS/Sw+XW
	cLYsT8Lhzj/ZwVhkMsTg4aGIQiTu0S/LkN7qhCMwz4P73+R4VPa0h0TriIzd6Viv7p2n2Qw7SGU
	Kt9FtZAU6DaRHnxzT+CXQ//oF2eJbmDzd+BwRvXZFmzdZVK4Q7uvLmoCdbkB6LJhR5nN2dnt7Dm
	2e3p6JIpzpKlhQy7iQ/1nlz2eDEClgq5rkNeoYCme33CCHNVYxQM1phFS0teDEk6Lf5jszY6uO8
	55HIY4Aj5Uk1dYmLTV/CgP9oOF26ur5U+kufcWe+AJX4abMdj2vSELKicmJyxSvOEk+IM3A==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
