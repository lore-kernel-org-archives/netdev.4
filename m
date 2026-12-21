Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814156;
	b=dE6RKG5oIT0oK+ciC5c0fNWca+XSy0cWtSkJb8oKWrBgF6IgF2uUhXuVxUZvmcdT9eqN
	 UCSzBRlzsY/0Lz5054vlmkXxXVvV85w82RH+/zlKPWDldA7iKMO1WQZ+HsOhdFCQd0tlm
	 WIwWeqy2H609MUhomBHZYvo3g7cXfKa4XJmrelKsSVRKfqRi8u5LT+euINwp8Hq3SOjNN
	 4SGUq4pg87jR0M+2JfPoPJfGgFmJrjMghT+Gp2l38mfqurSdXU7wvOhBdWMAEBQJRTEbl
	 7t0W6MIyQg3L1UUmuF7vQafz9Ocp04ApmFZJI9Y/lMn6AETmyaS8QPphn47KdRs3t3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814156;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XKWL//3ieZZvai/Iokq6gqpp/7wY4IxsfQOg1ViFanc=;
	b=oQ3rd+0IAX0VxSgo6ShTRf/cVgWfhqFmLCacRwuXTgSMImEJnZFOQx5VOSjwDO7j7myb
	 kPcl6tRhZ+h2M+LthNATkbg8oAXZ7Efcd2GICnOuXeaO9yUohApYSpt0QHo9XGclsI2zz
	 m5Q1Y/onh6oWjRb7S4AGKBE6+evefAIXOe7XFuYD0KMzAXMaTl1w4FOiOhQGohxMLfR5Q
	 fLE5AHDwkMi7Hov5Cy055bki5UTPdIPWGcUqqGT1fk3jqqu3jmEKgeyzEXtsRq1+3HhF+
	 OJpkf1wJkg2/0zOAGjvOnVCDSJVSlQFdtp2cAEcL3IFaGyICBJpxW5tQNK2RNNzML5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="f/kMxrVf";
	arc=none smtp.remote-ip=95.215.58.191
Received: from mta1.migadu.com (out-191.mta1.migadu.com [95.215.58.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44881606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44881606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f/kMxrVf
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C8qBzn+gI6VoZ9Wwd9QlzITnYXG5mUHYYGSlqI3PLso=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797814153; v=1; x=1798418953;
 b=f/kMxrVfmYixzfxke/9vCbynFomA16XIQ+AHdUSxWiCS1bPwQfKP8dOdpRJd87ojc8f4vL6f
 hHjxtwfkGDdzbFbyKLSgDrne9r+fIzwuejtiQ1Hlj/RVrxPflOd4339WBo8Rj0iMcwf5dqL4NFm
 fFJ2WWtJAu8pZvFZKo7AI4c4=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id fffbb5bde4c3c2cd;
	Mon, 21 Dec 2026 00:49:13 +0000
X-Mizu-Trace-ID: fffbb5bde4c3c2cd
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 08:49:07 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stella Stamou <sstamou@redhat.com>
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayh3gxW0aDPgAtom@fedora>
References: <20261215110149.39630-2-sstamou@redhat.com>
 <20261217172743.116394-1-sstamou@redhat.com>
 <ayTkc0rfokDCkoYw@fedora>
 <CANf_8NFRROq0GxwYbLkcxmENr5XAViubCWqTMgDTABtxF5BzQA@mail.gmail.com>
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
In-Reply-To: <CANf_8NFRROq0GxwYbLkcxmENr5XAViubCWqTMgDTABtxF5BzQA@mail.gmail.com>

On Fri, Dec 18, 2026 at 11:09:30AM +0100, Stella Stamou wrote:
> Hi Hangbin
> 
> > > -ip netns add "${NS}"
> > > +ip netns add "${NS}" || exit 1
> >
> > Here is my bad. I just checked the iproute2 code: `netns add` always
> > returns 1 on failure. So this `exit 1` is redundant with `set -e`.
> >
> 
> Good point, I will keep just `set -e`.
> 
> >
> > BTW, please do not reply the previous thread when you post new version.
> >
> 
> Ok, I will send v5 separately.

Just FYI, net-next is closed now. You’ll need to wait until it reopens on
January 4th.

Thanks
Hangbin
