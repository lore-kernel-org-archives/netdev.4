Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100663;
	b=auwmc+RWAhLWdMZEeHDWdRjjZVQu5fUiCtlarPZSAqgaVGvCJrR2DbzrV+QemZqJmYEV
	 /1ZDGgV7ypNum34o4TjAMWhV4I2Xc1X0LeAlYhjdjuktdChZpRRdn8+bNFMdFYOaB9Bsa
	 Ba62Qx6GTH5PMQzaa3VqJMazJMaYDOzyUiCvAQi/ueqifo5nUX1M+2AO+K/kDy7S+ZDpK
	 KEFSzjt5SM34UFuWjADQn503AuvrhN1UT0sGAxTEhrDhIxrNluLRX3JukZdNgHb1HKBgP
	 rbzqXuOr0GcsoLqP99L25NvXQZb5NhaFzKq8xGi94XopWY1sgfeEGW9wHRhjuvi5R/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100663;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EVEYJRWz4MaOXiGLmeoFJIRZFP9tdySwQI5DjdE4UIE=;
	b=bp+hTaFXK3ue/pSKoHM9O9PXsf2oSDLvxRfbyrbN8G0au7NOgjnBBCnAHFjW/z0NNjRc
	 fsMDNFfroBpEvUNk9ZJ0Z1aRxvYyg7VVtefhK4gyIWmKLhyzBwHnddiX433nMqJoSW4BA
	 6fFnwPtBXxELjaZvLaYvoP0P4xYqSnXHZpfsmuFBITI9WbZjIg86hISDuwIwH1RdEXRBF
	 3RWcwR4h1v24g0iL3lx30fWnbaROkdQAgF9EMjnAHvQrwiZZ7nYLEUM/HiXYprgkXYxY9
	 rhJ6qfQWuyUWkIus/9974qyLfPMrv25Hpole6AOa5AptJkGkSfTtzNcsHPtq/vmpcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mVHtpp0X;
	arc=none smtp.remote-ip=91.218.175.65
Received: from out-65.mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF926606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF926606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mVHtpp0X
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7NJ35WCKH0MOPxlsBPik3QZ1Jsuhoqy7KSGNsIMMwC4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798100659; v=1; x=1798705459;
 b=mVHtpp0XgwDawWH2zZv4Kj17WathiDzHNxjDEiaI1aCNAm9lWbzHxon75ZHLAgmm06zo9jmX
 rEYIhx855nmMhodA/AxPy/WPBcmFBsPEff7Hjoig7hwwxdzQZ5PxzeuxEdcun+R7eAg2ce3b6y7
 LNvFxRQh/qXwlCYtGyo7SBxw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d837f7c1e671fc1e;
	Thu, 24 Dec 2026 08:24:19 +0000
X-Mizu-Trace-ID: d837f7c1e671fc1e
X-Migadu-Flow: FLOW_OUT
Message-ID: <745cdd75-527e-4e19-87c9-8a9150c57860@linux.dev>
Date: Thu, 24 Dec 2026 17:24:11 +0900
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
Subject: Re: [PATCH net v2 0/2] net/sched: cbs: update all instances on link
 changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
 <cover.1798096720.git.zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <cover.1798096720.git.zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 16:29 Zhiqi Zhang wrote:
> cbs_dev_notifier() currently refreshes only the first CBS instance it
> finds on a notified device, leaving older instances with a stale cached
> port_rate after NETDEV_UP or NETDEV_CHANGE.
> 
> Patch 1 fixes the notifier by walking all matching instances under RTNL.
> It also drops cbs_list_lock, following the taprio list pattern, and keeps
> cbs_set_port_rate() as the per-instance setter while adding a getter for
> the notifier path that needs one link-speed query reused across several
> instances.
> 
> Patch 2 adds a kselftest version of the standalone TAP reproducer. It
> checks NETDEV_UP, NETDEV_CHANGE, and an unrelated-device control.
> 
> v2:
> - Drop cbs_list_lock; cbs_init(), cbs_destroy(), and cbs_dev_notifier()
>   all run under RTNL.
> - Keep cbs_set_port_rate() and add cbs_get_port_rate(), so cbs_change()
>   continues to use the setter and the notifier can query the rate once.
> - Use a 12-character Fixes hash and remove the unnecessary s64 cast in
>   the debug print.
> - Add the CBS notifier selftest as a second patch.
> 
> Testing:
> - Built tools/testing/selftests/net/cbs_notifier in a Linux/aarch64 Lima
>   VM.
> - Built net/sched/sch_cbs.o with the saved arm64 allmodconfig and W=1 in
>   a fresh O= directory.
> - Ran cbs_notifier on the unfixed Ubuntu 6.8.0-149 kernel in that VM; both
>   NETDEV_UP and NETDEV_CHANGE subtests failed while the unrelated-device
>   controls passed, matching the regression signature.

Did you also run cbs_notifier on a patched net kernel to verify v2
passes?

Also, for future versions, it would be helpful to include a lore link
to the previous version alongside the changelog.
