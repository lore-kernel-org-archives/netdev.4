Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066187;
	b=BEsX/iAe14D34XBsyFxJ1Jd4XLvDF93JL2oTjmWxv0iUh4zvCMtgMEstSG02rhMUsPQY
	 VbaHFQ5mct6HnFaQnKx9Lm6wu5U3i0qtmS05Hi6iBYJc5APZDRh/eYXHTw/f/AVHemfKy
	 nOLhf/EXhUlrhlDOkf8jzsU9d8GqKNvkaMz16dQY09u5IrJkhdz60PsOOZ2QVhXZMOyMY
	 JMtTgAjL2anwGC1NCQWqn/7dndAQL57nvUaRhpZNQtFLfjmNp+AoqeckZvfaYiLCRjqGi
	 wSIqkfCv/dDUtSwWqPMXdjW67VARDRbPy60Y1UqfUZtf+gHzrBNiB4ODjb3Ugb2tOdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066187;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KvB0+UvqfFouQ4I0KvANLJNZFA9dqNL2apbCvGaK3LE=;
	b=pGySBKtZP6Ns3PjVxNP9AIxefCiJk4cuFCxQp1slhd9IytlRsAt6BhWYCy6p5IpLneRJ
	 9s/kVtxTyi04EeiM3txBCsGsHddQQjCZ+E9vb1CFU448i4V+2HiWMGG4URxmSECDyhA52
	 sFm1wTCLFkIdC+eydxnVRaS/iWaB4uF707v3mQhZ+zMxeSLLhFhXaeeOYkmcWgdSmE1L/
	 /6+rYsBPYAvEU/aaRjPhvI/pPET7bZN1oplgqhzRQuk0AvHDIlkR4opW+l8WeNEbEwQua
	 meznF5gwprqKeBjN6p77BVsR8b3xqBvxxYaF4muDkOEHNbJP3Xzs3uwsDvClN6D2dWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dixg0yRq;
	arc=none smtp.remote-ip=95.215.58.232
Received: from out-232.mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411FA606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dixg0yRq
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n4DkwGMnfhj+5bybVV3hhpeoJuBQgOjyf5np/y+5KpA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798066184; v=1; x=1798670984;
 b=dixg0yRq6jQfzwZCjFcVBsBTE72UIj8FGjxZVLtT9A3zDqXeQMlXwOuzI9WP/DpJ4bgkSJB2
 RqSjgUG/sBVHrZyFsmlY43niVyUwfiFhp610EddYIh+tbGldeAStUBOnUBPw04j2eGPfiosKOne
 23LihOTLEbG0TEf+c0khcBmw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca151415a7248a03;
	Wed, 23 Dec 2026 22:49:44 +0000
X-Mizu-Trace-ID: ca151415a7248a03
X-Migadu-Flow: FLOW_OUT
Message-ID: <384ea350-7428-4bac-ae0f-471fb9cb7252@linux.dev>
Date: Wed, 23 Dec 2026 22:49:43 +0000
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
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
To: Weidong Wang <weidongw@illinois.edu>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org
References: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
 <20261223222448.2860298-1-weidongw@illinois.edu>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261223222448.2860298-1-weidongw@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 22:24, Weidong Wang wrote:
> On Wed, Dec 23, 2026 at 09:21:28PM +0000, Vadim Fedorenko wrote:
>> This change covers the case when the amount of transferred data is less
>> than size of allocated buffer. Maybe better copy the real transferred
>> amount of data (ret value of r8152_control_msg())?
> 
> That works too. get_registers() is only called from generic_ocp_read(),
> which with this patch zeroes the caller's buffer first, so copying only
> ret bytes leaves zeros in the tail, the same result as kzalloc().
> 
> I used kzalloc() so that get_registers() does not depend on its caller
> for that. I can switch to memcpy(data, tmp, ret) in v3 if you prefer.
kzalloc() is more expensive, plus no need to copy data, that was never
written, so yes, switch to memcpy(data, tmp, ret)
